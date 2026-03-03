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
//	const ERR_

	//
	function __construct($api)
	{
		$this->api= $api;
	}

	// выполнить авторизацию + загрузить данные сессии (инициировать)
	//
	function init()
	{
		$action_id= $_POST['action_id'];
		//
		if (!isset($action_id))
		{// если не задан параметр 'action_id', пробуем получить его из куков
			$action_id= $_COOKIE['customer_portal_action_id'];
			//
			if (isset($action_id)) setcookie('customer_portal_action_id', '', time()-3600, '/'); // удаляем куку
		}
		$this->action_id= $action_id;
		if ($action_id == 'RESTORE_PASSWORD') return false;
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
			$this->timestamp= $result['session_data']['timestamp'];
		}
		//
		if ($result['errno'] === '1' || empty($action_id))
		{// данные не найдены, формируем. также обновляем данные при отображении главной станицы
		 // ПС: можно скорректировать политику обновления данных для высокой загрузки
			$this->reload($result['errno'] === '1', $action_id);
		}
		//
		$api->smarty->assign('session', $this);
		//
		if (!isset($action_id) || $action_id === '' || $action_id === 'AUTH')
		{
			if ($action_id === 'AUTH' && $this->multiacc) $action_id= '.account.account_select'; // если пользователь имеет несколько учетных записей,
																				// выодим страницу выбора учетной записи (только после авторизации)
			else $action_id= '.'; // показываем главное меню
		}
		$this->action_id= $action_id;
		//
		return true;
	}

	// перезагрузить данные сессии + обновить кэш
	//
	function reload($reload_profile= NULL, &$action_id= NULL)
	{
		$api= $this->api;
		$profile_type= 'profile_web_data';
		if ($api->mobile_app) $profile_type= 'profile_app_data';
		//
		$customer_id= $this->customer_id;
		$profile_id= $this->profile_id;
		$account_id= $this->account_id;
		if (!$account_id) $account_id= $this->account['id'];
		//
		$this->customer= $api->exec('bl_billing.customer.get', array('id' => $customer_id))['customer'];
		$module= $api->exec('module.get')['module']; // получаем список загруженных модулей
		if ($module['notifier']) // проверяем что модуль загружен
			$this->customer_message= $api->exec('notifier.message.get',
				array('num' => $customer_id, 'delivery' => 'customer_portal'))['message'];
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
		}else unset($this->personal_account);
		//
		//
		$redirect= false;
		if (!$redirect && $this->account && $action_id)
		{
			// проверяем что включено: Автоматически отображать страницу при входе в ЛК (при необходимости обновления документов)
			$menu_id= '.support.settings.contract.customer_document_update';
			$menu_settings= $api->exec('bl_customer_portal.settings.get',
				array(
					'name' => $profile_type,
					'id' => $profile_id,
					'param' => $menu_id)
				)[$profile_type][$menu_id];
			if ($menu_settings['show_update_document_page'] == '1') {
				// проверяем наличие документов в актуальном состоянии (только удостоверяющие документы : type <= 100)
				$customer_document= $api->exec('bl_billing.customer_document.get',
					array('customer_id' => $customer_id, 'customer_document_status' => '0',
						'customer_document_type_from' => '0', 'customer_document_type_to' => '100'))['customer_document'];
				// если нет актуальных документов
				if (!$customer_document) {
					// необходимо обновление документов, перенаправляем на страницу обновления данных
					$action_id= '.support.settings.contract';
					$redirect= true;
				}
			}
		}
		//
		if (!$redirect && $this->account && $action_id)
		{
			// проверяем что включено: Автоматически отображать страницу "Настройка подключения" при входе в ЛК с гостевого IP адреса
			$menu_id= '.support.settings.service_inet_auth';
			$menu_settings= $api->exec('bl_customer_portal.settings.get',
				array(
					'name' => $profile_type,
					'id' => $profile_id,
					'param' => $menu_id)
				)[$profile_type][$menu_id];
			if ($menu_settings['show_settings_on_guest'] == '1') {
				// проверяем что IP с которого подключился абонент является гостевым
				@$ip= $_SERVER['REMOTE_ADDR'];
				if ($ip) {
					//
					$service_inet_session= [];
					$dhcp_lease= [];
					//
					$service_inet_session= $api->exec('service_inet.session.get', array('session_type' => '3', 'framed_ip' => $ip))['service_inet_session'];
					if (!$service_inet_session) {
						$dhcp_lease= $api->exec('cat_subnet.dhcp_lease.get', array('guest' => '1', 'ip' => $ip))['dhcp_lease'];
					}
					// если IP - гостевой, перенаправляем на страницу настройки подключения
					if ($service_inet_session || $dhcp_lease) $action_id= '.support.settings.service_inet_auth';
					$redirect= true;
					//
					$api->exec('bl_customer_portal.session.set',
						array('session_uid' => $api->session->uid, 'id' => 'auth_settings_status', 'data' => '0'));
				}
			}
		}
		//
		if ($reload_profile)
		{// обновляем данные профиля только если их нет в кэше
			$method= array();
			$menu= $api->exec('bl_customer_portal.profile_priv.get', array('profile_id' => $profile_id, 'tree' => '1',
				'priv_type' => 'web_menu', 'profile_priv' => 'profile_web_priv'))['profile_priv'];
			self::recursive_method($menu, $method);
			self::recursive_sort_by_position($menu); // сортируем меню в соответствии с номерами позиций пунктов меню
			$this->menu= $menu[0];
			$this->method= $method;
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

	// получить данные для панели навигации
	//
	function get_breadcrumb($menu_id=NULL, $last_name=NULL, $index= -1, $insert= false)
	{
		if (!isset($menu_id)) {$menu_id= $this->action_id;}
		if ($menu_id === '.') {return array();}
		else
		{
			$breadcrumb= array();
			//
			$ids= explode('.', $menu_id);
			if (empty($ids[0])) unset($ids[0]);
			$menu= $this->menu;
			$breadcrumb[]= array('name' => $menu['name'], 'id' => '.');
			$id= '';
			foreach ($ids as $_id)
			{
				$id.= '.'.$_id;
				$ok= false;
				foreach ($menu['group'] as $m)
				{
					if ($m['id'] === $id)
					{
						if ($m['handler']) // добавляем в список только если есть обработчик
							$breadcrumb[]= array('name' => $m['name'], 'id' => $m['id']);
						$menu= $m;
						$ok= true;
						break;
					}
				}
				if (!$ok) return array();
			}

			//
			if (isset($last_name))
			{
				if ($index >= 0)
				{
					if ($insert)
					{// вставляем элемент в занную позицию
						array_splice($breadcrumb, $index, 0, array(array('name' => $last_name)));
					}
					else
					{// меняем имя заданного элемента
						$breadcrumb[$index]['name']= $last_name;
					}
					end($breadcrumb);
					$breadcrumb[key($breadcrumb)]['id']= NULL;
				}
				else
					$breadcrumb[]= array('name' => $last_name); // добавляем имя активного элемента
			}
			else
			{
				end($breadcrumb);
				$breadcrumb[key($breadcrumb)]['id']= NULL;
			}

			return $breadcrumb;
		}
	}

	// выполнить авторизацию
	//
	function auth()
	{
		//
		@$action_id= $this->action_id;
		@$ip= $_SERVER['REMOTE_ADDR'];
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
			//
			if ($result['errno'] === '0')
			{
				$this->uid= $result['customer_portal_session']['uid'];
				//

				if (version_compare(PHP_VERSION, '7.3.0') >= 0)
					setcookie('customer_portal_session_uid', $this->uid, array('path' => '/', 'samesite' => 'strict'));
				else
					setcookie('customer_portal_session_uid', $this->uid, 0, '/; samesite=strict');
				//
				$this->customer_id= $result['customer_portal_session']['customer_id'];
				$this->account_id= $result['customer_portal_session']['account_id'];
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
			//
			if (!isset($_COOKIE['customer_portal_session_uid'])) return false;
			//
			$this->uid= $_COOKIE['customer_portal_session_uid'];
			if (empty($this->uid)) return false;
			$result= @$this->api->exec('bl_customer_portal.session.check',
				array(
				// закомментирована проверка на IP => не рвем сессию при смене IP клиента (для DHCP)
//					'ip' => $ip,
					'uid' => $this->uid));
			//
			if ($result['errno'] === '0')
			{
				$this->customer_id= $result['customer_portal_session']['customer_id'];
				$this->account_id= $result['customer_portal_session']['account_id'];
				$this->profile_id= $result['customer_portal_session']['profile_id'];
				$this->cp_account_id= $result['customer_portal_session']['cp_account_id'];
				//
				return true;
			}
		}
		//
		return false;
	}

	// закрыть сессию
	//
	function close()
	{
		$this->api->exec('bl_customer_portal.session.del', array('uid' => $this->uid));
	}
}


?>
