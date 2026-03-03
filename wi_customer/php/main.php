<?php

require_once 'libapi.php';

function main()
{
//	echo phpinfo(); return;

	$api= new c_api();
	$api->handle();
}

main();

?>
