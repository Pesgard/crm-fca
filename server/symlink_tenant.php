<?php
// Obtener el subdominio ( tenant )
// Este va en la raiz de vtiger y se incluye en index.php
$domain = $_SERVER[ 'HTTP_HOST' ];
// Ejemplo: tenant1.localhost
$tenant = explode( '.', $domain )[ 0 ];
// Extraer 'tenant1'

$THIS_DIR = dirname( __FILE__ );

// Ruta al archivo de configuración del tenant
$configFile = $THIS_DIR . "/config/{$tenant}_config.inc.php";

// Verificar si el archivo de configuración existe
if ( file_exists( $configFile ) ) {
    // Crear un enlace simbólico
    if ( file_exists( $THIS_DIR . '/config.inc.php' ) ) {
        unlink( $THIS_DIR . '/config.inc.php' );
        // Eliminar el enlace existente
    }
    symlink( $configFile, $THIS_DIR . '/config.inc.php' );

} else {
    // Redirigir al asistente de instalación si no existe el archivo de configuración
    // header( 'Location: index.php' );
    // exit;
}

// Continuar con la ejecución normal de Vtiger
// require 'index.php';