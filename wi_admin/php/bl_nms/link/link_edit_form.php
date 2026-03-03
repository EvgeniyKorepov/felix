<?php

namespace bl_nms\link{
class link_edit_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.LINK.GET');
		//
		$api->smarty->assign($api->exec('bl_nms.link.get', $_POST['link']));
		$link= $api->smarty->getTemplateVars('link');
		$p0_device= $api->exec('bl_nms.device.get', array('id' => $link['p0_device_id']))['device'];
		$p1_device= $api->exec('bl_nms.device.get', array('id' => $link['p1_device_id']))['device'];
		//
		$api->smarty->assign('p0_device', $p0_device);
		$api->smarty->assign('p1_device', $p1_device);
		//
		$data= array(
			'p0_device_link' => $api->exec('bl_nms.link.get', array('device_id' => $link['p0_device_id']))['link'],
			'p1_device_link' => $api->exec('bl_nms.link.get', array('device_id' => $link['p1_device_id']))['link'],
			'p0_device_port_config' => $p0_device['port_config'],
			'p1_device_port_config' => $p1_device['port_config'],
			'errno' => '0'
			);
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_nms/link/link_edit_form.tpl'), 'data' => $data);
	}

	static function API_set($api)
	{
		$link_id= $_POST['link']['id'];
		//
		$link_id
			?$api->require_priv('BL_NMS.LINK.SET')
			:$api->require_priv('BL_NMS.LINK.NEW');
		//
		$data= $api->exec('bl_nms.link.set', $_POST['link']);
		if (!$link_id)
		{
			$api->exec('bl_nms.traffic_poller.update');
			//
			// добавляем графики "по умолчанию" (если определены)
			//
			$graph_type= $api->exec('bl_nms.settings.get', array('name' => array('graph_type')))['graph_type']; // получаем список шаблонов графиков
			$default_link_graph= $api->exec('bl_nms.settings.get', array('name' => array('default_link_graph')))['default_link_graph'];
			$default_graph_type= $default_link_graph['graph_type'];
			//
			$link_id= $data['link']['id'];
			//
			foreach ($default_graph_type as $graph_type_id)
			{
				$rrd= $graph_type[$graph_type_id]['rrd'];
				foreach ($rrd as &$r) $r['ds_id']= $link_id;
				//
				$graph= array(
					'id' => '0',
					'graph_type' => $graph_type_id,
					'graph_owner_type' => '1',
					'graph_owner_id' => $link_id,
					'rrd' => $rrd
				);
				$api->exec('bl_nms.graph.set', $graph);
			}
		}
		//
		return array('data' => $data);
	}

	static function API_del($api)
	{
		$api->require_priv('BL_NMS.LINK.DEL');
		//
		return array('data' => $api->exec('bl_nms.link.del', $_POST['link']));
	}


}}

?>
