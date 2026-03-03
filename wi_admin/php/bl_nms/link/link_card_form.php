<?php

namespace bl_nms\link{
class link_card_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.LINK.GET');
		//
		$link= $api->exec('bl_nms.link.get', $_POST['link'])['link'];
		$api->smarty->assign('link', $link);
		//
		$p0_device= $api->exec('bl_nms.device.get', array('id' => $link['p0_device_id']))['device'];
		$p1_device= $api->exec('bl_nms.device.get', array('id' => $link['p1_device_id']))['device'];
		//
		$api->smarty->assign('p0_device', $p0_device);
		$api->smarty->assign('p1_device', $p1_device);
		//
		// получаем список шаблонов графиков
		$graph_type= $api->exec('bl_nms.settings.get', array('name' => array('graph_type')))['graph_type'];
		// получаем список графиков для данного соединения
		$graph= $api->exec('bl_nms.graph.get', array('graph_owner_type' => '1', 'graph_owner_id' => $_POST['link']['id']))['graph'];
		$period= 600;
		foreach ($graph as &$g)
		{// получаем данные графиков из циклической БД
			$g['rrd']= $api->exec('bl_nms.rrd.get', array('graph_id' => $g['id'], 'period' => $period))['rrd'];
			$g['period']= $period;
		}
		//
		$data= array(
			'link' => $link,
			'graph' => $graph,
			'graph_type' => $graph_type,
			'errno' => '0'
		);

		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_nms/link/link_card_form.tpl'), 'data' => $data);
	}

	static function API_get_rrd($api)
	{
		$api->require_priv('BL_NMS.LINK.GET');
		//
		return array('data' => $api->exec('bl_nms.rrd.get', $_POST['rrd']));
	}

	static function API_set_graph($api)
	{
		$api->require_priv('BL_NMS.LINK.SET');
		//
		return array('data' => $api->exec('bl_nms.graph.set', $_POST['graph']));
	}

}}

?>
