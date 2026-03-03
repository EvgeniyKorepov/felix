<?php

namespace bl_billing\contract{


class contract_document
{
	public static function debug_print($var) {
		return str_replace("\n", "<w:br/>", print_r($var, true));
	}

	public static function date_str($var) {// unix_timestamp -> строка в виде: DD января YYYY
		$d= date('d', $var);
		$m= date('n', $var);
		$y= date('Y', $var);
		$m_str= '';
		switch ($m) {
			case 1: $m_str= 'января'; break;
			case 2: $m_str= 'февраля'; break;
			case 3: $m_str= 'марта'; break;
			case 4: $m_str= 'апреля'; break;
			case 5: $m_str= 'мая'; break;
			case 6: $m_str= 'июня'; break;
			case 7: $m_str= 'июля'; break;
			case 8: $m_str= 'августа'; break;
			case 9: $m_str= 'сентября'; break;
			case 10: $m_str= 'октября'; break;
			case 11: $m_str= 'ноября'; break;
			case 12: $m_str= 'декабря'; break;
		};
		return $d.' '.$m_str.' '.$y;
	}

	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CONTRACT.GET');
		//
		$contract_id= $_POST['contract_id'];
		$contract_template_id= intval($_POST['contract_template_id']);

		// регистрируем модификаторы для Smarty
		$api->smarty->registerPlugin('modifier', 'debug_print', array('bl_billing\contract\contract_document', 'debug_print'));
		$api->smarty->registerPlugin('modifier', 'date_str', array('bl_billing\contract\contract_document', 'date_str'));

		// получаем список загруженных модулей
		//
		$module= $api->exec('module.get')['module'];
		$api->smarty->assign('module', $module);

		// {$contract} - получаем данные договора с абонентом
		//
		$contract= $api->exec('bl_billing.contract.get', array('id' => $contract_id))['contract'];
		$api->smarty->assign('contract', $contract);
		$customer_id= $contract['customer_id']; // ID абонента с которым заключен договор
//		$contract_debug= str_replace("\n", "<w:br/>", print_r($contract, true));
//		$api->smarty->assign('contract_debug', $contract_debug);

		// {$customer} - получаем данные пользователя с которым заключен договор
		//
		$customer= $api->exec('bl_billing.customer.get', array('id' => $customer_id))['customer'];
		$api->smarty->assign('customer', $customer);

		// {$accounts} - список всех учетных записей
		// {$account} - параметры первой учетной записи
		//
		$inet_params= [];
		$account= [];
		$personal_account= [];
		$accounts= $api->exec('bl_billing.account.get', array('customer_id' => $customer_id))['account'];
		$service_class= $api->exec('bl_billing.service_class.get', array('loaded' => '1', 'options' => '1'))['service_class'];
		foreach ($accounts as &$a) {// добавляем параметры подключения к услугам для всех учетных записей
			foreach ($service_class as $sc) {
				$module_name= $sc['module_name'];
				$account_params= $api->exec($sc['module_name'].'.account_params.get', array('account_id' => $a['id']))['account_params'];
				if (!empty($account_params)) {
					// добавляем информацию о подсети (из справочника подсетей), если нужно
					if ($module_name == 'service_inet' && $module['cat_subnet']) {
						foreach ($account_params as &$p) {
							if (array_key_exists('params', $p)) {
								if ($p['params']['ip']) $p['params']['ip_subnet']=
									$api->exec('cat_subnet.subnet.get', array('ip' => $p['params']['ip']))['subnet'];
								if ($p['params']['real_ip']) $p['params']['real_ip_subnet']=
									$api->exec('cat_subnet.subnet.get', array('ip' => $p['params']['real_ip']))['subnet'];
							}
						}
					}
					if ($module_name == 'service_inet' && empty($inet_params) && count($account_params) > 0) {
						$inet_params= $account_params[0]['params'];
					}
					//
					$a[$module_name]= $account_params;
				}
			}
			//
			$account_service= $api->exec('bl_billing.account_service.get', array('account_id' => $a['id']))['account_service'];
			$a['account_service']= $account_service;
			//
		}
		//
		foreach ($accounts as $b) {
			$account= $b;
			$personal_account= $account['personal_account'];
			break;
		}
		$api->smarty->assign('accounts', $accounts);
		$api->smarty->assign('account', $account);
		$api->smarty->assign('inet_params', $inet_params);
		$api->smarty->assign('personal_account', $personal_account);


