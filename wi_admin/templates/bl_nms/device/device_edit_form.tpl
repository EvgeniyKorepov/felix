<div id="{$win_id}" class="window modal-window" ctl="device_edit_form">
	<div class="modal-dialog modal-md3">
		<div class="modal-content">
		<form name="fm_device">
			<input name="device[id]" type="hidden" value="{$device.id}" />
			<input name="device[pos_x]" type="hidden" value="{$device.pos_x}" />
			<input name="device[pos_y]" type="hidden" value="{$device.pos_y}" />
			
			<input name="address_id" type="hidden" value="{$device.address_id}" />
			<input name="__trim_input" type="hidden" value="1" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title" style="display:inline">
				{if $device.id}
				Редактирование оборудования{if $device.name != ''} &laquo;<span name="device_name">{$device.name}</span>&raquo;{/if}
				{else}
				Новое оборудование
				{/if}
				</h4>
				{if $device.id}
				<a name="btn_card" style="margin-left:60px"><i class="fa fa-address-card-o" style="margin-right:8px;"></i>Карточка оборудования</a>
				{/if}
			</div>

			<div class="modal-body">
			
				<ul name="device_tablist" class="nav nav-tabs">
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_common]">Общие данные</a></li>
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_device_sensor]">Сенсоры</a></li>
					</li>
				</ul>
	
				<div class="tab-content tab-content-frame">
	
					<div class="tab-pane" name="tab_common">
			
						<div class="form-horizontal form-inner">
							<div class="row">
								<div class="col-md-6 col-sm-12">

									<div class="form-group">
										<label class="col-xs-5 control-label">Название на схеме сети</label>
										<div class="col-xs-7">
											<input name="device[name]" type="text" class="form-control" value="{$device.name|escape}" placeholder="" >
										</div>
									</div>

									<div class="form-group">
										<label class="col-xs-5 control-label">IP-адрес</label>
										<div class="col-xs-7">
											<input name="device[ip]" type="text" class="form-control" value="{if $device.ip == '0.0.0.0'}{else}{$device.ip}{/if}" placeholder="" validate="ip-address" >
										</div>
									</div>


								</div>

								<div class="col-md-6 col-sm-12">
									<div class="form-group">
										<label class="col-xs-5 control-label">SNMP профиль</label>
										<div class="col-xs-7">
											<select name="device[snmp_profile_id]" class="form-control">
												<option value="0">&nbsp;</option>
												{foreach $snmp_profile as $sp}
												<option value="{$sp.id}" {if $device.snmp_profile_id == $sp.id || 
													($device.snmp_profile_id=='' && $sp.status == 2)}selected{/if}>{$sp.name}</option>
												{/foreach}
											</select>
										</div>
									</div>

									<div class="form-group">
										<label class="col-xs-5 control-label">Схема сети</label>
										<div class="col-xs-7">
											<select name="device[map_id]" class="form-control">
												<option>&nbsp;</option>
												{foreach $map as $m}
												<option value="{$m.id}" {if $device.map_id == $m.id}selected{/if}>{$m.name}</option>
												{/foreach}
											</select>
										</div>
									</div>

								</div>

								<div class="col-xs-12">
									<div class="form-group" >
										<input name="device[address_id]" type="hidden" value="{$device.address_id}" >
										<label class="col-xs-2 control-label" style="width:20.8333333333333333333333333%">Адрес установки</label>
										<div class="col-xs-10" style="width:79.166666666666666666666666666667%">
											<span name="device_address_name">{if $device.address_id}{$device.address.name|escape}{/if}</span>
											<a name="edit_device_address" class="btn btn-link" ><i class="fa fa-pencil" style="margin-right:8px;"></i>{if !$device.address_id}Указать{/if}</a>
											
										
										</div>
									</div>
								</div>

								<div class="col-xs-12">
									<div class="form-group" >
										<label class="col-xs-2 control-label" style="width:20.8333333333333333333333333%">Комментарий</label>
										<div class="col-xs-10" style="width:79.166666666666666666666666666667%">
											<textarea name="device[comment]" type="text"
											class="form-control">{$device.comment|escape}</textarea>
										</div>
									</div>
								</div>
								

								<div class="col-md-6 col-sm-12">
									<div class="form-group">
										<label class="col-xs-5 control-label"></label>
										<div class="col-xs-7">
											<div class="checkbox">
												<label>
													<input name="device_customer_connection" 
													type="checkbox" value="1" {if $device.connection_address}checked="checked"{/if}>Подключение абонентов
												</label>
											</div>
										</div>
									</div>
								</div>

								<div class="col-xs-12">
									<div class="form-group" name="device_connection_address" {if $device.connection_address}{else}style="display:none"{/if}>
										<label class="col-xs-2 control-label" style="width:20.8333333333333333333333333%"></label>
										<div class="col-xs-10" style="width:79.166666666666666666666666666667%">

											<input name="device[connection_address]" type="hidden">

											<table class="table table-frame table-narrow" style="margin-bottom:0;">
												<thead>
													<tr>
														<td>Адреса подключения абонентов 
															<a name="add_connection_address" class="btn-link" style="float:right">
																<i class="fa fa-plus fa-green"></i>Добавить адрес
															</a>
														</td>
													</tr>
												</thead>
						
												<tbody name="address_table_container">
												{foreach $device.connection_address as $a}
												<tr name="address" city_id="{$a.city_id}" street_id="{$a.street_id}" building_id="{$a.building_id}" >
													<td>{if $a.city_id}{$a.city_name}{else}все города{/if}, 
													{if $a.street_id}{$a.street_name}{else}все улицы{/if}, 
													{if $a.building_id}{$a.building_name}{else}все дома{/if}
													<a name="del_connection_address" class="btn-link" style="float:right"><i class="fa fa-minus"></i></a>
													</td>
												</tr>
												{/foreach}
												</tbody>
											</table>
										</div>
									</div>
								</div>

							</div>
						</div>
					
					</div> <!-- /tab-pane -->
					
					<div class="tab-pane" name="tab_device_sensor">
						<div class="form-horizontal form-inner">
							<div class="row">

								<div class="col-sm-12">								
									<table class="table table-frame">
										<thead>
										<tr>
											<td>Тип сенсора</td><td>Название сенсора</td><td>Название события</td><td>Статус события</td><td></td>
										</tr>
										</thead>
										<tbody name="device_sensor_table">
											{foreach $device_sensor as $ds}
											<tr>
												{$s= $ds.sensor}
												<td>{$sensor_type[$s.sensor_type]}</td>
												<td>{$s.name}</td>
												<td>{$s.alert_name}</td>
												<td>{$sensor_state[$s.alert_state]}</td>
												<td><a name="del_device_sensor" sensor_id="{$ds.sensor_id}" class="pull-right"><i class="fa fa-remove"></i></a></td>
											</tr>
											{/foreach}
										</tbody>
									</table>
								</div>
								<div class="col-sm-12">
									<a name="add_device_sensor"><i class="fa fa-plus fa-green"></i>Добавить</a>
								</div>

							</div>
						</div>
					</div> <!-- /tab-pane -->
					
					
				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данное оборудование ?" class="btn btn-link btn-delete" value="Удалить" />
						</div>
						<div class="pull-right panel-std-btn">

							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
							<input name="btn_save" type="button" class="btn btn-save2" value="Записать" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>