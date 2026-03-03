<?php

#require_once 'profile.php';

class c_session
{
	public $api; // API
	public $uid; // UID текущей сессии
	public $cp_account_id; // ID учетной записи ЛК
	public $customer_id; // ID пользователя
	public $customer; // данные пользователя
	public $customer_message; // сообщения для пользователя
	public $personal_account; // текущий лицевой счет
	public $account; // текущая учетная запись
	public $multiacc; // флаг устанавливается в 1, если пользователь имеет более одной учетной записи
	public $profile_id; // ID профиля личного кабинета
	public $method; // ассоциативный массив методов соответствующих пунктам меню
	public $menu; // меню
	public $action_id; // id текущего пункта меню (или действия)
	public $timestamp; // временная метка последнего обновления данных сессии
	//
	public $data; // данные возвращаемые мобильному приложению

	//
	//
	function __construct($api)
	{
		$this->api= $api;
		$this->data= ['errno' => '-1'];
	}

	// выполнить авторизацию + загрузить данные сессии (инициировать)
	//
	function init()
	{
		//
		$action_id= $_POST['action_id'];
		if (!isset($action_id) || $action_id == '')
		{// если не задан параметр 'action_id', пробуем получить его из куков
			$action_id= $_COOKIE['customer_portal_action_id'];
			//
			if (isset($action_id)) setcookie('customer_portal_action_id', '', time()-3600, '/'); // удаляем куку
		}
		$this->action_id= $action_id;
		//
		if (!$this->auth()) return false;
		//
		$api= $this->api;

		// получаем данные сессии из кэша
		$result= @$api->exec('bl_customer_portal.session.get', array('session_uid' => $this->uid, 'id' => 'session_data'));
		if ($result['errno'] === '0')
		{// данные найдены в кэше
			$this->customer= $result['session_data']['customer'];
			$this->customer_message= $result['session_data']['customer_message'];
			$this->account= $result['session_data']['account'];
			$this->multiacc= $result['session_data']['multiacc'];
			$this->personal_account= $result['session_data']['personal_account'];
			$this->menu= $result['session_data']['menu'];
			$this->method= $result['session_data']['method'];
			$this->profile_data= $result['session_data']['profile_data'];
			$this->timestamp= $result['session_data']['timestamp'];
		}
		//
		if ($result['errno'] === '1' || empty($action_id))
		{// данные не найдены, формируем. также обновляем данные при отображении главной станицы
		 // ПС: можно скорректировать политику обновления данных для высокой загрузки
			$this->reload($result['errno'] === '1');
		}
		//
		$api->smarty->assign('session', $this);
		//

		//
/*		if (!isset($action_id) || $action_id === '' || $action_id === 'AUTH')
		{
			$action_id= '.'; // показываем главное меню
		}
		*/
		$this->action_id= $action_id;
		//
		return true;
	}

	// перезагрузить данные сессии + обновить кэш
	//
	function reload($reload_profile= NULL)
	{
		$api= $this->api;
		//
		$customer_id= $this->customer_id;
		$profile_id= $this->profile_id;
		$account_id= $this->account['id'];
		//
		$this->customer= $api->exec('bl_billing.customer.get', array('id' => $customer_id))['customer'];
		$module= $api->exec('module.get')['module']; // получаем список загруженных модулей
		if ($module['notifier']) // проверяем что модуль загружен
			$this->customer_message= $api->exec('notifier.message.get',
				array('num' => $customer_id, 'delivery' => 'customer_portal_app'))['message'];
		//
		if ($account_id)
		{
			$this->account= $api->exec('bl_billing.account.get', array('id' => $account_id))['account'];
		}
		else
		{
			$accounts= $api->exec('bl_billing.account.get', array('customer_id' => $customer_id, 'exclude_disconnected' => 1));
			$this->account= $accounts['account'][0];
			$this->multiacc= (count($accounts['account']) > 1)?1:0;
		}
		//
		if ($this->account)
		{
			$personal_account_id= $this->account['personal_account_id'];
			if ($personal_account_id)
				$this->personal_account= $api->exec('bl_billing.personal_account.get', array('id' => $personal_account_id))['personal_account'];
			else
				unset($this->personal_account);
			/*{
				$this->personal_account= $api->exec('bl_billing.personal_account.get',
					array('customer_id' => $customer_id))['personal_account'][0];
			}*/
		}else unset($this->personal_account);
		//
		if ($reload_profile)
		{// обновляем данные профиля только если их нет в кэше
			$method= array();
			$menu= $api->exec('bl_customer_portal.profile_priv.get', array('profile_id' => $profile_id, 'tree' => '1',
				'priv_type' => 'app_menu', 'profile_priv' => 'profile_app_priv'))['profile_priv'];
			self::recursive_method($menu, $method);
//			self::recursive_sort_by_position($menu); // сортируем меню в соответствии с номерами позиций пунктов меню
//			$this->menu= $menu[0];
			$this->menu= $menu;
			$this->method= $method;
			//
			$this->profile_data= $api->exec('bl_customer_portal.settings.get', array(
				'name' => 'profile_app_data', 'id' => $api->session->profile_id))['profile_app_data'];
		}

		// устанавливаем временную метку
		$this->timestamp= time();
		//
		// сохраняем данные в кэше
		$session_data= array(
			'customer' => $this->customer,
			'customer_message' => $this->customer_message,
			'account' => $this->account,
			'multiacc' => $this->multiacc,
			'personal_account' => $this->personal_account,
			'menu' => $this->menu,
			'method' => $this->method,
			'profile_data' => $this->profile_data,
			'timestamp' => $this->timestamp
			);

		$api->exec('bl_customer_portal.session.set', array('session_uid' => $this->uid, 'id' => 'session_data', 'data' => $session_data));

	}

