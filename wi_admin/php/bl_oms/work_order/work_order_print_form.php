<?php

namespace bl_oms\work_order{
class work_order_print_form
{
	static function build_wo_print_data($work_order, $api)
	{
		$result= array();
		$result['work_order']= $work_order;
		//
		if ($work_order['id'])
		{
			$result['work_order_task']= $api->exec('bl_oms.work_order_task.get', array('work_order_id' => $work_order['id']))['work_order_task'];
			$result['work_order_material']=$api->exec('bl_oms.work_order_material.get', array('work_order_id' => $work_order['id'], 'full_list' => '1'))['work_order_material'];
			//
			$building_id= $work_order['address']['building_id'];
			if ($building_id)
			{// получаем список точек монтажа оборудования по адресу выполнения работ
				$result['mountpoint']= $api->exec('cat_address.address.get', array('building_id' => $building_id, 'mountpoint' => '1', 'shortname' => '1'))['address'];
			}
		}
		$order_id= $work_order['order_id'];
		if ($order_id) $result['order']= $api->exec('bl_oms.order.get', array('id' => $order_id))['order'];
		$result['order_contact_type']= $api->exec('bl_oms.settings.get', array('name' => 'order_contact_type'))['order_contact_type'];
		//
		return $result;
	}
	//
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.WORK_ORDER.PRINT');
		//
		$get_params= $_POST['work_order'];
		if (!$get_params) $get_params= $_POST['work_order_select'];
		if ($get_params)
		{
			// печатаем все выбранные заказ-наряды
//			$get_params['limit_offset']= 0;
//			$get_params['limit_rows']= 0;
			//
			$result= $api->exec('bl_oms.work_order.get', $get_params);
			if (!$result['work_order'] || empty($result['work_order'])) return;
			//
			$work_order_template_id= '1'; //$_POST['work_order_template_id'];
			$work_order_template= $api->exec('bl_oms.settings.get', array('name' => 'work_order_template', 'id' => $work_order_template_id))['work_order_template'];
			$template= $work_order_template['file'];
			if (!$template) return;
			//
			$template['filename']= '/var/lib/felix/bl_oms/work_order_templates/'.$work_order_template_id;
			//
			$doc_template= new \common\doc_template($api->smarty);
			//
			if (array_key_exists(0, $result['work_order']))
			{
				$template['name']= 'result';
				$wo_print_data= array();
				foreach ($result['work_order'] as $wo )
				{
					array_push($wo_print_data, self::build_wo_print_data($wo, $api));
				}
				$doc_template->print_file($template, $wo_print_data, $api);
			}
			else
			{
				$template['name']= $result['work_order']['id'];
				$doc_template->print_file($template, self::build_wo_print_data($result['work_order'], $api));
			}
			//
		}
		return;
	}


}}

?>