		// {$connections} - список параметров подключения к оборудованию
		// {$connection} - параметры подключения к оборудованию (для первой учетной записи)
		//
		if ($account['connection'] && $module['cat_connection']) {
			$connection_id= $account['connection']['id'];
			$connection= $api->exec('cat_connection.connection.get', array('id' => $connection_id))['connection'];
			$connections= $api->exec('cat_connection.connection.get', array('customer_id' => $customer_id))['connection'];
			//
			$connection_type= $api->exec('cat_connection.settings.get', array('name' => array('connection_type')))['connection_type'];
			$connection_type_id= $connection['connection_type'];
			$connection['connection_type_id']= $connection_type_id;
			if ($connection_type_id) {
				$ct= $connection_type[$connection_type_id];
				if ($ct) $connection['connection_type_name']= $ct['name'];
			}
			//
			$api->smarty->assign('connections', $connections);
			$api->smarty->assign('connection', $connection);
		}

		// {$address} - адрес подключения абонента (для первой учетной записи)
		//
		if ($account['connection'] && $account['connection']['address'] && $module['cat_address']) {
			$address_id= $account['connection']['address']['id'];
			$address= $api->exec('cat_address.address.get', array('id' => $address_id))['address'];
			if ($address) {
				$building_id= $address['building_id'];
				$building= $api->exec('cat_address.building.get', array('id' => $building_id))['building'];
				if ($building) {
					$address['region']= $building['city']['region'];
					$address['zone']= $building['city']['zone'];
					$address['city']= $building['city']['name'];
					$address['street']= $building['street']['name'];
					$address['building']= $building['name'];
					$address['b_number']= $building['data']['number'];
					$address['b_korpus']= $building['data']['korpus'];
					$address['b_stroenie']= $building['data']['stroenie'];
					$address['b_vladenie']= $building['data']['vladenie'];
					$address['b_oboznachenie']= $building['data']['oboznachenie'];
				}
			}
			$api->smarty->assign('address', $address);
		}

		// {$documents} - список всех документов абонента
		// {$passport} - паспортные данные (данные первого паспорта)
		//
		$passport= [];
		$document_types= $api->exec('bl_billing.settings.get', array('name' => 'customer_document_type'))['customer_document_type'];
		$documents= $api->exec('bl_billing.customer_document.get', array('customer_id' => $customer_id, 'customer_document_data' => '1'))['customer_document'];
		foreach ($documents as $d) {
			$document_type_id= $d['customer_document_type'];
			if ($document_type_id == 1 || $document_type_id == 2 || $document_type_id == 4) {
				// 1- паспорт гражданина РФ, 2 - паспорт иностранного гражданина, 4- вид на жительство иностранного гражданина
				$passport= $d['data'];
				if (!array_key_exists('propiska', $passport)) {// данные паспорта хранятся в структурированном виде
					$passport['propiska_structured']= 1;
					// формируем адрес регистрации одной строкой
					$propiska= $passport['propiska_strana'];
					if ($passport['propiska_oblast']) $propiska.= ', '.$passport['propiska_oblast'];
					if ($passport['propiska_okrug']) $propiska.= ', '.$passport['propiska_okrug'];
					if ($passport['propiska_gorod']) $propiska.= ', '.$passport['propiska_gorod'];
					if ($passport['propiska_ulitsa']) $propiska.= ', '.$passport['propiska_ulitsa'];
					if ($passport['propiska_dom']) $propiska.= ', '.$passport['propiska_dom'];
					if ($passport['propiska_korpus']) $propiska.= ', корп. '.$passport['propiska_korpus'];
					if ($passport['propiska_kvartira']) $propiska.= ', кв. '.$passport['propiska_kvartira'];
					//
					$passport['propiska']= $propiska;
				}
				else {
					$passport['propiska_structured']= 0;
				}
				//
				$passport['document_type_id']= $document_type_id;
				if (!empty($document_types)) {
					$document_type= $document_types[$document_type_id];
					$passport['document_type_name']= $document_type['name'];
				}
				//
				break;
			}
		}
		$api->smarty->assign('documents', $documents);
		$api->smarty->assign('passport', $passport);

