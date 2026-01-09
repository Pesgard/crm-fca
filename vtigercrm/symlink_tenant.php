<?php
// Obtener el subdominio ( tenant )
$domain = $_SERVER[ 'HTTP_HOST' ];
// Ejemplo: tenant1.localhost
$tenant = explode( '.', $domain )[ 0 ];
// Extraer 'tenant1'

//* Ruta al archivo de configuración del tenant
$configFile = __DIR__ ."/tenant_config/{$tenant}_config.inc.php";
// echo( $tenant."\n" );

// Verificar si el archivo de configuración existe
if ( file_exists( $configFile ) ) {
    // echo( 'Config Was found '."\n" );

    // echo file_get_contents( $configFile  );

    
    //* Crear un enlace simbólico
    if ( file_exists( __DIR__ . '/config.inc.php' ) ) {
        //* Must be not exist or be combined
        //! Eliminar el enlace existente
         unlink( __DIR__ . '/config.inc.php' );
    }
    
    symlink( $configFile, __DIR__. '/config.inc.php' );
    
    // echo file_get_contents( $configFile  );
}