	// формируем список обработчиков элементов меню
	static function recursive_method($menu, &$method)
	{
		foreach ($menu as $k => $v)
		{
			if ($v['id'] != '' && $v['handler'] != '') $method[$v['id']]= $v['handler'];
			if ($v['group']) self::recursive_method($v['group'], $method);
		}
	}

	// ф-я сравнения эл-тов массива по position
	static function sort_by_position($l, $r)
	{
		if (!array_key_exists('position', $l)) return -1;
		if (!array_key_exists('position', $r)) return 1;

		// сравниваем как числа
		$L= (int)$l['position'];
		$R= (int)$r['position'];

    	return $L==$R?0:$L>$R;
	}

	// рекурсивная сортировка элементов меню по position
	static function recursive_sort_by_position(&$a)
	{
		foreach ($a as &$b)
			{ if (array_key_exists('group', $b) && count($b['group']) > 0) self::recursive_sort_by_position($b['group']); }
		usort($a, array('c_session','sort_by_position'));
	}

	// получить меню по идентификатору
	//
	function get_menu($menu_id= NULL)
	{
		if (!isset($menu_id)) {$menu_id= $this->action_id;}
		if ($menu_id == '.') return $this->menu;
		//
		$menu= $this->menu;
		$ids= explode('.', $menu_id);
		$id= '';
		$menu= $menu['.'];
		foreach ($ids as $_id)
		{
			if ($_id == '') continue;
			$id.= '.'.$_id;
			$ok= false;
			if (!empty($menu['group']))
			foreach ($menu['group'] as $m)
			{
				if ($m['id'] === $id)
				{
					$menu= $m;
					$ok= true;
					break;
				}
			}
			if (!$ok) return array();
		}
		return $menu;
	}

	// получить идентификатор меню "обрезанный" до заданного уровня
	//
	function trim_menu_id($level, $menu_id=NULL)
	{
		if (!isset($menu_id)) {$menu_id= $this->action_id;}
		$ids= explode('.', $menu_id);
		if (empty($ids[0])) unset($ids[0]);
		if ($level < 0) $level+= count($ids);
		$id= '';
		foreach ($ids as $_id)
		{
			if ($level-- <= 0) break;
			$id.= '.'.$_id;
		}
		return $id;
	}



	// выполнить авторизацию
	//
	function auth()
	{
		//
		@$action_id= $this->action_id;
		@$ip= $_SERVER['REMOTE_ADDR'];
		error_log ("action_id: " . $action_id, 0);

		if ($action_id === 'AUTH')
		{
			$login= $_POST['login'];
			$password= $_POST['password'];
			//
			$result= @$this->api->exec('bl_customer_portal.session.new',
				array(
					'ip' => $ip,
					'login' => $login,
					'password' => $password));
//			return false;
			//
			if ($result['errno'] === '0')
			{
				$this->uid= $result['customer_portal_session']['uid'];
				//
				$this->customer_id= $result['customer_portal_session']['customer_id'];
				$this->profile_id= $result['customer_portal_session']['profile_id'];
				$this->cp_account_id= $result['customer_portal_session']['cp_account_id'];
				//
				return true;
			}
			else if ($result['errno'] === '-1')
			{
				throw new Exception($result['errstr'], '-101');
			}
			else if ($result['errno'] === '-2')
			{
				throw new Exception($result['errstr'], '-102');
			}
		}
		else
		{
			// Получаем "session_uid"
			//
			@$this->uid= $_POST['customer_portal_session_uid'];
			error_log ("UID: " . $this->uid, 0);
			if (!isset($this->uid)) {
				//
				if (!isset($_COOKIE['customer_portal_session_uid'])) return false;
				//
				$this->uid= $_COOKIE['customer_portal_session_uid'];
			}
			if (empty($this->uid)) return false;
			//
			$result= @$this->api->exec('bl_customer_portal.session.check',
				array(
				// закомментирована проверка на IP => не рвем сессию при смене IP клиента (для DHCP)
//					'ip' => $ip,
					'uid' => $this->uid));
			//
			if ($result['errno'] === '0')
			{
				$this->customer_id= $result['customer_portal_session']['customer_id'];
				$this->profile_id= $result['customer_portal_session']['profile_id'];
				$this->cp_account_id= $result['customer_portal_session']['cp_account_id'];
				//
				return true;
			}
		}
		//
		return false;
	}

	function get_breadcrumb($menu_id=NULL, $last_name=NULL, $index= -1, $insert= false)
	{
		return array();
	}

	// закрыть сессию
	//
	function close()
	{
		$this->api->exec('bl_customer_portal.session.del', array('uid' => $this->uid));
	}
}


?>
