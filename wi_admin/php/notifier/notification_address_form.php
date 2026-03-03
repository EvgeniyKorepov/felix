<?php

namespace notifier{
class notification_address_form
{
	static function API_get($api)
	{
		return array('html' => $api->smarty->fetch('notifier/notification/notification_address_form.tpl'));
	}

	static function API_set($api)
	{
	}

}}

?>
