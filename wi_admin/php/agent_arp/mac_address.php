<?php

namespace agent_arp{
class mac_address
{
	static function API_get($api)
	{
//		$api->require_priv('CAT_ADDRESS.ADDRESS.GET');
		//
		return array('data' => $api->exec('agent_arp.mac_address.get', array('ip' => $_POST['ip'])));
	}

}}

?>
