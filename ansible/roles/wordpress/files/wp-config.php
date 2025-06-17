<?php
// -------------------------------------------------------
// Database settings
// --------------------------------------------------------
define( 'DB_NAME', 'database_name_here' );
define( 'DB_USER', 'username_here' );
define( 'DB_PASSWORD', 'password_here' );
define( 'DB_HOST', 'localhost' );
define( 'DB_CHARSET', 'utf8' );

// -------------------------------------------------------
// wp-offload media local settings
// --------------------------------------------------------
define( 'AS3CF_SETTINGS', serialize( array(
	'provider' => 'aws',
	'use-server-roles' => true,
) ) );

// -------------------------------------------------------
// WordPress database table prefix
// --------------------------------------------------------
$table_prefix = 'wp_';

// -------------------------------------------------------
// Absolute path to the WordPress directory
// --------------------------------------------------------
if ( ! defined( 'ABSPATH' ) ) {
	define( 'ABSPATH', __DIR__ . '/' );
}
require_once ABSPATH . 'wp-settings.php';
