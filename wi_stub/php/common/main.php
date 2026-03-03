<?php

if (version_compare(phpversion(), '8', '>=')) {
	require_once 'smarty4/Smarty.class.php';
}
else {
	require_once 'smarty3/Smarty.class.php';
}


function main() {
	//
	$dir_root= realpath(getcwd().'/../');
	$dir_templates= $dir_root.'/templates';
	$dir_templates_c= '/tmp/felix_wi_stub_templates_c';
	if (!@is_dir($dir_templates_c)) @mkdir($dir_templates_c);
	//
	$smarty= new Smarty();
	$smarty->setTemplateDir($dir_templates);
	$smarty->setCompileDir($dir_templates_c);
	$smarty->error_reporting= E_ALL & ~E_NOTICE & ~E_WARNING;
	//
	$smarty->assign('block_id', $_SERVER['BLOCK_ID']);
	$smarty->assign('customer_portal_link', $_SERVER['CUSTOMER_PORTAL_LINK']);
	$smarty->assign('tech_support_phone', $_SERVER['TECH_SUPPORT_PHONE']);
	//
	if (isset($_SERVER['MAIN_TPL'])) $smarty->display($_SERVER['MAIN_TPL']);
	else $smarty->display('common/main.tpl');
}

main();

?>
