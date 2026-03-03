<?php

namespace bl_fiber\node{
class node_edit_form
{
	const NODE_JOIN=     	1; // кабельная муфта / узел
	const NODE_MARGIN=  	2; // запас кабеля (кольцо)
	const NODE_SUPPORT=     3; // опоры
	const NODE_END= 		4; // конечная точка линии связи (абонент,МКД,итд)

	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$component= $_POST['component'];
		if ($component == 'node_file_table') {
			$api->smarty->assign($api->exec('bl_fiber.node_file.get', array('node_id' => $_POST['node_id'])));
			return array('html' => $api->smarty->fetch('bl_fiber/node/node_file_table.tpl'));
		}
		//
		// получаем список загруженных модулей
		$module= $api->exec('module.get')['module'];
		//
		$node= $api->exec('bl_fiber.node.get', $_POST['node'])['node'];
		$api->smarty->assign('node', $node);
		//
		$node_type= $api->exec('bl_fiber.node_type.get')['node_type'];
		$api->smarty->assign('node_type', $node_type);
		//
		$api->smarty->assign($api->exec('bl_fiber.node_file.get', array('node_id' => $_POST['node']['id'])));
		//
		$map= $api->exec('bl_fiber.map.get', array('id' => $node['map_id']))['map'];
		$api->smarty->assign('map_', $map);
		//
		$api->smarty->assign($api->exec('bl_fiber.map_group.get', array('tree' => '1')));
		//
		//
		$mode= $_POST['mode'];
		//
		$tpl_filename= '';
		$node_class= (int)($node['node_type_id'] / 100);
		switch ($node_class){
			case self::NODE_JOIN:
				if ($mode == 'simple') {
					$api->smarty->assign('upload_max_filesize', ini_get('upload_max_filesize'));
					return array('html' => $api->smarty->fetch('bl_fiber/node/node_box_edit_form.tpl'));
				}
				if (!$component) {
					// получаем список типов элементов (в виде дерева)
					$api->smarty->assign($api->exec('bl_fiber.element_type.get', array('tree' => '1')));
					//
					$node_id= $_POST['node']['id'];
					// получаем список ВОЛС связанных с муфтой
					$bind= $api->exec('bl_fiber.bind.get', array('node_id' => $node_id, 'get_data' => '1'))['bind'];
					// получаем динамические данные
					$dynamic_data= $api->exec('bl_fiber.dynamic_data.get', array('node_id' => $node_id))['bind'];
					// получаем параметры данных ВОЛС
					$line= array();
					foreach ($bind as $b) {
						// добавляем динамические данные
						$b['dynamic_data']= $dynamic_data[$b['id']];
						//
						$line_id= $b['line_id'];
						$line_data= $api->exec('bl_fiber.line.get', array('id' => $line_id))['line'];
						// получаем данные об узлах связанных с данной ВОЛС
						$bind2= $api->exec('bl_fiber.bind.get', array('line_id' => $line_id, 'get_node' => '1'))['bind'];
						// находим муфту/абонента на другом конце ВОЛС
						$node_type_id= 0;
						foreach ($bind2 as $b2)
						{
							$nc= (int)($b2['node_type_id'] / 100);
							//
							if ($b2['node_id'] != $node_id && (
									$nc == self::NODE_JOIN ||
									$nc == self::NODE_END ||
									$nc == self::NODE_MARGIN
								))
							{
								if ($nc == self::NODE_MARGIN)
								{
									if ($node_type_id != 0) continue;
								}
								$b['end_node']= array(
									'node_id' => $b2['node_id'],
									'node_type_id' => $b2['node_type_id'],
									'node_name' => $b2['node_name'],
									'node_num' => $b2['node_num'],
									'node_comment' => $b2['node_comment'],
									'map_id' => $b2['map_id']
								);
								$node_type_id= $b2['node_type_id'];
							}
						}
						//
						$line_data['bind']= $b; // добавляем информацию о связке
						array_push($line, $line_data);
					}
					// получаем список элементов связанных с муфтой
					$element= $api->exec('bl_fiber.element.get', array('node_id' => $node_id, 'get_data' => '1'))['element'];
					// получаем список типов элементов
					$element_type= array();
					$element_type_= $api->exec('bl_fiber.element_type.get', array('get_data' => '1'))['element_type'];
					foreach ($element_type_ as $et)
					{
						$element_type[$et['id']]= $et;
					}
					//
					$node_type_= array();
					foreach ($node_type as $nt)
					{
						$node_type_[$nt['id']]= $nt;
					}
					//
					$data= array(
						'node' => $node,
						'line' => $line,
						'element' => $element,
						'element_type' => $element_type,
						'node_type' => $node_type_,
						'settings' => $api->exec('bl_fiber.settings.get', array('name' => array('fiber_color'))),
						'errno' => '0'
					);
					return array('html' => $api->smarty->fetch('bl_fiber/node/node_box_form.tpl'), 'data' => $data);
				}
				else if ($component == 'info_table') {
					return array('html' => $api->smarty->fetch('bl_fiber/node/node_box_info_table.tpl'));
				}
			break;
			case self::NODE_MARGIN:
				$tpl_filename= 'node_margin_form.tpl';
			break;
			case self::NODE_SUPPORT:
				$tpl_filename= 'node_support_form.tpl';
			break;
			case self::NODE_END:
				$tpl_filename= 'node_finish_form.tpl';
				if ($module['cat_connection']) { // получаем данные по подключению
					if ($node['connection_id']) {
						$connection= $api->exec('cat_connection.connection.get', array('id' => $node['connection_id']))['connection'];
						$api->smarty->assign('connection', $connection);
						$api->smarty->assign($api->exec('cat_connection.settings.get', array('name' => array('connection_type', 'connection_status'))));
						if ($module['bl_billing'] && $connection['customer_id']) {
							$api->smarty->assign($api->exec('bl_billing.customer.get', array('id' => $connection['customer_id'])));
						}
					}
					if ($component == 'connection') {// возвращаем только данные по подключению
						return array('html' => $api->smarty->fetch('bl_fiber/node/connection_table.tpl'));
					}
				}
				//
			break;
		}
		//
		if ($tpl_filename != '')
			return array('html' => $api->smarty->fetch('bl_fiber/node/'.$tpl_filename));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_FIBER.MAP.SET');
		//
		return array('data' => $api->exec('bl_fiber.node.set', $_POST['node']));
	}


}}

?>