		// {$customer_portals} - список всех ЛК абонента
		// {$customer_portal} - параметры первого незаблокированного ЛК абонента
		//
		if ($module['bl_customer_portal']) {
			$customer_portal= [];
			$customer_portals= $api->exec('bl_customer_portal.account.get', array('customer_id' => $customer_id))['customer_portal_account'];
			foreach ($customer_portals as $cp) {
				if ($cp['active'] == 1) {
					$customer_portal= $cp;
					break;
				}
			}
			$api->smarty->assign('customer_portals', $customer_portals);
			$api->smarty->assign('customer_portal', $customer_portal);
		}


		// {$contacts} - список контактных номеров
		// {$contact} - объединенные контактные данные
		$contact= [
			'phone' => '',
			'mobile_phone' => '',
			'home_phone' => '',
			'work_phone' => '',
			'email' => ''
		];
		$contacts= $api->exec('bl_billing.customer_contact.get', array('customer_id' => $customer_id))['customer_contact'];
		foreach ($contacts as $c) {
			$cct= $c['customer_contact_type'];
			//
			if ($cct >= 10 && $cct < 20) {
				if ($contact['phone'] != '') $contact['phone'].= ', ';
				$contact['phone'].= $c['num'];
			}
			if ($cct == 11) {
				if ($contact['mobile_phone'] != '') $contact['mobile_phone'].= ', ';
				$contact['mobile_phone'].= $c['num'];
			}
			if ($cct == 12) {
				if ($contact['home_phone'] != '') $contact['home_phone'].= ', ';
				$contact['home_phone'].= $c['num'];
			}
			if ($cct == 13) {
				if ($contact['work_phone'] != '') $contact['work_phone'].= ', ';
				$contact['work_phone'].= $c['num'];
			}
			if ($cct == 21) {
				if ($contact['email'] != '') $contact['email'].= ', ';
				$contact['email'].= $c['num'];
			}
		}
		$api->smarty->assign('contacts', $contacts);
		$api->smarty->assign('contact', $contact);

		// {$inv_items} - абонентское оборудование
		//
		if ($module['bl_inventory']) {
			$sn_type= $api->exec('bl_inventory.settings.get', array('name' => 'sn_type'))['sn_type'];
			$location_type= '12'; // тип размещения ТМЦ - Абонент
			$inv_items= $api->exec('bl_inventory.inv_item.get', array('location_type' => $location_type, 'location_id' => $customer_id))['inv_item'];
			foreach ($inv_items as &$i) {
				$i['type_name']= $i['inv_item_type']['name'];
				$sn= '';
				if ($i['sn_list']) {
					$sn_list= explode("\n", $i['sn_list']);
					$first= 1;
					foreach ($sn_list as $e) {
						$sna= explode('|', $e);
						if (!$first) $sn.= ', ';
						if ($sna[0] && $sn_type[$sna[0]] && $sn_type[$sna[0]]['short_name']) $sn.= $sn_type[$sna[0]]['short_name'].': ';
						if ($sna[1]) $sn.= $sna[1];
						$first= 0;
					}
				}
				$i['sn']= $sn;
			}
			$api->smarty->assign('inv_items', $inv_items);
		}

		//
		//
		//
		$contract_template= $api->exec('bl_billing.settings.get', array('name' => 'contract_template', 'id' => $contract_template_id))['contract_template'];
		$template= $contract_template['file'];
		if ($template)
		{
			$template['filename']= '/var/lib/felix/bl_billing/contract_templates/'.$contract_template_id;
			$template['name']= $contract['num'];
			//
			$doc_template= new \common\doc_template($api->smarty);
			$doc_template->print_file($template, array());
		}
		return;
	}


}}

?>
