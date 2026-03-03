<?php

//
// Библиотека реализует базовый функционал API для GUI
//

require_once 'config.php';
require_once 'tools.php';

class c_api
{
	public $admin_id= 0;
	public $session_uid= '';
	public $smarty;
	public $tools;
	public $auth_error= 0;

	//
	//
	//
	function __construct()
	{
	}

	//
	//
	//
	function exec($cmd_name, $cmd_params= array(), $exec_params= array())
	{
		//
		$cmd_params['__initiator_type']= 1; // инициатор операции - администратор
		$cmd_params['__initiator_id']= $this->admin_id; // передаем id администратора
		//
		$rpc_server= &config::$rpc_server;
		if (strncmp($cmd_name, 'bl_admin.', 9) == 0) $rpc_server= &config::$system_rpc_server;
		else if (strncmp($cmd_name, '@', 1) == 0) {
			$rpc_server= &config::$system_rpc_server;
			$cmd_name= substr($cmd_name, 1);
		}
		//
		$options= array(
			'http' => array(
				'method' => 'POST',
				'header' => 'Content-Type: application/json; charset=utf-8'.PHP_EOL,
				'content' => empty($cmd_params)?'':json_encode($cmd_params, JSON_UNESCAPED_UNICODE)));
		//
		if ($exec_params['timeout']) {
			$options['http']['timeout']= $exec_params['timeout'];
		}
		//
		$context = stream_context_create($options);
		$url= 'http://'.$rpc_server['host'].':'.$rpc_server['port'].'/'.$cmd_name;
		$res= file_get_contents($url, false, $context);

		if ($rpc_server['protocol'] == 'json')
		{
			$r= json_decode($res, true);
			// проверяем на ошибки при декодировании JSON
			if ($r === null && json_last_error() !== JSON_ERROR_NONE) {
				//
				if (json_last_error() == JSON_ERROR_UTF8) { // Malformed UTF-8 characters, possibly incorrectly encoded
					$res= mb_convert_encoding($res, 'UTF-8', 'UTF-8'); // убираем некорректные UTF-8 символы
					$r= json_decode($res, true); // повторяем попытку
				}
				//
				if ($r === null && json_last_error() !== JSON_ERROR_NONE) {// если ошибка не исправлена, возвращаем ее
					$r= ['errno' => -1, 'errstr' => "JSON parsing 'json_decode()' Error: " . json_last_error_msg()];
				}
			}
			//
			if ($r['errno'] != 0)
			{
				//error_log("error_reporting()= " . error_reporting());
				//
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
		@$this->update_last_activity= $_POST['update_last_activity'];
		//
		if (!$this->auth())
		{
			ob_clean();
			print $this->make_response(array('data' => array('redirect' => '/')));
		}
		else
		{
			error_reporting(E_ALL & ~E_NOTICE & ~E_WARNING); // включаем обработку ошибок (скрываем E_NOTICE и E_WARNING)
			//
			$this->smarty= new Smarty();
			$this->smarty->setTemplateDir(config::$dir_templates);
			$this->smarty->setCompileDir(config::$dir_templates_c);
			$this->smarty->error_reporting = E_ALL & ~E_NOTICE & ~E_WARNING;
			//
			$this->smarty->assign($_POST);
			//
			$this->tools= new c_tools($this->smarty);
			$this->smarty->assign('tools', $this->tools);
			//
			try
			{
				if (array_key_exists('method', $_GET)) $method= $_GET['method'];
				else $method= $_POST['method'];
				if (preg_match('/^[a-zA-Z0-9_\.]+$/', $method) && !preg_match('/^\./', $method))
				{
					$m=  preg_replace('/\.*[^\.]*$/', '', $method);
					$filename= str_replace('.', '/', $m).'.php';
					$classname= str_replace('.', "\\", $m);
					$funcname= preg_replace('/(.*)\.([^\.]+)$/','API_$2', $method);
					//
					if (@$_POST['__trim_input'] == '1')
					{
						// обрезаем пробелы в полях ввода
						$this->trim_input();
					}
					//
					ob_clean();
					print $this->make_response($classname::$funcname($this));
				}
				else throw new Exception('Unknown API method: '.$_POST['method']);
			}
			catch (Exception $e)
			{
				ob_clean();
				$errno= $e->getCode();
				if ($errno == 0) $errno= -1; // устанавливаем код ошибки -1, если он не задан
				print $this->make_response(
					array('data' => array('errno' => $errno, 'errstr' => $e->getMessage())));
			}
		}
	}

	//
	//
	//
	function make_response($res)
	{
		// response format:
		// <!--# {json} #-->html
		//
		//
		$response= '';
		if (!empty($res['data']))
		{
			$response.= '<!--# '.json_encode($res['data'], JSON_UNESCAPED_UNICODE).' #-->';
		}
		if (!empty($res['html']))
		{
			$response.= $res['html'];
		}
		return $response;
	}

	//
	//
	//
	public function auth()
	{
		//
		@$action_id= $_POST['action_id'];
		@$ip= $_SERVER['REMOTE_ADDR'];
		if ($action_id == 'AUTH')
		{
			$this->auth_error= -1;
			//
			$login= $_POST['login'];
			$password= $_POST['password'];
			$code= $_POST['code'];
			//
			$result= @$this->exec('bl_admin.admin_session.new',
				array(
					'ip' => $ip,
					'login' => $login,
					'code' => $code,
					'password' => (($password != '')?sha1($password):'')));
			//
			if (!$result)
			{
				$this->auth_error= 255;
			}
			else if ($result['errno'] === '0')
			{
				$this->session_uid= $result['admin_session']['uid'];
				//
				if (version_compare(PHP_VERSION, '7.3.0') >= 0)
					setcookie('session_uid', $this->session_uid, array('path' => '/', 'samesite' => 'strict'));
//					setcookie('session_uid', $this->session_uid, array('path' => '/', 'samesite' => 'none', 'secure' => true));
				else
					setcookie('session_uid', $this->session_uid, 0, '/; samesite=strict');
//					setcookie('session_uid', $this->session_uid, 0, '/; samesite=none; secure');
				//
				$this->admin_id= $result['admin_session']['admin_id'];
				//
				return true;
			}
			else
			{
				$this->auth_error= $result['errno'];
			}
		}
		else
		{
			if (!isset($_COOKIE['session_uid'])) return false;
			//
			$this->session_uid= $_COOKIE['session_uid'];
			if (empty($this->session_uid)) return false;
			//
			$params= array('ip' => $ip,	'uid' => $this->session_uid);
			if (isset($this->update_last_activity)) $params['update_last_activity']= $this->update_last_activity;
			//
			$result= @$this->exec('bl_admin.admin_session.check', $params);
			//
			if (!$result)
			{
				$this->auth_error= 1;
			}
			else if ($result['errno'] === '0')
			{
				$this->admin_id= $result['admin_session']['admin_id'];
				//
				return true;
			}
			else
			{
				$this->auth_error= 3;
			}
		}
		//
		if ($this->auth_error == 0) $this->auth_error= -1;
		//
		return false;
	}

	// получаем информацию по запрошенным привилегиям
	public function get_priv($admin_priv)
	{
		return $this->exec('bl_admin.admin_session.get',
			array(
				'uid' => $this->session_uid,
				'result' => 'admin_priv',
				'admin_priv' => $admin_priv));
	}

	// возвращаем результат проверки привилегий
	public function check_priv($admin_priv, &$result)
	{
		$params= array('uid' => $this->session_uid, 'admin_priv' => $admin_priv);
		if (isset($this->update_last_activity)) $params['update_last_activity']= $this->update_last_activity;
		//
		$result= $this->exec('bl_admin.admin_session.check', $params);
		//
		return boolval($result['admin_priv']['check_result']);
	}

	// проверяем наличие требуемых привилегий (в случае отсутствия привилегий генерируется исключение)
	public function require_priv($admin_priv)
	{
		$params= array('uid' => $this->session_uid, 'admin_priv' => $admin_priv, 'require_priv' => 1);
		if (isset($this->update_last_activity)) $params['update_last_activity']= $this->update_last_activity;
		//
		return $this->exec('bl_admin.admin_session.check', $params);
	}

	// проверяем наличие хотя бы одного из требуемых привилегий (в случае отсутствия всех привилегий генерируется исключение)
	public function require_any_priv($admin_priv)
	{
		$params= array('uid' => $this->session_uid, 'admin_priv' => $admin_priv, 'require_priv' => 1, 'any_admin_priv' => 1);
		if (isset($this->update_last_activity)) $params['update_last_activity']= $this->update_last_activity;
		//
		return $this->exec('bl_admin.admin_session.check', $params);
	}

	// создаем уникальный идентификатор окна, или используем переданный
	public function win_id()
	{
		$win_id= $_POST['win_id'];
		if (empty($win_id)) $win_id= 'ID'.mt_rand();
		return $win_id;
	}

	// удаляем начальные и конечные пробелы во всех входных строках
	public function trim_input()
	{
		array_walk_recursive($_POST, function(&$item, $key) {$item= trim($item);} );
	}

	// закрываем сессию
	public function logout()
	{
		@$this->exec('bl_admin.admin_session.del', array('uid' => $this->session_uid));
	}



};

?>
