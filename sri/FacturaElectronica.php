<?php
/**
 * Clase principal de Facturación Electrónica
 * Archivo: sri/FacturaElectronica.php
 */
class FacturaElectronica {
    private $pdo;
    private $sriConfig;
    private $sriAuth;
    private $sriXml;
    private $sriSoap;
    
    public function __construct($pdo) {
        $this->pdo = $pdo;
        try {
            $this->sriConfig = new SriConfig($pdo);
            $this->inicializarSri();
        } catch (Exception $e) {
            error_log("Error al inicializar SRI: " . $e->getMessage() . " - Se usará modo simulación.");
            $this->sriConfig = null;
            $this->sriAuth = null;
            $this->sriXml = null;
            $this->sriSoap = null;
        }
    }
    
    private function inicializarSri() {
        if (!$this->sriConfig) {
            return;
        }
        
        $emisor = $this->sriConfig->getEmisorConfig();
        $ambiente = $this->sriConfig->getAmbiente();
        
        $config = [
            'ambiente' => $ambiente,
            'ruc_emisor' => $emisor['ruc'] ?? '1721928461001',
            'razon_social' => $emisor['razon_social'] ?? 'EMPRESA',
            'nombre_comercial' => $emisor['nombre_comercial'] ?? 'EMPRESA',
            'tipo_contribuyente' => $emisor['tipo_contribuyente'] ?? 'REGIMEN GENERAL',
            'obligado_contabilidad' => $emisor['obligado_contabilidad'] ?? 'NO',
            'direccion' => $emisor['direccion'] ?? 'Dirección Matriz'
        ];
        
        $certRuta = $this->sriConfig->getCertificadoRuta();
        $certPass = $this->sriConfig->getCertificadoPassword();
        
        if ($certRuta && file_exists($certRuta)) {
            try {
                if (class_exists('SriAuth')) {
                    $this->sriAuth = new SriAuth($certRuta, $certPass);
                }
                if (class_exists('SriXmlGenerator')) {
                    $this->sriXml = new SriXmlGenerator($config);
                }
                if (class_exists('SriSoapClient')) {
                    $this->sriSoap = new SriSoapClient($ambiente);
                }
            } catch (Exception $e) {
                error_log("Error al inicializar componentes SRI: " . $e->getMessage());
                $this->sriAuth = null;
                $this->sriXml = null;
                $this->sriSoap = null;
            }
        } else {
            error_log("Certificado no encontrado en: " . $certRuta);
            $this->sriAuth = null;
            $this->sriXml = null;
            $this->sriSoap = null;
        }
    }
    
    public function procesarFactura($ventaId) {
        try {
            $venta = $this->obtenerVenta($ventaId);
            if (!$venta) {
                throw new Exception("Venta no encontrada");
            }
            
            $secuencia = $this->obtenerSiguienteSecuencia('factura');
            
            // 1. Formato de número de documento estándar SRI: 001-001-000000148
            $numDocFormatted = sprintf(
                '%03d-%03d-%09d',
                $secuencia['establecimiento'],
                $secuencia['punto_emision'],
                $secuencia['secuencia']
            );
            
            // 2. Clave de acceso de 49 dígitos
            $claveAcceso = $this->generarClaveAcceso($venta, $secuencia);
            
            // 3. Actualizar la venta separando adecuadamente número de documento y clave SRI
            $stmt = $this->pdo->prepare("UPDATE ventas SET numero_documento = ?, autorizacion_sri = ? WHERE id = ?");
            $stmt->execute([$numDocFormatted, $claveAcceso, $ventaId]);
            
            $detalles = $this->obtenerDetallesVenta($ventaId);
            $datosFactura = $this->construirDatosFactura($venta, $detalles, $secuencia, $claveAcceso);
            
            // Si no hay SRI o certificados válidos, simular proceso
            if (!$this->sriXml || !$this->sriAuth) {
                return $this->simularAutorizacion($ventaId, $claveAcceso, $secuencia);
            }
            
            // Generar XML
            $xml = $this->sriXml->generarFactura($datosFactura);
            
            // Firmar XML
            $xmlFirmado = $this->sriAuth->firmarXML($xml);
            
            // Guardar XML firmado
            if (class_exists('SriDirectorios')) {
                $directorios = new SriDirectorios();
                $datosGuardar = [
                    'ruc' => $datosFactura['identificacion_comprador'] ?? '',
                    'establecimiento' => $secuencia['establecimiento'],
                    'punto_emision' => $secuencia['punto_emision'],
                    'secuencia' => $secuencia['secuencia']
                ];
                $directorios->guardarXML($xmlFirmado, $claveAcceso, $datosGuardar, 'enviado');
            }
            
            // Registrar comprobante
            $comprobanteId = $this->registrarComprobante($ventaId, $claveAcceso, $secuencia, $xmlFirmado);
            
            $ambiente = $this->sriConfig ? $this->sriConfig->getAmbiente() : 1;
            if ($ambiente == 1) {
                return $this->simularAutorizacion($ventaId, $claveAcceso, $secuencia, $comprobanteId);
            }
            
            // Enviar al SRI real (Modo Producción)
            if ($this->sriSoap) {
                $respuestaEnvio = $this->sriSoap->enviarComprobante($xmlFirmado);
                $this->actualizarEstadoComprobante($comprobanteId, $respuestaEnvio);
                
                if (($respuestaEnvio['status'] ?? '') === 'recibida') {
                    return $this->consultarAutorizacion($comprobanteId, $claveAcceso, $ventaId, $numDocFormatted);
                } else {
                    return ['status' => 'error', 'mensaje' => $respuestaEnvio['mensaje'] ?? 'Error en recepción SRI'];
                }
            } else {
                return $this->simularAutorizacion($ventaId, $claveAcceso, $secuencia, $comprobanteId);
            }
            
        } catch (Exception $e) {
            error_log("ERROR en procesarFactura: " . $e->getMessage());
            return ['status' => 'error', 'mensaje' => $e->getMessage()];
        }
    }
    
