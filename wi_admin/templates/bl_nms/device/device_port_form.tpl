<div id="{$win_id}" class="window" ctl="device_port_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
		<form name="fm_device_port">
			<input name="device[id]" type="hidden" value="{$device.id}" />
		</form>
			<input name="device[sys_object_id]" type="hidden" value="{$device.sys_object_id}" />			
				
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Карточка порта оборудования
					</h4>
				</div>
	
				<div class="modal-body form-horizontal form-inner-lrt">
	
					<div class="row">		
						<div class="col-xs-12">
								<table class="table table-frame table-striped table-hover">
									<tbody>
										<tr>
											<td style="width:200px">IP оборудования:</td>
											<td>
												<a device_id="{$device.id}">
													<i class="fa fa-server" style="margin-right:8px;"></i>{$device.ip}
												</a>
											</td>
										</tr>
										<tr>
											<td>Модель оборудования:</td>
											<td>
												{assign var="br" value=$device.sys_descr|strpos:"\n"}
												{if $br}
													{$device.sys_descr|substr:0:$br|escape}
													<span class="object-info-min">
														...
													</span>
													<span class="object-info-more">
														ещё
													</span>
													<span class="object-info-extra">
														{$device.sys_descr|substr:($br)|escape|nl2br}
													</span>
													<span class="object-info-less">
														свернуть
													</span>
												{else}
													{$device.sys_descr}
												{/if}
											</td>
										</tr>
										<tr>
											<td>Номер порта:</td>
											<td>
												<span snmp="common.if_descr"></span>
												<i class="comment" snmp="common.if_alias"></i>
												<a name="edit_if_alias" class="pull-right" style="padding:0 5px;"><i class="fa fa-pencil"></i></a>
											</td>
										</tr>
										<tr>
											<td>Статус порта:</td>
											<td snmp="common.if_oper_status">
												<i class="fa fa-circle fa-device-port-status" status="0"></i>
												<span status_2="DOWN" status_1="UP"></span>
												&nbsp;<span snmp="common.if_last_change"></span>
											</td>
										</tr>
										<tr>
											<td>Блокировка порта:</td>
											<td>
												<span snmp="common.if_admin_status" block="Административная блокировка">-</span>
												<a name="edit_admin_status" class="pull-right" style="padding:0 5px;"><i class="fa fa-pencil"></i></a>
											</td>
										</tr>
										<tr>
											<td>Скорость:</td>
											<td snmp="common.if_speed"></td>
										</tr>
										<tr>
											<td>MTU:</td>
											<td snmp="common.if_mtu"></td>
										</tr>
									</tbody>
								</table>
							
							
							
								<ul name="device_port_tablist" class="nav nav-tabs">
									<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_fdb]">MAC адреса на порту</a></li>
									<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_stat]">Статистика</a></li>
									{if $oid_match['__cable_diag']}
									<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_diag]">Диагностика</a></li>
									{/if}
									<li name="refresh" class="pull-right"><a class="btn btn-link pull-right"><i name="spinner2" class="fa fa-refresh fa-green"></i>Обновить</a></li>
								</ul>
							
								<div class="tab-content tab-content-frame" style="overflow:visible">

									<!-- TAB_FDB -->
									<div class="tab-pane" name="tab_fdb">
										<div class="form-horizontal form-inner-lr">
											<div class="row">
												<div class="col-xs-12">
													
													<table class="table table-bordered table-frame table-hover" name="fdb_table">
														<thead>
														<tr>
															<td style="width:80px">VLAN</td>
															<td>MAC</td>
														</tr>
														</thead>
														<tbody></tbody>
													</table>													
													
												</div>
											</div>
										</div>
									</div>

									<!-- TAB_STAT -->
									<div class="tab-pane" name="tab_stat">
										<div class="form-horizontal form-inner-lr">
											<div class="row">
												<div class="col-xs-12">
													
													<table class="table table-bordered table-frame table-hover" name="stat_table">
														<thead>
															<tr>
																<td>Показатель</td>
																<td>Tx</td>
																<td>Rx</td>
															</tr>
														</thead>
														<tbody>
															<tr>
																<td style="width:200px">Число байт:</td>
																<td snmp="stat.if_out_octets"></td>
																<td snmp="stat.if_in_octets"></td>
															</tr>
															<tr>
																<td >Пакеты (unicast):</td>
																<td snmp="stat.if_out_ucast_pkts"></td>
																<td snmp="stat.if_in_ucast_pkts"></td>
															</tr>
															<tr>
																<td >Пакеты (НЕ unicast):</td>
																<td snmp="stat.if_out_nucast_pkts"></td>
																<td snmp="stat.if_in_nucast_pkts"></td>
															</tr>
															<tr>
																<td >Отброшенные пакеты:</td>
																<td snmp="stat.if_out_discards"></td>
																<td snmp="stat.if_in_discards"></td>
															</tr>
															<tr>
																<td >Ошибки:</td>
																<td snmp="stat.if_out_errors"></td>
																<td snmp="stat.if_in_errors"></td>
															</tr>
															<tr>
																<td >Неизвестный протокол:</td>
																<td >-</td>
																<td snmp="stat.if_in_unknown_protos"></td>
															</tr>
														</tbody>
													</table>
													</table>													
													
												</div>
											</div>
										</div>
									</div>
							
									<!-- TAB_DIAG -->							
									<div class="tab-pane" name="tab_diag">
										<div class="form-horizontal form-inner-lr">
											<div class="row">
												<div class="col-xs-6">
													<input name="btn_cable_diag" type="button" class="btn btn-primary btn-ok" value="Выполнить диагностику кабеля" >
												</div>
												<div class="col-xs-6">
													<a name="cable_diag_reset" class="btn btn-link pull-right" style="margin-top: 1px;">
														<i class="fa fa-eraser"></i>Очистить
													</a>
												</div>
												<div class="col-xs-12" style="min-height:50px">
													<div class="cable-diag-top-line" style="display:none">Результаты  диагностики</div>
													<div name="cable_diag_result" class="cable-diag-result">
													</div>
												</div>
												<div class="cable-diag-spinner" style="display:none"><i class="fa fa-refresh fa-spin fa-3x fa-fw"></i></div>
											</div>
										</div>
									</div>

									
								</div>
							
							
							
							
						</div>
						
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
							<div class="pull-right panel-std-btn">
								<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
							</div>
						</div>
					</div>
				</div>	<!-- /modal-footer -->
	
			</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
