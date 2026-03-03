<?php

namespace service_inet\report{
class active_sessions_form
{
	static function API_get($api)
	{
//		$api->require_priv('BL_BILLING.REPORT.PAY_IN_HISTORY');
		//
		$api->smarty->assign('win_id', $api->win_id());
		$api->smarty->assign($api->exec('service_inet.settings.get', array('name' => array('agent'))));
		//
		return array('html' => $api->smarty->fetch('service_inet/report/active_sessions_form.tpl'));
	}

	static function API_select($api)
	{
//		$api->require_priv('BL_BILLING.REPORT.PAY_IN_HISTORY');
		//
		$result= $api->exec('service_inet.session.get', $_POST['report']);
		$api->smarty->assign($api->exec('service_inet.settings.get', array('name' => array('service_inet_traffic_class', 'agent'))));
		//
		$hide_ip= true;
		$hide_framed_ip= true;
		$hide_user_name= true;
		foreach ($result['service_inet_session'] as &$s)
		{
			if ($s['ip']) $hide_ip= false;
			if ($s['framed_ip']) $hide_framed_ip= false;
			if ($s['user_name']) $hide_user_name= false;
		}
		unset ($s);
		//
		$result['hide_ip']= $hide_ip;
		$result['hide_framed_ip']= $hide_framed_ip;
		$result['hide_user_name']= $hide_user_name;
		//
		$api->smarty->assign($result);
		//
		return array('html' => $api->smarty->fetch('service_inet/report/active_sessions_result.tpl'));
	}

	static function API_close_session($api)
	{
		$agent_id= $_POST['agent_id'];
		$session_id= $_POST['session_id'];
		//
		if ($agent_id == '1') { // AGENT_RADIUS
			$data= $api->exec('agent_radius.service_inet.close_session', ['session_id' => $session_id]);
			return $data;
		}
		//
		return array('data' => ['errno' => '0']);
	}

}}

?>
