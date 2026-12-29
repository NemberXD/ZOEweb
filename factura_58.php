<?php
ini_set('display_errors', 0);
error_reporting(0);

if (ob_get_length()) {
    ob_end_clean();
}

header('Content-Type: application/json; charset=utf-8');

// Función auxiliar para codificar texto correctamente a ISO-8859-1 (FPDF)
function txtPdf($texto) {
    return mb_convert_encoding($texto ?? '', 'ISO-8859-1', 'UTF-8');
}

try {
    $ruta_config = __DIR__ . '/config/config.php';
    if (!file_exists($ruta_config)) {
        $ruta_config = __DIR__ . '/../config/config.php';
        if (!file_exists($ruta_config)) {
            throw new Exception("No se encontró el archivo de configuración config.php");
        }
    }
    require_once($ruta_config);

    if (!isset($pdo) || !($pdo instanceof PDO)) {
        throw new Exception("La conexión a la base de datos (\$pdo) no se estableció correctamente en config.php");
    }

    $ruta_fpdf = 'fpdf/fpdf.php';
    if (!file_exists($ruta_fpdf)) {
        $ruta_fpdf = __DIR__ . '/fpdf/fpdf.php';
        if (!file_exists($ruta_fpdf)) {
            echo json_encode(['status' => 'error', 'mensaje' => "No se encontró FPDF"]);
            exit();
        }
    }
    require_once($ruta_fpdf);

    $ventaId = $_POST['venta_id'] ?? $_GET['venta_id'] ?? null;
    if (!$ventaId) {
        $datos = json_decode($_POST['datos'] ?? '{}', true);
        $ventaId = $datos['venta_id'] ?? null;
    }

    if (!$ventaId) {
        $stmtUltimaVenta = $pdo->query("SELECT id FROM ventas ORDER BY id DESC LIMIT 1");
        $ultimaVenta = $stmtUltimaVenta->fetch();
        if ($ultimaVenta) {
            $ventaId = $ultimaVenta['id'];
        } else {
            throw new Exception("No se encontró ninguna venta");
        }
    }

    // 1. Obtener información de SRI
    $sriInfo = null;
    $stmtSri = $pdo->prepare("SELECT * FROM sri_comprobantes WHERE venta_id = :venta_id ORDER BY id DESC LIMIT 1");
    $stmtSri->execute(['venta_id' => $ventaId]);
    $sriInfo = $stmtSri->fetch();

    if (!$sriInfo) {
        $stmtVentaCheck = $pdo->prepare("SELECT tipo_documento, autorizacion_sri, numero_documento FROM ventas WHERE id = :id");
        $stmtVentaCheck->execute(['id' => $ventaId]);
        $ventaCheck = $stmtVentaCheck->fetch();
        if ($ventaCheck && strtolower($ventaCheck['tipo_documento']) === 'factura' && !empty($ventaCheck['autorizacion_sri'])) {
            $sriInfo = [
                'numero_autorizacion' => $ventaCheck['autorizacion_sri'],
                'clave_acceso'        => $ventaCheck['autorizacion_sri'],
                'estado_sri'          => 'autorizado',
                'mensaje_sri'         => 'AUTORIZADO',
                'fecha_autorizacion'  => null,
                'tipo_comprobante'    => 'factura'
            ];
        }
    }
    
    // 2. Obtener datos de empresa y venta
    $stmtEmpresa = $pdo->query("SELECT nombre_empresa, nombre_titular, ruc, tipo_contribuyente, direccion, localidad FROM empresa LIMIT 1");
    $empresa = $stmtEmpresa->fetch();

    $stmtVenta = $pdo->prepare("SELECT * FROM ventas WHERE id = :id");
    $stmtVenta->execute(['id' => $ventaId]);
    $venta = $stmtVenta->fetch();

    if (!$venta) {
        throw new Exception("Venta no encontrada con ID: $ventaId");
    }

    // 3. Formatear el Número de Documento Oficial SRI (001-001-000000XXX)
    $numDoc = '';
    if (!empty($sriInfo['establecimiento']) && !empty($sriInfo['punto_emision']) && !empty($sriInfo['secuencia'])) {
        $numDoc = sprintf(
            '%03d-%03d-%09d',
            $sriInfo['establecimiento'],
            $sriInfo['punto_emision'],
            $sriInfo['secuencia']
        );
    } elseif (!empty($venta['numero_documento']) && strlen(trim($venta['numero_documento'])) <= 17 && strpos($venta['numero_documento'], '-') !== false) {
        $numDoc = trim($venta['numero_documento']);
    } else {
        $numDoc = sprintf('001-001-%09d', $venta['id']);
    }

    // 4. Obtener datos del cliente
    $clienteData = null;
    if (!empty($venta['cliente_ci_ruc'])) {
        $stmtCliente = $pdo->prepare("SELECT nombres, ci_ruc, direccion, tipo_identificacion FROM clientes WHERE ci_ruc = :ci_ruc LIMIT 1");
        $stmtCliente->execute(['ci_ruc' => $venta['cliente_ci_ruc']]);
        $clienteData = $stmtCliente->fetch();
    }

    if (!$clienteData) {
        $clienteData = [
            'nombres'             => $venta['cliente_nombres'] ?? 'CONSUMIDOR FINAL',
            'ci_ruc'              => $venta['cliente_ci_ruc'] ?? '9999999999999',
            'direccion'          => $venta['cliente_direccion'] ?? 'S/N',
            'tipo_identificacion' => $venta['cliente_tipo_identificacion'] ?? 'CEDULA'
        ];
    }

    // 5. Detalle de items
    $stmtDetalle = $pdo->prepare("SELECT cantidad, nombre_articulo, precio_unitario, precio_total, subtotal, porcentaje_iva, iva_valor FROM detalle_ventas WHERE venta_id = :venta_id");
    $stmtDetalle->execute(['venta_id' => $ventaId]);
    $detalles = $stmtDetalle->fetchAll();

    $tipoDocumento = isset($venta['tipo_documento']) ? strtoupper($venta['tipo_documento']) : 'RECIBO';
    $esFactura = ($tipoDocumento === 'FACTURA');
    $tieneSRI = $esFactura && $sriInfo;
    $sriAutorizado = $tieneSRI && ($sriInfo['estado_sri'] === 'autorizado' || !empty($sriInfo['numero_autorizacion']));
    
    $anchoTicket = 56;
    $margen = 2;
    $anchoUtil = $anchoTicket - ($margen * 2); 

    // Agrupar impuestos
    $agrupadoIva = [];
    foreach ($detalles as $det) {
        $porc   = isset($det['porcentaje_iva']) ? (float)$det['porcentaje_iva'] : 0;
        $valIva = isset($det['iva_valor']) ? (float)$det['iva_valor'] : ((float)($det['subtotal'] ?? 0) * ($porc / 100));

        if (!isset($agrupadoIva[$porc])) {
            $agrupadoIva[$porc] = 0;
        }
        $agrupadoIva[$porc] += $valIva;
    }
    ksort($agrupadoIva);

    $textoObservacion = !empty($venta['observaciones']) ? trim($venta['observaciones']) : '';
    $lineasObsCount = 1;

    // Calcular líneas SRI para alto dinámico
    $lineasSRI = 0;
    if ($tieneSRI) {
        $lineasSRI += 2; // Título + Número de Doc
        $claveAcceso = $sriInfo['clave_acceso'] ?? $sriInfo['numero_autorizacion'] ?? '';
        if (!empty($claveAcceso)) {
            $lineasSRI += 3; // Etiqueta + 2 líneas de clave
        }
        if (!empty($sriInfo['fecha_autorizacion'])) {
            $lineasSRI += 1;
        }
        if (!$sriAutorizado) {
            $lineasSRI += 2;
        }
        $lineasSRI += 1; // Separador
    }
    
    if (!empty($textoObservacion)) {
        $pdfMedidor = new FPDF('P', 'mm', array(56, 200));
        $pdfMedidor->AddPage();
        $pdfMedidor->SetFont('Arial', '', 7);
        
        $textoFinal = txtPdf('OBSERVACION: ' . $textoObservacion);
        $lineas = explode("\n", $textoFinal);
        $lineasObsCount = 0;
        foreach ($lineas as $l) {
            $anchoTexto = $pdfMedidor->GetStringWidth($l);
            $lineasEnLinea = ceil($anchoTexto / ($anchoUtil - 1));
            $lineasObsCount += max(1, $lineasEnLinea);
        }
    }

    // 6. Cálculo del alto total del ticket
    $margenSuperior = 4;
    $margenInferior = 4;

    $alturaEncabezado = 18;
    if (!empty($empresa['nombre_titular']) && $empresa['nombre_titular'] !== $empresa['nombre_empresa']) {
        $alturaEncabezado += 3;
    }
    if ($tieneSRI) {
        $alturaEncabezado += 2;
    }

    $alturaVenta = 19;
    $cantProductos = count($detalles) > 0 ? count($detalles) : 1;
    $alturaDetalles = 5 + ($cantProductos * 3);

    $cantTarifasIva = count($agrupadoIva);
    $lineasTotales  = 2 + $cantTarifasIva;
    if ((float)($venta['descuento_total'] ?? 0) > 0) $lineasTotales++;
    
    $alturaTotales = $lineasTotales * 3;
    $alturaPie = 2 + 3 + ($lineasObsCount * 3) + 2 + 3;
    $alturaSRI = $lineasSRI * 3.5;

    $alturaTotal = $margenSuperior + $alturaEncabezado + $alturaSRI + $alturaVenta + $alturaDetalles + $alturaTotales + $alturaPie + $margenInferior;
    
    // 7. Generar documento PDF
    $pdf = new FPDF('P', 'mm', array($anchoTicket, $alturaTotal));
    $pdf->SetMargins($margen, $margenSuperior, $margen); 
    $pdf->AddPage();
    $pdf->SetY($margenSuperior);
    $pdf->SetAutoPageBreak(false);

    // Encabezado Empresa
    $pdf->SetX($margen); 
    $pdf->SetFont('Arial', 'B', 8.5);
    $pdf->Cell($anchoUtil, 4, txtPdf($empresa['nombre_empresa']), 0, 1, 'C');
    
    if (!empty($empresa['nombre_titular']) && $empresa['nombre_titular'] !== $empresa['nombre_empresa']) {
        $pdf->SetX($margen);
        $pdf->SetFont('Arial', '', 7);
        $pdf->Cell($anchoUtil, 3, txtPdf($empresa['nombre_titular']), 0, 1, 'C');
    }

    $pdf->SetFont('Arial', '', 7);
    $pdf->SetX($margen);
    $pdf->Cell($anchoUtil, 3, txtPdf($empresa['direccion']), 0, 1, 'C');
    
    $pdf->SetX($margen);
    $pdf->Cell($anchoUtil, 3, 'RUC: ' . $empresa['ruc'], 0, 1, 'C');
    
    $pdf->SetX($margen);
    $pdf->Cell($anchoUtil, 3, txtPdf('RÉGIMEN: ' . $empresa['tipo_contribuyente']), 0, 1, 'C');
    
    $pdf->SetX($margen);
    $pdf->Cell($anchoUtil, 2, '-------------------------------------------------------', 0, 1, 'C');

    // Bloque SRI / Documento
    if ($tieneSRI) {
        $pdf->SetX($margen);
        $pdf->SetFont('Arial', 'B', 8);
        $pdf->Cell($anchoUtil, 4, 'FACTURA ELECTRONICA', 0, 1, 'C');
        
        // Número de documento formateado correctamente
        $pdf->SetX($margen);
        $pdf->SetFont('Arial', 'B', 7);
        $pdf->Cell($anchoUtil, 3, txtPdf('Nº: ') . $numDoc, 0, 1, 'C');

        $claveAcceso = $sriInfo['clave_acceso'] ?? $sriInfo['numero_autorizacion'] ?? '';
        if (!empty($claveAcceso)) {
            $pdf->SetX($margen);
            $pdf->SetFont('Arial', 'B', 5);
            $pdf->Cell($anchoUtil, 2.5, 'CLAVE DE ACCESO / AUTORIZACION:', 0, 1, 'C');
            
            $pdf->SetX($margen);
            $pdf->SetFont('Arial', '', 5);
            if (strlen($claveAcceso) > 25) {
                $pdf->Cell($anchoUtil, 2.5, substr($claveAcceso, 0, 25), 0, 1, 'C');
                $pdf->SetX($margen);
                $pdf->Cell($anchoUtil, 2.5, substr($claveAcceso, 25), 0, 1, 'C');
            } else {
                $pdf->Cell($anchoUtil, 2.5, $claveAcceso, 0, 1, 'C');
            }
        }

        if (!empty($sriInfo['fecha_autorizacion'])) {
            $pdf->SetX($margen);
            $pdf->SetFont('Arial', '', 5);
            $fechaAut = date('d/m/Y H:i:s', strtotime($sriInfo['fecha_autorizacion']));
            $pdf->Cell($anchoUtil, 2.5, 'FECHA AUT.: ' . $fechaAut, 0, 1, 'C');
        }

        if (!$sriAutorizado) {
            $pdf->SetX($margen);
            $pdf->SetFont('Arial', 'B', 5);
            $estado = $sriInfo['estado_sri'] ?? 'pendiente';
            $mensaje = $sriInfo['mensaje_sri'] ?? '';
            
            $pdf->Cell($anchoUtil, 2.5, 'ESTADO SRI: ' . strtoupper($estado), 0, 1, 'C');
            if (!empty($mensaje)) {
                $pdf->SetX($margen);
                $pdf->SetFont('Arial', 'I', 4.5);
                $pdf->Cell($anchoUtil, 2.5, substr($mensaje, 0, 40), 0, 1, 'C');
            }
        }

        $pdf->SetX($margen);
        $pdf->SetFont('Arial', '', 6);
        $pdf->Cell($anchoUtil, 2, '-------------------------------------------------------', 0, 1, 'C');
    } else {
        $pdf->SetX($margen);
        $pdf->SetFont('Arial', 'B', 8);
        $pdf->Cell($anchoUtil, 4, 'RECIBO DE VENTA', 0, 1, 'C');
        
        $numDoc = !empty($venta['numero_documento']) ? $venta['numero_documento'] : 'REC-' . str_pad($venta['id'], 6, '0', STR_PAD_LEFT);
        $pdf->SetX($margen);
        $pdf->SetFont('Arial', '', 6.5);
        $pdf->Cell($anchoUtil, 3, txtPdf('Nº: ') . $numDoc, 0, 1, 'C');
    }

    // Datos Venta / Cliente
    $fechaVenta = !empty($venta['fecha']) ? date('d/m/Y h:i:s a', strtotime($venta['fecha'])) : date('d/m/Y h:i:s a');
    $formaPago  = !empty($venta['forma_pago']) ? $venta['forma_pago'] : 'EFECTIVO';

    $pdf->SetFont('Arial', '', 7);
    $pdf->SetX($margen);
    $pdf->Cell($anchoUtil, 3, 'FECHA: ' . $fechaVenta, 0, 1, 'L');
    $pdf->SetX($margen);
    $pdf->Cell($anchoUtil, 3, txtPdf('PAGO: ' . $formaPago), 0, 1, 'L');
    
    $nombreCliente = txtPdf(substr($clienteData['nombres'], 0, 23));
    $pdf->SetX($margen);
    $pdf->Cell($anchoUtil, 3, 'CLIENTE: ' . $nombreCliente, 0, 1, 'L');
    
    $tipoIdent = $clienteData['tipo_identificacion'] ?? 'CEDULA';
    $pdf->SetX($margen);
    $pdf->Cell($anchoUtil, 3, $tipoIdent . ': ' . $clienteData['ci_ruc'], 0, 1, 'L');
    
    $pdf->SetX($margen);
    $pdf->Cell($anchoUtil, 3, txtPdf('DOMICILIO: ' . ($clienteData['direccion'] ? substr($clienteData['direccion'], 0, 23) : 'S/N')), 0, 1, 'L');
    
    $pdf->SetX($margen);
    $pdf->Cell($anchoUtil, 2, '-------------------------------------------------------', 0, 1, 'C');

    // Tabla de Items
    $pdf->SetFont('Arial', 'B', 7);
    $pdf->SetX($margen);
    $pdf->Cell(6, 3, 'CAN', 0, 0, 'L');
    $pdf->Cell(25, 3, 'DESCRIPCION', 0, 0, 'L');
    $pdf->Cell(10, 3, 'UNIT', 0, 0, 'R');
    $pdf->Cell(11, 3, 'TOTAL', 0, 1, 'R');

    $pdf->SetFont('Arial', '', 6.5);

    if (!empty($detalles)) {
        foreach ($detalles as $item) {
            $cantidad   = (float)($item['cantidad'] ?? 1);
            $nombre     = $item['nombre_articulo'] ?: 'PRODUCTO';
            $precioUnit = (float)($item['precio_unitario'] ?? 0.00);
            $precioTot  = (float)($item['precio_total'] ?? 0.00);

            $nombreCorto = txtPdf(substr($nombre, 0, 18));
            
            $pdf->SetX($margen);
            $pdf->Cell(6, 3, number_format($cantidad, 1), 0, 0, 'L');
            $pdf->Cell(25, 3, $nombreCorto, 0, 0, 'L');
            $pdf->Cell(10, 3, number_format($precioUnit, 2), 0, 0, 'R');
            $pdf->Cell(11, 3, number_format($precioTot, 2), 0, 1, 'R');
        }
    } else {
        $subtotalNum = (float)($venta['subtotal'] ?? 0.00);
        $pdf->SetX($margen);
        $pdf->Cell(6, 3, '1.0', 0, 0, 'L');
        $pdf->Cell(25, 3, txtPdf('CONSUMO GENERAL'), 0, 0, 'L');
        $pdf->Cell(10, 3, number_format($subtotalNum, 2), 0, 0, 'R');
        $pdf->Cell(11, 3, number_format($subtotalNum, 2), 0, 1, 'R');
    }

    $pdf->SetX($margen);
    $pdf->Cell($anchoUtil, 2, '-------------------------------------------------------', 0, 1, 'C');

    // Totales
    $pdf->SetFont('Arial', '', 7);
    $subtotalTotal  = (float)($venta['subtotal'] ?? 0);
    $descuentoTotal = (float)($venta['descuento_total'] ?? 0);
    $totalFinal     = (float)($venta['total'] ?? 0);

    foreach ($agrupadoIva as $porcentaje => $montoIva) {
        $labelIva = 'IVA TARIFA ' . number_format($porcentaje, 2) . '%:';
        $pdf->SetX($margen);
        $pdf->Cell(33, 3, $labelIva, 0, 0, 'R');
        $pdf->Cell(19, 3, '$' . number_format($montoIva, 2), 0, 1, 'R');
    }

    $pdf->SetX($margen);
    $pdf->Cell(33, 3, 'SUBTOTAL:', 0, 0, 'R');
    $pdf->Cell(19, 3, '$' . number_format($subtotalTotal, 2), 0, 1, 'R');

    if ($descuentoTotal > 0) {
        $pdf->SetX($margen);
        $pdf->Cell(33, 3, 'DESCUENTO:', 0, 0, 'R');
        $pdf->Cell(19, 3, '$' . number_format($descuentoTotal, 2), 0, 1, 'R');
    }

    $pdf->SetFont('Arial', 'B', 8);
    $pdf->SetX($margen);
    $pdf->Cell(33, 3.5, 'TOTAL:', 0, 0, 'R');
    $pdf->Cell(19, 3.5, '$' . number_format($totalFinal, 2), 0, 1, 'R');

    // Pie de Página
    $pdf->Ln(1);
    $pdf->SetFont('Arial', '', 7);
    
    $pdf->SetX($margen);
    $usuarioNombre = $_SESSION['usuario_nombre'] ?? 'DIEDAY SOFT';
    $pdf->Cell($anchoUtil, 3, 'VENDEDOR: ' . txtPdf($usuarioNombre), 0, 1, 'L');
    
    $pdf->SetX($margen);
    if (!empty($textoObservacion)) {
        $pdf->MultiCell($anchoUtil, 3, txtPdf('OBSERVACION: ' . $textoObservacion), 0, 'L');
    } else {
        $pdf->Cell($anchoUtil, 3, 'OBSERVACION: ------', 0, 1, 'L');
    }
    
    $pdf->Ln(1);
    $pdf->SetFont('Arial', 'B', 7);
    
    $pdf->SetX($margen);
    $pdf->Cell($anchoUtil, 3, '- Dieday Soft. | 1721928461001 | ZOE -', 0, 1, 'C');

    if ($sriAutorizado) {
        $pdf->Ln(1);
        $pdf->SetX($margen);
        $pdf->SetFont('Arial', 'I', 4.5);
        $pdf->Cell($anchoUtil, 2.5, 'COMPROBANTE AUTORIZADO POR EL SRI', 0, 1, 'C');
        $pdf->SetX($margen);
        $pdf->Cell($anchoUtil, 2.5, 'Verifique en: www.sri.gob.ec', 0, 1, 'C');
    } elseif ($tieneSRI && !$sriAutorizado) {
        $pdf->Ln(1);
        $pdf->SetX($margen);
        $pdf->SetFont('Arial', 'B', 4.5);
        $estado = $sriInfo['estado_sri'] ?? 'pendiente';
        if ($estado === 'pendiente') {
            $pdf->Cell($anchoUtil, 2.5, 'COMPROBANTE EN PROCESO DE AUTORIZACION', 0, 1, 'C');
        } elseif ($estado === 'rechazado') {
            $pdf->SetTextColor(255, 0, 0);
            $pdf->Cell($anchoUtil, 2.5, 'COMPROBANTE RECHAZADO POR EL SRI', 0, 1, 'C');
            $pdf->SetTextColor(0, 0, 0);
        } else {
            $pdf->Cell($anchoUtil, 2.5, 'COMPROBANTE PENDIENTE DE AUTORIZACION', 0, 1, 'C');
        }
    }
    
    $pdfBase64 = base64_encode($pdf->Output('S'));

    echo json_encode([
        'status'     => 'success',
        'pdf'        => $pdfBase64,
        'pdfBase64'  => $pdfBase64,
        'sri_info'   => $sriInfo,
        'es_factura' => $esFactura,
        'tiene_sri'  => $tieneSRI
    ]);
    exit();

} catch (Throwable $e) {
    error_log("Error en ticket PDF: " . $e->getMessage());
    echo json_encode([
        'status'  => 'error',
        'message' => $e->getMessage()
    ]);
    exit();
}
?>