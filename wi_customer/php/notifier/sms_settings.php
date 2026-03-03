<?php

namespace notifier{
class sms_settings
{
	static $CUSTOMER_CONTACT_TYPE= 19;

	static function API_info($api)
	{
		// Получаем типы номеров, используемые дл рассылки SMS
		$customer_contact_type= $api->exec('bl_billing.settings.get', array('name' => 'customer_contact_type'))['customer_contact_type'];


		if ($_POST['method'] == 'apply')
		{
			$sms_phone_number= $_POST['sms_phone_number'];
			$customer_contact_id= $_POST['customer_contact_id'];
			$status= 0;

			// корректируем флаг "использовать контактный номер для отправки уведомлений"
			$customer_contact= $api->exec('bl_billing.customer_contact.get', array('customer_id' => $api->session->customer_id))['customer_contact'];
			foreach ($customer_contact as $cc)
			{
				if ($cc['notify'] && $customer_contact_type[$cc['customer_contact_type']]['notify_delivery'] == 'sms' && $cc['id'] != $customer_contact_id)
				{
					$api->exec('bl_billing.customer_contact.set', array('id' => $cc['id'], 'customer_id' => $api->session->customer_id, 'notify' => '0'));
				}
				if (!$customer_contact_id && $sms_phone_number == $cc['num'])
				{
					$customer_contact_id= $cc['id'];
					$status= 1;
				}
				if ($cc['id'] == $customer_contact_id)
				{
					if ($sms_phone_number != '')
					{
						if ($sms_phone_number == $cc['num'])
						{
							$api->exec('bl_billing.customer_contact.set', array('id' => $cc['id'], 'customer_id' => $api->session->customer_id, 'notify' => '1'));
						}
						else
						{
							if ($cc['customer_contact_type'] == self::$CUSTOMER_CONTACT_TYPE)
							{
								$api->exec('bl_billing.customer_contact.set', array(
									'customer_id' => $api->session->customer_id,
									'id' => $customer_contact_id,
									'num' => $sms_phone_number,
									'notify' => '1'
								));
								$status= 2;
							}
							else
							{
								$api->exec('bl_billing.customer_contact.set', array('id' => $cc['id'], 'customer_id' => $api->session->customer_id, 'notify' => '0'));
								$customer_contact_id= 0;
							}
						}
					}
					else
					{
						if ($cc['customer_contact_type'] == self::$CUSTOMER_CONTACT_TYPE)
							$api->exec('bl_billing.customer_contact.del', array('id' => $cc['id'], 'customer_id' => $api->session->customer_id));
						else
							$api->exec('bl_billing.customer_contact.set', array('id' => $cc['id'], 'customer_id' => $api->session->customer_id, 'notify' => '0'));
						//
						$status= 3;
					}
				}
			}
			//
			if ($sms_phone_number != '' && !$customer_contact_id)
			{
				//
				if (sizeof($customer_contact) >= 50) {throw new \Exception('Contact record limit reached');}
				//
				$api->exec('bl_billing.customer_contact.set', array(
					'customer_id' => $api->session->customer_id,
					'customer_contact_type' => self::$CUSTOMER_CONTACT_TYPE,
					'id' => $customer_contact_id,
					'num' => $sms_phone_number,
					'notify' => '1'
				));
				$status= 1;
			}
			//
			$api->smarty->assign('status', $status);
		}
		//
		$customer_contact= $api->exec('bl_billing.customer_contact.get', array('customer_id' => $api->session->customer_id))['customer_contact'];
		foreach ($customer_contact as $cc)
		{
			if ($cc['notify'] && $customer_contact_type[$cc['customer_contact_type']]['notify_delivery'] == 'sms')
			{
				$api->smarty->assign('customer_contact', $cc);
				break;
			}
		}
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'customer_contact_type', 'id' => self::$CUSTOMER_CONTACT_TYPE)));
		//
		return array('html' => $api->smarty->fetch('notifier/sms_settings.tpl'));
	}

}}

?>
