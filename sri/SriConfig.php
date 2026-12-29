<?php
/**
 * Clase de configuración SRI desde base de datos
 * Archivo: sri/SriConfig.php
 */
class SriConfig {
    private $pdo;
    private $configCache = [];
    private $tabla = 'sri_configuracion';
    
    public function __construct($pdo) {
        $this->pdo = $pdo;
        $this->cargarConfiguracionDesdeBD();
    }
    
    private function cargarConfiguracionDesdeBD() {
        try {
            $stmt = $this->pdo->query("SELECT clave, valor, tipo_dato FROM {$this->tabla}");
            $configs = $stmt->fetchAll();
            
            if (empty($configs)) {
                error_log("ADVERTENCIA: Tabla 'sri_configuracion' vacía. Usando valores por defecto (AMBIENTE PRUEBAS).");
                $this->configCache = $this->getDefaultConfig();
                return;
            }
            
            foreach ($configs as $config) {
                $this->configCache[$config['clave']] = $this->convertirTipo($config['valor'], $config['tipo_dato']);
            }
            error_log("Configuraciones SRI cargadas exitosamente desde BD: " . count($configs) . " registros");
            
        } catch (Exception $e) {
            error_log("ERROR al cargar configuración SRI: " . $e->getMessage() . " - Usando valores por defecto.");
            $this->configCache = $this->getDefaultConfig();
        }
    }
    
    private function getDefaultConfig() {
        return [
            'ambiente' => 1,
            'tipo_emision' => 1,
            'ruta_firma_p12' => 'DOCUMENTOSRI/FIRMAS/firma.p12',
            'clave_firma' => 'DARQUEA8461*',
            'url_recepcion_pruebas' => 'https://celcer.sri.gob.ec/comprobantes-electronicos-ws/RecepcionComprobantesOffline?wsdl',
            'url_autorizacion_pruebas' => 'https://celcer.sri.gob.ec/comprobantes-electronicos-ws/AutorizacionComprobantesOffline?wsdl',
            'url_recepcion_produccion' => 'https://cel.sri.gob.ec/comprobantes-electronicos-ws/RecepcionComprobantes?wsdl',
            'url_autorizacion_produccion' => 'https://cel.sri.gob.ec/comprobantes-electronicos-ws/AutorizacionComprobantes?wsdl'
        ];
    }
    
    private function convertirTipo($valor, $tipo) {
        switch ($tipo) {
            case 'integer': return intval($valor);
            case 'boolean': return strtoupper($valor) === 'SI' || strtoupper($valor) === 'TRUE' || $valor === '1';
            case 'json': return json_decode($valor, true);
            default: return $valor;
        }
    }
    
    public function get($clave, $default = null) {
        return $this->configCache[$clave] ?? $default;
    }
    
    public function getEmisorConfig() {
        return [
            'ruc' => $this->get('sri_emisor_ruc', $this->get('ruc')),
            'razon_social' => $this->get('sri_emisor_razon_social', $this->get('razon_social')),
            'nombre_comercial' => $this->get('sri_emisor_nombre_comercial', $this->get('nombre_comercial')),
            'tipo_contribuyente' => $this->get('sri_emisor_tipo_contribuyente', $this->get('tipo_contribuyente')),
            'obligado_contabilidad' => $this->get('sri_emisor_obligado_contabilidad', $this->get('obligado_contabilidad')),
            'direccion' => $this->get('sri_emisor_direccion', $this->get('direccion')),
            'telefono' => $this->get('sri_emisor_telefono', $this->get('telefono')),
            'correo' => $this->get('sri_emisor_correo', $this->get('correo'))
        ];
    }
    
    public function getUrlRecepcion() {
        $ambiente = $this->getAmbiente();
        if ($ambiente == 1) {
            return $this->get('url_recepcion_pruebas', $this->get('sri_url_recepcion_pruebas'));
        }
        return $this->get('url_recepcion_produccion', $this->get('sri_url_recepcion_produccion'));
    }
    
    public function getUrlAutorizacion() {
        $ambiente = $this->getAmbiente();
        if ($ambiente == 1) {
            return $this->get('url_autorizacion_pruebas', $this->get('sri_url_autorizacion_pruebas'));
        }
        return $this->get('url_autorizacion_produccion', $this->get('sri_url_autorizacion_produccion'));
    }
    
    public function getCertificadoPassword() {
        return $this->get('clave_firma', $this->get('sri_certificado_password'));
    }
    
    public function getCertificadoRuta() {
        $rutaBD = $this->get('ruta_firma_p12', $this->get('sri_certificado_ruta'));
        
        // 1. Probar ruta absoluta
        if (file_exists($rutaBD)) {
            return $rutaBD;
        }
        
        // 2. Probar dentro del proyecto
        $rutaProyecto = dirname(__DIR__) . '/' . ltrim($rutaBD, '/');
        if (file_exists($rutaProyecto)) {
            return $rutaProyecto;
        }
        
        // 3. Ruta por defecto en DOCUMENTOSRI/FIRMAS/
        return dirname(__DIR__) . '/DOCUMENTOSRI/FIRMAS/firma.p12';
    }
    
    public function getAmbiente() {
        return intval($this->get('ambiente', $this->get('sri_ambiente', 1)));
    }
    
    public function isModoPruebas() {
        return $this->getAmbiente() == 1;
    }
    
    public function isModoProduccion() {
        return $this->getAmbiente() == 2;
    }
}
?>