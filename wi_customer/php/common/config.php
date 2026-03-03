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
	//
	static $dir_root;
	static $dir_php;
	// templates
	static $dir_templates;
	static $dir_templates_c;
	//
	static $business_logic_address= "127.0.0.1";
	static $business_logic_port= "1113";
	static $business_logic_protocol= "json";
	static $default_socket_timeout= 30; // таймаут ожидания ответа от RPC сервера
	//
	static function init()
	{
		self::$dir_root= realpath(getcwd().'/../');
		self::$dir_php= self::$dir_root.'/php';
		set_include_path(get_include_path().PATH_SEPARATOR.self::$dir_php);
		//
		self::$dir_templates= self::$dir_root.'/templates';
		self::$dir_templates_c= '/tmp/felix_wi_customer_templates_c'; @mkdir(self::$dir_templates_c);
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
