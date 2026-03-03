<?php

namespace bl_oms\work_calendar{
class work_calendar_form
{
	const WOS_CANCELLED = '4';
	//
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.WORK_CALENDAR.GET');
		//
		$block= $_POST['block'];
		//
		$date_start= $_POST['calendar_date'];
		if (!$date_start)
		{
			//
			$work_order_id= $_POST['work_order']['id'];
			if ($work_order_id)
			{
				$api->smarty->assign($api->exec('bl_oms.work_order.get', array('id' => $work_order_id)));
				$date_start= $api->smarty->getTemplateVars('work_order')['date_start'];
				$date_start= strtotime('today', $date_start);
			}
			$order_id= $_POST['work_order']['order_id'];
			if ($order_id) $api->smarty->assign($api->exec('bl_oms.order.get', array('id' => $order_id)));
		}
		if (!$date_start) $date_start= strtotime('today');
		$api->smarty->assign('calendar_date', $date_start);
		// получаем список всех з-н запланированных на данную дату (кроме отмененных)
		$date_start_from= strtotime('midnight', $date_start);
		$date_start_to= strtotime('tomorrow', $date_start_from) - 1;
		$api->smarty->assign('calendar_work_order',
			$api->exec('bl_oms.work_order.get', array('date_start_from' => $date_start_from, 'date_start_to' => $date_start_to,
				'not_work_order_status_id' => self::WOS_CANCELLED))['work_order']);
		//
		$api->smarty->assign($api->exec('bl_oms.worker.get', array('tree' => '1')));
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'work_calendar_worker')));
		$api->smarty->assign($api->exec('bl_oms.work_calendar_params.get', array('day_number' => date('Ymd', $date_start_from))));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		//===
		// рассчитываем высоту ячеек календаря, высоту и смещения з-н
		//===
		//$wcw= $api->smarty->getTemplateVars('admin_settings')['work_calendar_worker'];
		//
		//
		if ($block == 'work_calendar_page')
			return array('html' => $api->smarty->fetch('bl_oms/work_calendar/work_calendar_page.tpl'));
		else
			return array('html' => $api->smarty->fetch('bl_oms/work_calendar/work_calendar_form.tpl'));
	}

	//
	static function API_set($api)
	{
		return array('data' => $api->exec('bl_admin.settings.set',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'work_calendar_worker', 'data' => $_POST['work_calendar_worker'])));
	}
}}

?>