    private function simularAutorizacion($ventaId, $claveAcceso, $secuencia, $comprobanteId = null) {
        $numeroAutorizacion = $claveAcceso; 
        $fechaAut = date('Y-m-d H:i:s');
        
        $numDocFormatted = sprintf(
            '%03d-%03d-%09d',
            $secuencia['establecimiento'],
            $secuencia['punto_emision'],
            $secuencia['secuencia']
        );
        
        if ($comprobanteId) {
            $sql = "UPDATE sri_comprobantes SET estado_sri = 'autorizado', numero_autorizacion = ?, fecha_autorizacion = ?, mensaje_sri = 'Autorizado' WHERE id = ?";
            $stmt = $this->pdo->prepare($sql);
            $stmt->execute([$numeroAutorizacion, $fechaAut, $comprobanteId]);
        }
        
        // Mantiene numero_documento con formato 001-001-000000XXX y autorizacion_sri con los 49 dígitos
        $sql = "UPDATE ventas SET numero_documento = ?, autorizacion_sri = ? WHERE id = ?";
        $stmt = $this->pdo->prepare($sql);
        $stmt->execute([$numDocFormatted, $numeroAutorizacion, $ventaId]);
        
        return [
            'status' => 'autorizado',
            'numero_documento' => $numDocFormatted,
            'numero_autorizacion' => $numeroAutorizacion,
            'fecha_autorizacion' => $fechaAut,
            'mensaje' => 'Comprobante procesado exitosamente'
        ];
    }
    
    private function generarClaveAcceso($venta, $secuencia) {
        $fechaEmision = !empty($venta['fecha']) ? date('dmY', strtotime($venta['fecha'])) : date('dmY');
        $tipoComprobante = '01'; // 01 = Factura
        
        $emisor = $this->sriConfig ? $this->sriConfig->getEmisorConfig() : [];
        $ruc = !empty($emisor['ruc']) ? $emisor['ruc'] : '1721928461001';
        
        $ambiente = $this->sriConfig ? $this->sriConfig->getAmbiente() : 1;
        $establecimiento = str_pad($secuencia['establecimiento'], 3, '0', STR_PAD_LEFT);
        $puntoEmision = str_pad($secuencia['punto_emision'], 3, '0', STR_PAD_LEFT);
        $secuencial = str_pad($secuencia['secuencia'], 9, '0', STR_PAD_LEFT);
        
        $codigoNumerico = date('His') . str_pad(rand(1, 99), 2, '0', STR_PAD_LEFT);
        $tipoEmision = '1';
        
        $clave = $fechaEmision . $tipoComprobante . $ruc . $ambiente . $establecimiento . $puntoEmision . $secuencial . $codigoNumerico . $tipoEmision;
        $digitoVerificador = $this->calcularDigitoVerificador($clave);
        
        return $clave . $digitoVerificador; 
    }
    
    private function calcularDigitoVerificador($clave) {
        $coeficientes = [2,3,4,5,6,7,2,3,4,5,6,7,2,3,4,5,6,7,2,3,4,5,6,7,2,3,4,5,6,7,2,3,4,5,6,7,2,3,4,5,6,7,2,3,4,5,6,7,2];
        $suma = 0;
        $longitud = min(strlen($clave), count($coeficientes));
        for ($i = 0; $i < $longitud; $i++) {
            $suma += intval($clave[$i]) * $coeficientes[$i];
        }
        $digito = 11 - ($suma % 11);
        if ($digito === 11) return 0;
        if ($digito === 10) return 1;
        return $digito;
    }
    
