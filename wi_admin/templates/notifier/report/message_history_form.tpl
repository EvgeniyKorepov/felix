<div id="{$win_id}" class="window window-bg-dark modal-fullscreen" ctl="message_history_form">

	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">История уведомлений</h4>
			</div>

			<div class="modal-body">
				<form name="fm_message_history" >
					<input name="message_history[oper]" type="hidden" value="1">
					<input name="message_history[get_total]" type="hidden" value="1">

					<input name="message_history[sort]" type="hidden" value="{$admin_settings.default_sort}" />
					<input name="message_history[sort_desc]" type="hidden" value="{$admin_settings.default_sort_desc}" />
					<input name="message_history[limit_offset]" type="hidden" value="0">
					<input name="message_history[limit_rows]" type="hidden" value="{$admin_settings.default_limit_rows}" />
					

					<div name="select_params">
						<div name="top_line" 
						style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
						>Параметры выборки уведомлений
							<a name="settings" class="btn btn-link pull-right" 
								style="margin-top: -6px; padding: 0; margin-right: 6px;">
								<i class="fa fa-gear" style="margin-right: 6px;color: #ccc;"></i>Настройки
							</a>
						</div>
						
						<div class="form-horizontal form-inner-lrt2">

							<div class="row">

								<div class="col-lg-5 col-md-6 col-sm-12 form-section">
								
									<div class="form-group row">
										<label class="col-xs-5 control-label">Период</label>
										<input name="message_history[date_add_from]" type="hidden" value="" >
										<input name="message_history[date_add_to]" type="hidden" value="" >
										<div class="col-xs-7">
											<div name="datepicker_period" class="input-group input-daterange">
												<input name="period_from" type="text" class="form-control" value="">
												<span class="input-group-addon">по</span>
												<input name="period_to" type="text" class="form-control" value="">
											</div>
										</div>
									</div>

									<div class="form-group">
										<label class="col-xs-5 control-label">Способ оповещения</label>
										<div class="col-xs-7">
											<select name="message_history[delivery]" type="text" class="form-control" >
												<option value="">любой</option>
												{foreach $notify_delivery as $id =>$d}
													<option value="{$id}" {if $id == 'sms'}selected{/if}>{$d.name}</option>
												{/foreach}
											</select>
										</div>
									</div>

								</div>


								<div class="col-lg-5 col-md-6 col-sm-12 form-section">

									<div class="form-group">
										<label class="col-xs-5 control-label">Инициатор</label>
										<div class="col-xs-7">
											<select name="message_history[initiator_type]" type="text" class="form-control" >
												<option value="">любой</option>
												{foreach $initiator_type as $id => $name}
												<option value="{$id}" >{$name}</option>
												{/foreach}
											</select>
										</div>
									</div>

									<div class="form-group hidden" name="admin_select">
										<label class="col-xs-5 control-label">Администратор</label>
										<div class="col-xs-7">
											<select name="message_history[initiator_id]" type="text" class="form-control" disabled >
												<option value="0">любой</option>
												{foreach $admin as $a}
												<option value="{$a.id}">{if $a.name}{$a.name} ({$a.login}){else}{$a.login}{/if}</option>
												{/foreach}
											</select>
										</div>
									</div>

									<div class="form-group">
										<label class="col-xs-5 control-label">Статус уведомления</label>
										<div class="col-xs-7">
											<select name="message_history[send_status]" type="text" class="form-control" >
												<option value="">любой</option>
												{foreach $send_status as $id => $s}
													<option value="{$id}">{$s}</option>
												{/foreach}
											</select>
										</div>
									</div>

								</div>

								<div class="col-xs-12">
									<div class="collapse-ctl" expanded="0">
										<a>Дополнительные параметры<i class="fa fa-chevron-down"></i></a>
									</div>
									<div class="collapse-data">
										<div class="row">

											<div class="col-lg-5 col-md-6 col-sm-12 form-section">
												<div class="form-group">
													<label class="col-xs-5 control-label">Тип уведомления</label>
													<input type="hidden" name="message_history[virtual_money]" value="" />
													<div class="col-xs-7">
														<select name="message_history[message_type]" type="text" class="form-control" >
															<option value="">любой</option>
															<option value="-">-</option>
															<optgroup label="Системные шаблоны">
															{foreach $message_type as $id =>$t}
																{if !($id|is_numeric)}
																<option value="{$id}">{$t.name}</option>
																{/if}
															{/foreach}															
															</optgroup>
															<optgroup label="Шаблоны для ручной рассылки">
															{foreach $message_type as $id =>$t}
																{if $id|is_numeric}
																<option value="{$id}">{$t.name}</option>
																{/if}
															{/foreach}
															</optgroup>
														</select>
													</div>
												</div>

												
												
													<div class="form-group" >
														<label class="col-xs-5 control-label">Шлюз</label>
														<div class="col-xs-7">
															<select name="message_history[gateway]" class="form-control">
																<option value="">любой</option>
																{foreach $notify_delivery as $id => $nd}
																{if $nd.gateway}
																	{foreach $gateway[$id] as $id_ => $gw}
																		<option value="{$id_}" gateway="{$id}" style="display:none">{$gw}</option>
																	{/foreach}
																{/if}
																{/foreach}
															</select>
														</div>
													</div>
												
												
												
											</div>

											<div class="col-lg-5 col-md-6 col-sm-12 form-section">
												
												{if $module['cat_address']}			


													<div class="form-group">
														<label class="col-xs-5 control-label">Город</label>
														<div class="col-xs-7">
															<select name="message_history[address_city_id]" address="city" class="form-control addresspicker">
																<option value="0">любой</option>
																{foreach $city as $c}
																<option value="{$c.id}" {if $connection.city_id == $c.id}selected{/if}>{$c.name}</option>
																{/foreach}
															</select>
														</div>
													</div>
													<div class="form-group">

														<label class="col-xs-5 control-label">Улица</label>
														<div class="col-xs-7">
															<select name="message_history[address_street_id]" address="street" class="form-control addresspicker">
																<option value="0">любая</option>
																{foreach $street as $s}
																<option value="{$s.id}" {if $connection.street_id == $s.id}selected{/if}>{$s.name}</option>
																{/foreach}
															</select>

														</div>
														<div style="position:absolute; right:0; margin-top:5px;">
															<a name="search_address" class="btn-link" style="margin-right:18px"><i class="fa fa-search"></i></a>
														</div>
													</div>
													<div class="form-group">
														<label class="col-xs-5 control-label">Дом</label>
														<div class="col-xs-7">
															<select name="message_history[address_building_id]" address="building" class="form-control addresspicker">
																<option value="0">любой</option>
																{foreach $building as $b}
																<option value="{$b.id}" {if $connection.building_id == $b.id}selected{/if}>{$b.name}</option>
																{/foreach}
															</select>
														</div>
													</div>

												{/if}
												
												
											</div>

											
										</div>
									</div>
	
									<div style="border-bottom: 1px solid #d7d7d7;float: right;margin-top: -25px;position: absolute;left: 245px;right: -15px;"></div>
								</div>


								<!--div class="col-xs-12">
									<div style="border-bottom: 1px solid #d7d7d7;margin-top: 15px;margin-left: -15px;margin-right: -15px;margin-bottom: 25px;"></div>
								</div-->

								<div class="col-lg-10 col-md-12 col-sm-12 form-section">
									<div class="form-inline">
										<input name="btn_select" type="button" style="margin-top:2px;" class="btn btn-ok pull-right" value="Выбрать" />
										<a name="select_reset" class="btn btn-link pull-right" style="margin-right: 180px; margin-top: 1px;">
											<i class="fa fa-eraser"></i>Очистить
										</a>
									</div>
								</div>

							</div>

						</div>
					</div>

					<div name="select_result"></div>

				</form>

			</div>	<!-- /modal-body -->
			
		</div>  <!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
