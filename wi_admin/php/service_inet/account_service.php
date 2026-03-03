<?php
//
//	информация о подключенной услуге "Интернет"
//
namespace service_inet{
class account_service
{
	static function API_get($api)
	{
		$account_id= $_POST['account_id'];
		$service_id= $_POST['service_id'];
		//
		$result= $api->exec('service_inet.account_service.info', array('account_id' => $account_id, 'service_id' => $service_id));
		//
		$api->smarty->assign($api->exec('service_inet.settings.get', array('name' => array(
			'service_inet_limit_type', 'service_inet_traffic_class', 'service_inet_overlimit_action', 'service_inet_traffic_join'))));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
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
	}
}}
?>