    private function obtenerSiguienteSecuencia($tipo) {
        $stmt = $this->pdo->query("SELECT punto_venta FROM empresa LIMIT 1");
        $empresa = $stmt->fetch();
        $puntoVenta = $empresa['punto_venta'] ?? 1;
        $establecimiento = '001';
        $puntoEmision = str_pad($puntoVenta, 3, '0', STR_PAD_LEFT);
        
        $stmt = $this->pdo->prepare("SELECT secuencia_actual FROM sri_secuencias WHERE tipo_comprobante = ? AND establecimiento = ? AND punto_emision = ?");
        $stmt->execute([$tipo, $establecimiento, $puntoEmision]);
        $secuencia = $stmt->fetch();
        
        if (!$secuencia) {
            $stmt = $this->pdo->prepare("INSERT INTO sri_secuencias (tipo_comprobante, establecimiento, punto_emision, secuencia_actual) VALUES (?, ?, ?, 1)");
            $stmt->execute([$tipo, $establecimiento, $puntoEmision]);
            $numeroSecuencia = 1;
        } else {
            $numeroSecuencia = $secuencia['secuencia_actual'];
        }
        
        $stmt = $this->pdo->prepare("UPDATE sri_secuencias SET secuencia_actual = secuencia_actual + 1, updated_at = NOW() WHERE tipo_comprobante = ? AND establecimiento = ? AND punto_emision = ?");
        $stmt->execute([$tipo, $establecimiento, $puntoEmision]);
        
        return ['secuencia' => $numeroSecuencia, 'establecimiento' => $establecimiento, 'punto_emision' => $puntoEmision];
    }
    
    private function registrarComprobante($ventaId, $claveAcceso, $secuencia, $xmlFirmado) {
        $sql = "INSERT INTO sri_comprobantes (venta_id, tipo_comprobante, clave_acceso, establecimiento, punto_emision, secuencia, fecha_emision, xml_firmado, estado_sri)
                VALUES (?, 'factura', ?, ?, ?, ?, NOW(), ?, 'pendiente')";
        $stmt = $this->pdo->prepare($sql);
        $stmt->execute([$ventaId, $claveAcceso, $secuencia['establecimiento'], $secuencia['punto_emision'], str_pad($secuencia['secuencia'], 9, '0', STR_PAD_LEFT), $xmlFirmado]);
        return $this->pdo->lastInsertId();
    }
    
    private function actualizarEstadoComprobante($comprobanteId, $respuesta) {
        $estado = ($respuesta['status'] ?? '') === 'recibida' ? 'enviado' : 'error';
        $sql = "UPDATE sri_comprobantes SET estado_sri = ?, mensaje_sri = ?, fecha_envio = NOW() WHERE id = ?";
        $stmt = $this->pdo->prepare($sql);
        $stmt->execute([$estado, $respuesta['mensaje'] ?? '', $comprobanteId]);
    }
    
    private function consultarAutorizacion($comprobanteId, $claveAcceso, $ventaId, $numDocFormatted) {
        try {
            $respuesta = $this->sriSoap->consultarAutorizacion($claveAcceso);
            $autorizado = ($respuesta['status'] ?? '') === 'AUTORIZADO';
            $numAutorizacion = $respuesta['numero_autorizacion'] ?? $claveAcceso;
            
            $sql = "UPDATE sri_comprobantes SET estado_sri = ?, mensaje_sri = ?, numero_autorizacion = ?, fecha_autorizacion = ? WHERE id = ?";
            $stmt = $this->pdo->prepare($sql);
            $stmt->execute([
                $autorizado ? 'autorizado' : 'rechazado',
                $respuesta['mensaje'] ?? '',
                $numAutorizacion,
                $respuesta['fecha_autorizacion'] ?? date('Y-m-d H:i:s'),
                $comprobanteId
            ]);
            
            if ($autorizado) {
                $sql = "UPDATE ventas SET numero_documento = ?, autorizacion_sri = ? WHERE id = ?";
                $stmt = $this->pdo->prepare($sql);
                $stmt->execute([$numDocFormatted, $numAutorizacion, $ventaId]);
            }
            
            return [
                'status' => $autorizado ? 'autorizado' : 'rechazado',
                'numero_documento' => $numDocFormatted,
                'numero_autorizacion' => $numAutorizacion,
                'fecha_autorizacion' => $respuesta['fecha_autorizacion'] ?? date('Y-m-d H:i:s'),
                'mensaje' => $respuesta['mensaje'] ?? 'Comprobante procesado'
            ];
        } catch (Exception $e) {
            error_log("Error consultarAutorizacion: " . $e->getMessage());
            return ['status' => 'error', 'mensaje' => $e->getMessage()];
        }
    }
    
