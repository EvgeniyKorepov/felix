<?php

require_once 'config.php';
require_once 'm_session.php';
require_once 'tools.php';


class c_api
{
	public $session;
	public $smarty;
	public $tools;
	public $mobile_app= true;
//	const MAX_CONTENT_LENGTH = 2048; // 2K
	const MAX_CONTENT_LENGTH = 20971520; // 20M

	//
	//
	//
	function __construct()
	{
		$this->session= new c_session($this);
		//
//		setlocale(LC_ALL, 'ru_RU.utf8');
		//
		$this->smarty= new Smarty();
		$this->smarty->setTemplateDir(config::$dir_templates);
		$this->smarty->setCompileDir(config::$dir_templates_c);
		$this->smarty->error_reporting = E_ALL & ~E_NOTICE & ~E_WARNING;
		//
		$this->tools= new c_tools();
	}

	//
	//
	//
	function exec($cmd_name, $cmd_params= array(), $exec_params= array())
	{
		//
		$cmd_params['__initiator_type']= 2; // инициатор операции - пользователь
		$cmd_params['__initiator_id']= $this->session->customer_id; // передаем id пользователя
		//
		$context = stream_context_create(array(
			'http' => array(
				'method' => 'POST',
				'header' => 'Content-Type: application/json; charset=utf-8'.PHP_EOL,
				'content' => empty($cmd_params)?'':json_encode($cmd_params, JSON_UNESCAPED_UNICODE),
				'timeout' => config::$default_socket_timeout)));
		$url= 'http://'.config::$business_logic_address.':'.config::$business_logic_port.'/'.$cmd_name;
		$res= file_get_contents($url, false, $context);
		if ($res === false) throw new Exception('Error occured during command '."'".$cmd_name."'".' execution (Connection timed out).', -1);
		if (config::$business_logic_protocol == 'json')
		{
			$r= json_decode($res, true);
			if ($r['errno'] != 0)
			{
				$throw_exception= true;
				if (version_compare(phpversion(), '8', '>=')) {
					if (error_reporting() == (E_ERROR | E_CORE_ERROR | E_COMPILE_ERROR | E_USER_ERROR | E_RECOVERABLE_ERROR | E_PARSE) ||
						error_reporting() == 0)
						$throw_exception= false;
				}
				else {
					if (error_reporting() == 0)
						$throw_exception= false;
				}
				if ($throw_exception === true)
					throw new Exception((array_key_exists('errstr', $r)?$r['errstr']:''), (array_key_exists('errno', $r)?$r['errno']:-1));
			}
			return $r;
		}
		return $res;
	}

	//
	//
	//
	function handle()
	{
		// проверяем размер входных данных
		if ($_SERVER['REQUEST_METHOD'] === 'POST')
			if ( (int)$_SERVER['CONTENT_LENGTH'] > self::MAX_CONTENT_LENGTH ) return;

		//
		try
		{
			error_reporting(E_ALL & ~E_NOTICE); // включаем обработку ошибок (все ошибки, кроме E_NOTICE)
			//
			$auth_ok= $this->session->init();
			$action_id= $this->session->action_id;
			//
			if ($action_id === 'AUTH')
			{
				/////////////////
//				sleep(2);
				/////////////////
				$data= [];
				//
				if ($auth_ok) {
					$data= ['session_uid' => $this->session->uid, 'errno' => '0'];
				}
				else {
					$data= ['errno' => '1000', 'errstr' => 'auth error'];
				}
				print json_encode($data, JSON_UNESCAPED_UNICODE);
			}
			else
			{
				if ($auth_ok) {
					//
					//
					$this->smarty->assign($_POST);
					$this->smarty->assign('tools', $this->tools);
					if (isset($_SERVER['MAIN_CSS'])) $this->smarty->assign('main_css', $_SERVER['MAIN_CSS']);
					if (isset($_SERVER['EXTRA_MAIN_CSS'])) $this->smarty->assign('extra_main_css', $_SERVER['EXTRA_MAIN_CSS']);
					if (isset($_SERVER['MAIN_TPL'])) $this->smarty->assign('main_tpl', $_SERVER['MAIN_TPL']);
					else $this->smarty->assign('main_tpl', 'common/main.tpl');
					//
					$this->smarty->assign('mobile_app', true); // флаг мобильного приложения
					//
					for (;;)
					{
						$method= $this->session->method[$action_id];
//						$method= 'bl_customer_portal.main_menu.get';
						if (!$method) throw new Exception('Handler for action_id "'.$action_id.'" is not specified.');
						//
						if (preg_match('/^[a-zA-Z0-9_\.]+$/', $method) && !preg_match('/^\./', $method))
						{
							$m=  preg_replace('/\.*[^\.]*$/', '', $method);
							$filename= str_replace('.', '/', $m).'.php';
							$classname= str_replace('.', "\\", $m);
							$funcname= preg_replace('/(.*)\.([^\.]+)$/','API_$2', $method);
							//
							$result= $classname::$funcname($this);
							if (isset($result['action_id']))
							{
								$action_id= $result['action_id'];
								$this->session->action_id= $action_id;
								continue;
							}
							else if (isset($result['html'])) {
								print $result['html'];
							}
							else if (isset($result['data'])) print json_encode($result['data'], JSON_UNESCAPED_UNICODE);
							else {}
						}
						else throw new Exception('Unknown API method: '.$method);
						//
						break;
					}
				} else {
					$data= ['errno' => '1001', 'errstr' => 'wrong session key'];
					print json_encode($data, JSON_UNESCAPED_UNICODE);
					header('Location: 7a1fe13b-04b6-4020-857b-184a48e791dd');
				}
			}
		}
		catch (Exception $e)
		{
			ob_clean();
			$errno= $e->getCode();
			if ($errno == 0) $errno= -1; // устанавливаем код ошибки -1, если он не задан
			//
			$this->smarty->assign('errno', $errno);
			$this->smarty->assign('errstr', $e->getMessage());
			if ($this->session->uid) {
				if (isset($_SERVER['ERROR_TPL'])) $this->smarty->display($_SERVER['ERROR_TPL']);
				else $this->smarty->display('common/error.tpl');
			}
			else {
			}
		}
	}

};

?>
