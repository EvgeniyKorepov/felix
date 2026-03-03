<?php

if (version_compare(phpversion(), '8', '>=')) {
	require_once 'smarty4/Smarty.class.php';
}
else {
	require_once 'smarty3/Smarty.class.php';
}

function autoload($class_name)
{
	if (strpos($class_name,'Smarty') === false)
	{
		require_once str_replace("\\", '/', $class_name).'.php';
	}
}

class config
{
	const PRODUCT_NAME = 'felix';
	//
	static $dir_root;
	static $dir_php;
	// templates
	static $dir_templates;
	static $dir_templates_c;
	//
//	static $dir_docfiles;
//	static $dir_docfiles_c;
	//
	static $rpc_server= array('host' => '127.0.0.1', 'port' => '1113', 'protocol' => 'json');
	static $system_rpc_server= array('host' => '127.0.0.1', 'port' => '1112', 'protocol' => 'json');
	//
	static function init()
	{
		self::$dir_root= realpath(getcwd().'/../');
		self::$dir_php= self::$dir_root.'/php';
		set_include_path(get_include_path().PATH_SEPARATOR.self::$dir_php);
		//
		self::$dir_templates= self::$dir_root.'/templates';
		self::$dir_templates_c= '/tmp/'.self::PRODUCT_NAME.'_wi_admin_templates_c'; @mkdir(self::$dir_templates_c);
//		self::$dir_docfiles= '/var/lib/'.self::PRODUCT_NAME;
//		self::$dir_docfiles_c= self::$dir_templates_c;
		//
		spl_autoload_register('\autoload');
	}

	// поиск файлов по маске (рекурсивное сканирование директорий)
	static function rglob($pattern, $flags = 0)
	{
		$files= glob($pattern, $flags);
		foreach (glob(dirname($pattern).'/*', GLOB_ONLYDIR|GLOB_NOSORT) as $dir)
		{
			$files= array_merge($files, self::rglob($dir.'/'.basename($pattern), $flags));
		}
		return $files;
	}

}
//
config::init();
//
?>