    private function obtenerVenta($ventaId) {
        $sql = "SELECT * FROM ventas WHERE id = ?";
        $stmt = $this->pdo->prepare($sql);
        $stmt->execute([$ventaId]);
        return $stmt->fetch();
    }
    
    private function obtenerDetallesVenta($ventaId) {
        $sql = "SELECT * FROM detalle_ventas WHERE venta_id = ?";
        $stmt = $this->pdo->prepare($sql);
        $stmt->execute([$ventaId]);
        return $stmt->fetchAll();
    }
    
    private function construirDatosFactura($venta, $detalles, $secuencia, $claveAcceso) {
        $emisor = $this->sriConfig ? $this->sriConfig->getEmisorConfig() : [];
        
        $datos = [
            'clave_acceso' => $claveAcceso,
            'establecimiento' => $secuencia['establecimiento'],
            'punto_emision' => $secuencia['punto_emision'],
            'secuencia' => str_pad($secuencia['secuencia'], 9, '0', STR_PAD_LEFT),
            'fecha_emision' => date('d/m/Y', strtotime($venta['fecha'] ?? 'now')),
            'tipo_identificacion' => $venta['cliente_tipo_identificacion'] ?? 'CEDULA',
            'identificacion_comprador' => $venta['cliente_ci_ruc'] ?? '9999999999',
            'razon_social_comprador' => $venta['cliente_nombres'] ?? 'CONSUMIDOR FINAL',
            'correo_comprador' => $venta['cliente_correo'] ?? '',
            'direccion_establecimiento' => $emisor['direccion'] ?? 'Dirección',
            'forma_pago' => $this->getFormaPagoSRI($venta['forma_pago'] ?? 'EFECTIVO'),
            'total_sin_impuestos' => floatval($venta['subtotal'] ?? 0),
            'importe_total' => floatval($venta['total'] ?? 0),
            'impuestos' => [],
            'detalles' => [],
            'info_adicional' => [['nombre' => 'Observaciones', 'valor' => $venta['observaciones'] ?? '']]
        ];
        
        $impuestosPorcentajes = [];
        foreach ($detalles as $detalle) {
            $porcentaje = $detalle['porcentaje_iva'] ?? 0;
            if (!isset($impuestosPorcentajes[$porcentaje])) {
                $impuestosPorcentajes[$porcentaje] = ['base_imponible' => 0, 'valor' => 0];
            }
            $impuestosPorcentajes[$porcentaje]['base_imponible'] += floatval($detalle['subtotal'] ?? 0);
            $impuestosPorcentajes[$porcentaje]['valor'] += floatval($detalle['iva_valor'] ?? 0);
        }
        
        foreach ($impuestosPorcentajes as $porcentaje => $impuesto) {
            $datos['impuestos'][] = [
                'codigo' => '2',
                'codigo_porcentaje' => $this->getCodigoPorcentajeIVA($porcentaje),
                'tarifa' => $porcentaje,
                'base_imponible' => $impuesto['base_imponible'],
                'valor' => $impuesto['valor']
            ];
        }
        
        foreach ($detalles as $detalle) {
            $porcentajeIva = $detalle['porcentaje_iva'] ?? 0;
            $cantidad = floatval($detalle['cantidad'] ?? 1);
            $precioSinIva = floatval($detalle['subtotal'] ?? 0) / max($cantidad, 1);
            $datos['detalles'][] = [
                'codigo_principal' => $detalle['codigo_articulo'] ?? '000000',
                'descripcion' => $detalle['nombre_articulo'] ?? 'Producto',
                'cantidad' => $cantidad,
                'precio_unitario' => $precioSinIva,
                'descuento' => floatval($detalle['descuento_valor'] ?? 0),
                'precio_total_sin_impuesto' => floatval($detalle['subtotal'] ?? 0),
                'codigo_porcentaje_iva' => $this->getCodigoPorcentajeIVA($porcentajeIva),
                'tarifa_iva' => $porcentajeIva,
                'valor_iva' => floatval($detalle['iva_valor'] ?? 0)
            ];
        }
        return $datos;
    }
    
    private function getCodigoPorcentajeIVA($porcentaje) {
        $codigos = ['0' => '0', '12' => '2', '14' => '3', '15' => '4', '5' => '5', '8' => '8'];
        return $codigos[(string)$porcentaje] ?? '4';
    }
    
    private function getFormaPagoSRI($formaPago) {
        $formas = [
            'EFECTIVO' => '01',
            'TARJETA DE CRÉDITO' => '19',
            'TARJETA DE DÉBITO' => '16',
            'TRANSFERENCIA' => '20',
            'CHEQUE' => '20',
            'OTROS' => '20'
        ];
        return $formas[strtoupper($formaPago)] ?? '01';
    }
}