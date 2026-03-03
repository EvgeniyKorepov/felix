<?php

namespace bl_admin{
class admin_menu{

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
		usort($a, array('\bl_admin\admin_menu','sort_by_position'));
	}

	// корректировка разделителей пунктов меню
	static function divider_correction(&$a)
	{
		foreach ($a as &$b)
			{ if (array_key_exists('group', $b) && count($b['group']) > 0) self::divider_correction($b['group']); }
		unset($b);
		$divider_key= -1;
		foreach ($a as $k => $v) // убираем повторяющиеся разделители
		{
			if ($v['name'] == '-') {
				if ($divider_key >= 0) {unset($a[$divider_key]);} // убираем разделитель
				$divider_key= $k;
			}
			else $divider_key= -1;
		}
		for (;;) // убираем разделители в начале меню
		{
			if ($a)	{
				$b= reset($a);
				if ($b && $b['name'] == '-') {array_shift($a); continue;} // убираем разделитель
			}
			break;
		}
		for (;;) // убираем разделители в конце меню
		{
			if ($a)	{
				$b= end($a);
				if ($b && $b['name'] == '-') {array_pop($a); continue;} // убираем разделитель
			}
			break;
		}
	}

	//
	static function API_get($api)
	{
		// получаем меню для текущего администратора
		$admin_menu= $api->exec('bl_admin.admin_priv.get', array('admin_id' => $api->admin_id, 'tree' => '1', 'priv_type_id' => '1', 'check_config' => '1', 'empty_groups' => '0'))['admin_priv'];
		self::recursive_sort_by_position($admin_menu); // сортируем меню в соответствии с номерами позиций пунктов меню
		self::divider_correction($admin_menu); // убираем разделители в начале меню, в конце меню и двойные разделители
		$api->smarty->assign('admin_menu', $admin_menu);
		// добавляем данные текущего администратора
		$api->smarty->assign($api->exec('bl_admin.admin.get', array('id' => $api->admin_id)));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'hello')));
		//
		return array('html' => $api->smarty->fetch('bl_admin/admin_menu.tpl'));
	}

	//
	static function API_logout($api)
	{
		$api->logout();
		return array('data' => array('redirect' => '/', 'errno' => '0'));
	}
}}

?>
