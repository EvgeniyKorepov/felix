<div id="{$win_id}" class="window modal-window" ctl="device_card_form">
	
	<div class="modal-dialog modal-md4" style="min-width: 1100px">
		<div class="modal-content">
		<form name="fm_device">
			<input name="device[id]" type="hidden" value="{$device.id}" />
		</form>
			<input name="device[sys_object_id]" type="hidden" value="{$device.sys_object_id}" />			
			
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title" style="display:inline">Карточка оборудования{if $device.name != ''} &laquo;<span name="device_name">{$device.name}</span>&raquo;{/if}</h4>
				<a name="btn_edit" style="margin-left:60px"><i class="fa fa-pencil-square-o" style="margin-right:8px;"></i>Редактировать</a>
			</div>

			<div class="modal-body">
				
				<ul name="device_tablist" class="nav nav-tabs">
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_common]">Общая информация</a></li>
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_interfaces]">Интерфейсы</a></li>
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_vlans]">Конфигурация VLAN</a></li>
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_fdb]">Таблица FDB</a></li>
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_arp]">Таблица ARP</a></li>
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_ip]">IP-адреса</a></li>
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_route]">Маршруты</a></li>
					<li style="float:right;margin-right:15px;{if $port_config.display == "0"}display:none;{/if}"><a data-toggle="tab" data-target="#{$win_id} [name=tab_port_config]" port_config="1">Конфигурация портов</a>
				</ul>
				
				<div class="tab-content tab-content-frame" style="overflow:visible">

					<!-- TAB_COMMON -->
					<div class="tab-pane" name="tab_common">
						<div class="form-horizontal form-inner-lr">
							<div class="row">
								<div class="col-xs-12">
									<table class="table table-frame table-striped table-hover" style="margin-bottom: 0">
										<tbody>
											{if $oid_match.sys_descr}
											<tr>
												<td>Модель оборудования:</td>
												<td snmp="common.sys_descr">{$device.sys_descr|nl2br}</td>
											</tr>
											{/if}
											{if $device.name != ''}
											<tr>
												<td>Название на схеме сети:</td><td>{$device.name}</td>
											</tr>
											{/if}
											<tr>
												<td width="300px">IP-адрес:</td><td>{$device.ip}</td>
											</tr>
											<tr name="device_state">
												<td>Статус:</td><td>
													<div>
														<div class="pull-left"><i class="fa fa-circle fa-device-state" state="{$device.state}"></i><span state_name>{$sensor_state[$device.state]}</span></div>
														<div class="pull-right">
															<a name="sensor_visibility_ctl" sensor_visibility="0">Сенсоры<i class="fa fa-chevron-down" style="margin-left: 8px"></i></a>
														</div>
													</div>
												</td>
											</tr>
						
											<tr name="sensor_list" style="display: none;">
												<td colspan="2" style="padding:0">
													{include file="bl_nms/device/device_sensor_table.tpl"}
												</td>
											</tr>
						
											<tr style="display: none">
												<td colspan="2"></td>
											</tr>
						
											{if $oid_match.sys_uptime}
											<tr>
												<td>Время работы:</td><td snmp="common.sys_uptime"></td>
											</tr>
											{/if}

											{if $oid_match.hardware_rev}
											<tr>
												<td>Аппаратная версия:</td><td snmp="common.hardware_rev"></td>
											</tr>
											{/if}
											{if $oid_match.firmware_rev}
											<tr>
												<td>Версия прошивки:</td><td snmp="common.firmware_rev"></td>
											</tr>
											{/if}
											<tr>
												<td>Адрес установки:</td><td>{$device.address.name}</td>
											</tr>
											{if $oid_match.cpu_usage_5sec || $oid_match.cpu_usage_1min || $oid_match.cpu_usage_5min || $oid_match.cpu_usage}
											<tr>
												<td>Загрузка CPU:</td>
												<td>
													{if $oid_match.cpu_usage_5sec}
													<span snmp="common.cpu_usage_5sec" style="margin-right: 8px"></span>
													{/if}
													{if $oid_match.cpu_usage_1min}
													<span snmp="common.cpu_usage_1min" style="margin-right: 8px"></span>
													{/if}
													{if $oid_match.cpu_usage_5min}
													<span snmp="common.cpu_usage_5min" style="margin-right: 8px"></span>
													{/if}
													{if $oid_match.cpu_usage}
													<span snmp="common.cpu_usage"></span>
													{/if}
												</td>
											</tr>
											{/if}
											{if $oid_match.temperature}
											<tr>
												<td>Температура:</td><td><span snmp="common.temperature"></span></td>
											</tr>
											{/if}
											<tr>
												<td>Серийный номер:</td>
												<td >
													<div>
														<div class="pull-left" snmp="common.serial_number">{$device.serial_number|escape}</div>
														<div class="pull-right">
															{if $device.serial_number && $module.bl_inventory}
															<a name="inv_item_card" serial_number="{$device.serial_number|escape}">Карточка ТМЦ<i class="fa fa-truck" style="margin-left: 8px"></i></a>
															{/if}
														</div>
													</div>
												
												</td>
											</tr>
											<tr>
												<td>Object ID:</td><td snmp="common.sys_object_id">{$device.sys_object_id}</td>
											</tr>
											<tr>
												<td>Комментарий:</td><td>
												<span name="device_comment">{$device.comment|escape|nl2br}</span><a name="edit_comment"><span>{if $device.comment == ''}Добавить{/if}</span><i class="fa fa-pencil" style="margin-left: 8px"></i></a>
												</td>
											</tr>

										</tbody>
									</table>
								</div>
							</div>
						</div>
					</div>

					<!-- TAB_INTERFACES -->
					<div class="tab-pane" name="tab_interfaces" style="max-height: 60vh;overflow-y: auto;">
						<div class="form-horizontal form-inner-lr">
							<div class="row">
								<div class="col-xs-12">
									<table class="table table-frame table-striped table-hover" style="margin-bottom: 0;">
										<thead>
											<tr>
												<td width="1%">Название</td>
												<td style="text-align: left">Соединение</td>
												<td width="130px">Статус</td>
												<td width="130px">MTU</td>
												<td width="130px">Трафик Tx</td>
												<td width="130px">Трафик Rx</td>
											</tr>
										</thead>
										<tbody>
										</tbody>
									</table>
								</div>
							</div>
						</div>
					</div>

					<!-- TAB_VLANS -->
					<div class="tab-pane" name="tab_vlans" style="max-height: 60vh;overflow-y: auto;">
						<div class="form-horizontal form-inner-lr">
							<div class="row">
								<div class="col-xs-12">
									<table class="table table-frame table-striped table-hover" style="margin-bottom: 0">
										<thead>
											<tr>
												<td style="width:200px">VLAN</td>
												<td>Порты</td>
											</tr>
										</thead>
										<tbody name="vlan_list">
										</tbody>
									</table>
								</div>
							</div>
						</div>
					</div>

						
					<!-- TAB_FDB -->
					<div class="tab-pane" name="tab_fdb" style="max-height: 60vh;min-height: 60vh;overflow-y: scroll;">
						
						<div class="form-horizontal form-inner-lr">
							<div class="row">
								<div class="col-xs-12">
									<table class="table table-frame table-striped table-hover" >
										<thead>
											<tr>
												<td>
													<div style="float: left;padding: 5px 10px 5px 5px;">MAC</div>
													<div class="input-group" style="width: 300px; font-style: normal;">
														<input name="fdb_mac_filter" type="text" class="form-control" placeholder="Поиск по MAC" style="padding-left:32px;z-index:0">
														<span class="input-group-addon" name="clear_fdb_mac_filter" style="cursor:pointer;border-left:0">
															<i class="fa fa-eraser" style="margin-right:0;"></i>
														</span>						  
														<i class="form-control-feedback fa fa-search" style="left:0;top:8px;"></i>
													</div>											

												</td>
												<td>
													<div style="float: left;padding: 5px 10px 5px 5px;">VLAN</div>
													<select name="fdb_select_vlan" class="form-control" style="width: 200px">
														<option value="">любой</option>
													</select>

												</td>
												<td>
													<div style="float: left;padding: 5px 10px 5px 5px;">Порт</div>
													<select name="fdb_select_interface" class="form-control" style="width: 200px">
														<option value="">любой</option>
													</select>
												</td>
											</tr>
										</thead>
										<tbody name="fdb_list">
										</tbody>
									</table>
									<div>MAC адресов: <span name="mac_count" style="font-weight: bold"></span></div>
								</div>
							</div>
						</div>
					</div>

					
					<!-- TAB_ARP -->
					<div class="tab-pane" name="tab_arp" style="max-height: 60vh;min-height: 60vh;overflow-y: scroll;">
						<div class="form-horizontal form-inner-lr">
							<div class="row">
								<div class="col-xs-12">
									<table class="table table-frame table-striped table-hover" >
										<thead>
											<tr>
												<td>
													<div style="float: left;padding: 5px 10px 5px 5px;">IP</div>
													<div class="input-group" style="width: 250px; font-style: normal;">
														<input name="arp_ip_filter" type="text" class="form-control" placeholder="Поиск по IP" style="padding-left:32px;z-index:0">
														<span class="input-group-addon" name="clear_arp_ip_filter" style="cursor:pointer;border-left:0">
															<i class="fa fa-eraser" style="margin-right:0;"></i>
														</span>						  
														<i class="form-control-feedback fa fa-search" style="left:0;top:8px;"></i>
													</div>											

												</td>
												<td>
													<div style="float: left;padding: 5px 10px 5px 5px;">MAC</div>
													<div class="input-group" style="width: 250px; font-style: normal;">
														<input name="arp_mac_filter" type="text" class="form-control" placeholder="Поиск по MAC" style="padding-left:32px;z-index:0">
														<span class="input-group-addon" name="clear_arp_mac_filter" style="cursor:pointer;border-left:0">
															<i class="fa fa-eraser" style="margin-right:0;"></i>
														</span>						  
														<i class="form-control-feedback fa fa-search" style="left:0;top:8px;"></i>
													</div>											

												</td>
												<td>
													<div style="float: left;padding: 5px 10px 5px 5px;">Интерфейс</div>
													<select name="arp_select_interface" class="form-control" style="width: 200px">
														<option value="">любой</option>
													</select>

												</td>
											</tr>
										</thead>
										<tbody name="arp_list">
										</tbody>
									</table>
									<div>ARP записей: <span name="arp_count" style="font-weight: bold"></span></div>
								</div>
							</div>
						</div>
					</div>

					<!-- TAB_IP -->
					<div class="tab-pane" name="tab_ip" style="max-height: 60vh;min-height: 60vh;overflow-y: scroll;">
						<div class="form-horizontal form-inner-lr">
							<div class="row">
								<div class="col-xs-12">
									<table class="table table-frame table-striped table-hover" >
										<thead>
											<tr>
												<td>
													<div style="float: left;padding: 5px 10px 5px 5px;">IP</div>
													<div class="input-group" style="width: 250px; font-style: normal;">
														<input name="ip_ip_filter" type="text" class="form-control" placeholder="Поиск по IP" style="padding-left:32px;z-index:0">
														<span class="input-group-addon" name="clear_ip_ip_filter" style="cursor:pointer;border-left:0">
															<i class="fa fa-eraser" style="margin-right:0;"></i>
														</span>						  
														<i class="form-control-feedback fa fa-search" style="left:0;top:8px;"></i>
													</div>											
												</td>
												<td>
													<div style="float: left;padding: 5px 10px 5px 5px;">Маска подсети</div>
												</td>
												<td>
													<div style="float: left;padding: 5px 10px 5px 5px;">Интерфейс</div>
													<select name="ip_select_interface" class="form-control" style="width: 200px">
														<option value="">любой</option>
													</select>
												</td>
											</tr>
										</thead>
										<tbody name="ip_list">
										</tbody>
									</table>
									<div>IP адресов: <span name="ip_count" style="font-weight: bold"></span></div>
								</div>
							</div>
						</div>
					</div>

					<!-- TAB_ROUTE -->
					<div class="tab-pane" name="tab_route" style="max-height: 60vh;min-height: 60vh;overflow-y: scroll;">
						<div class="form-horizontal form-inner-lr">
							<div class="row">
								<div class="col-xs-12">
									<table class="table table-frame table-striped table-hover" >
										<thead>
											<tr>
												<td>
													<div style="float: left;padding: 5px 10px 5px 5px;">IP / подсеть</div>
													<div class="input-group" style="width: 250px; font-style: normal;">
														<input name="route_ip_filter" type="text" class="form-control" placeholder="Поиск по IP" style="padding-left:32px;z-index:0">
														<span class="input-group-addon" name="clear_route_ip_filter" style="cursor:pointer;border-left:0">
															<i class="fa fa-eraser" style="margin-right:0;"></i>
														</span>						  
														<i class="form-control-feedback fa fa-search" style="left:0;top:8px;"></i>
													</div>											
												</td>
												<td>
													<div style="float: left;padding: 5px 10px 5px 5px;">IP шлюза</div>
												</td>
												<td>
													<div style="float: left;padding: 5px 10px 5px 5px;">Интерфейс</div>
													<select name="route_select_interface" class="form-control" style="width: 200px">
														<option value="">любой</option>
													</select>
												</td>
											</tr>
										</thead>
										<tbody name="route_list">
										</tbody>
									</table>
									<div>Маршрутов: <span name="route_count" style="font-weight: bold"></span></div>
								</div>
							</div>
						</div>
					</div>

					<!-- TAB_PORT_CONFIG -->
					<div class="tab-pane" name="tab_port_config">
						<div class="form-horizontal form-inner">
							<div class="row">

								<div class="col-sm-12" name="port_config_data">								
									{include file="bl_nms/device/port_config/port_config_table.tpl"}
								</div>

							</div>
							<div class="row">
								<div class="col-sm-3">
									<div class="input-group" name="group_vlan">
										<input name="vlan_number" class="form-control" type="text" placeholder="номер VLAN">
										<span class="input-group-btn">
											<span class="dropdown" style="display: inline-block;">
												<button name="btn_vlan_type" class="btn btn-close" data-toggle="dropdown">
													<span name="vlan_type">Tag</span><span class="caret" style="margin-left: 8px;"></span></button>
												<ul class="dropdown-menu" vlan_type>
													<li><a class="dropdown-item">Tag</a></li>
													<li><a class="dropdown-item">Untag</a></li>
												</ul>
											</span>
										</span>
									</div>
									<div class="input-group" name="group_qinq" style="display:none">
										<input name="s_vlan_number" class="form-control" type="text" placeholder="S-VLAN" style="width:50%">
										<input name="c_vlan_number" class="form-control" type="text" placeholder="C-VLAN" style="width:50%">
									</div>
								</div>
								<div class="col-sm-3">
									<div class="input-group">
										<span class="input-group-btn">
											<input name="btn_add_vlan" type="button" class="btn btn-close" value="Добавить" style="width: 150px;border-right:1px solid #ccc">
											<span class="dropdown" style="display: inline-block;">
												<button name="btn_add_mode" class="btn btn-close" data-toggle="dropdown" style="width: 80px;">
													<span name="add_mode">VLAN</span><span class="caret" style="margin-left: 8px;"></span></button>
												<ul class="dropdown-menu" add_mode>
													<li><a class="dropdown-item">VLAN</a></li>
													<li><a class="dropdown-item">QinQ</a></li>
												</ul>
											</span>

										</span>
									</div>
								</div>
							</div>
							<div class="row">
								<div class="col-sm-12">
									<div style="margin:30px 0 0 0">
										<div name="vlan_to_remove" style="display: inline-block;">
										</div>
										<button name="btn_del_vlan" class="btn" style="margin-left:30px;background-color: #fff;border: 1px solid #aaa;"><i class="fa fa-remove" style="color: #d13939;margin-right:8px"></i>Удалить VLAN</button>
									</div>
									
								</div>
							</div>
						</div>
					</div> <!-- /tab-pane -->					
					
					
				</div>

				
			</div>	<!-- /modal-body -->


			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div name="port_config_menu" class="pull-left panel-std-btn" style="display:none">
							<div class="dropdown">
								<a class="btn btn-link dropdown-toggle" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" style="padding: 5px 0;">
								<i class="fa fa-gear fa-gray" style="margin-right:8px"></i>Управление конфигурацией портов<span class="caret" style="margin-left: 8px;"></span>
								</a>

								<ul class="dropdown-menu" >
									<li><a class="dropdown-item" name="port_config_add_manual">Добавить вручную</a></li>
									<li><a class="dropdown-item disabled">Добавить по шаблону</a></li>
									<li><a class="dropdown-item disabled">Добавить автоматически по данным SNMP</a></li>
									<li><a class="dropdown-item" name="port_config_del">Удалить выбранные порты</a></li>
								</ul>
							</div>									
						</div>
						<div class="pull-right panel-std-btn">
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->


		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>




