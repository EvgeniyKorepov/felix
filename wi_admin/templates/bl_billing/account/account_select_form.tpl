{function name=tariff_tree}
	{foreach $tariff as $t}
	<option value="{$t.id}">{$t.name|escape}{if $t.comment} {literal}{{/literal}{$t.comment}{literal}}{/literal}{/if}</option>
	{/foreach}
	{foreach $group|@sortby:"name" as $g}
	{if !$g.hidden}
	<optgroup label="{$g.name|escape}">
		{call name=tariff_tree group=$g.tariff_group tariff=$g.tariff}
	</optgroup>
	{/if}
	{/foreach}
{/function}

{function name=service_tree}
	{foreach $service as $s}
	<option service_class_id="{$s.service_class_id}" value="{$s.id}">{$s.name}{if $s.comment} {literal}{{/literal}{$s.comment}{literal}}{/literal}{/if}</option>
	{/foreach}
	{foreach $group|@sortby:"name" as $g}
	{if !$g.hidden}
	<optgroup label="{$g.name|escape}">
		{call name=service_tree group=$g.service_group service=$g.service}
	</optgroup>
	{/if}
	{/foreach}
{/function}

{function name=discount_tree}
	{foreach $discount as $d}
	<option discount_class_id="{$d.discount_class_id}" value="{$d.id}">{$d.name}{if $d.comment} {literal}{{/literal}{$d.comment}{literal}}{/literal}{/if}</option>
	{/foreach}
	{foreach $group|@sortby:"name" as $g}
	<optgroup label="{$g.name|escape}">
		{call name=discount_tree group=$g.discount_group discount=$g.discount}
	</optgroup>
	{/foreach}
{/function}


<div id="{$win_id}" class="window modal-fullscreen" ctl="account_select_form">

	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Список абонентов</h4>
			</div>

			<div class="modal-body">
				<form name="fm_account_select" >
					<input type="hidden" name="account_select[customer_list]" value="1" />
					<input type="hidden" name="account_select[get_total]" value="1" />
					<input type="hidden" name="account_select[sort]" value="{$admin_settings.account_select.default_sort}" />
					<input type="hidden" name="account_select[sort_desc]" value="{$admin_settings.account_select.default_sort_desc}" />
					<input name="account_select[limit_offset]" type="hidden" value="0" />
					<input name="account_select[limit_rows]" type="hidden" value="{$admin_settings.account_select.default_limit_rows}" />
					<input name="__trim_input" type="hidden" value="1" />

					<div name="select_params">
						<div name="top_line" 
						style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
						>Параметры выборки абонентов
							<a name="settings" class="btn btn-link pull-right" 
								style="margin-top: -6px; padding: 0; margin-right: 6px;">
								<i class="fa fa-gear" style="margin-right: 6px;color: #ccc;"></i>Настройки
							</a>
							{if $admin_session.admin_priv['BL_BILLING.CUSTOMER.EXPORT']}
								<a name="export" class="btn btn-link pull-right" 
									style="margin-top: -6px; padding: 0; margin-right: 12px;">
									<i class="fa fa-arrow-circle-o-down" style="margin-right: 6px;"></i>Выгрузка
								</a>
							{/if}
						</div>
	
						<div class="form-horizontal form-inner-lrt2">
							<div class="row">
	
								<div class="col-lg-5 col-md-6 col-sm-12 form-section">						
	
									<div class="form-group">
										<label class="col-xs-5 control-label">Договор - Прайс-лист</label>
										<div class="col-xs-7">
											<select name="account_select[pricelist_id]" class="form-control" data-live-search="true">
												<option value="">любой</option>
												{foreach $pricelist as $p}
												<option value="{$p.id}">{$p.contract.num} - {$p.name}</option>
												{/foreach}
												<option value="0">Персональный</option>
											</select>
										</div>
									</div>

									<div class="form-group">
										<label class="col-xs-5 control-label">Подключен тарифный план</label>
										<div class="col-xs-7">
											<select name="account_select[account_tariff_id]" class="form-control">
												<option value="">любой</option>
												{call name=tariff_tree group=$tariff_group tariff=$tariff}
											</select>
										</div>
										<div class="collapse-form-ctl" collapse_id="next_tariff" expanded="0" style="position:absolute; right:0; margin-top:5px;">
											<a class="btn-link" style="margin-right:18px"><i class="fa fa-chevron-down"></i></a>
										</div>
									</div>
									
									<div class="form-group collapse-form-data" collapse_id="next_tariff" style="display:none">
										<label class="col-xs-5 control-label">Следующий тарифный план</label>
										<div class="col-xs-7">
											<select name="account_select[account_next_tariff_id]" class="form-control">
												<option value="">любое значение</option>
												<option disabled>──────────</option>
												<option value="any">назначен</option>
												<option value="0">НЕ назначен</option>
												<option disabled>──────────</option>
												{call name=tariff_tree group=$tariff_group tariff=$tariff}
											</select>
										</div>
									</div>

	
									<div class="form-group">
										<label class="col-xs-5 control-label"
										>
											Статус учетной записи
										</label>
										<div class="col-xs-7">
											<select name="account_select[block]" class="form-control">
												<option value="-1">любой</option>
												{foreach $account_block_type as $id => $abt}
												<option value="{$id}">{$abt}</option>
												{/foreach}
											</select>
										</div>
										<div class="collapse-form-ctl" collapse_id="block" expanded="0" style="position:absolute; right:0; margin-top:5px;">
											<a class="btn-link" style="margin-right:18px"><i class="fa fa-chevron-down"></i></a>
										</div>
									</div>

									<div class="form-group collapse-form-data" collapse_id="block" style="display:none">
										<label class="col-xs-5 control-label">Длительность блокировки</label>
										<div class="col-xs-7">
											<div class="input-group">
												<span class="input-group-addon">от</span>
												<input name="account_select[block_from]" class="form-control" type="text" placeholder="0">
												<span class="input-group-addon">до</span>
												<input name="account_select[block_thru]" class="form-control" type="text" placeholder="">
												<span class="input-group-addon">дней</span>
											</div>
										</div>
									</div>

	
								</div>
		
	
	
								{if $module['cat_address']}			
								<div class="col-lg-5 col-md-6 col-sm-12 form-section">
												
                                    
									<div class="form-group">
										<label class="col-xs-5 control-label">Город</label>
										<div class="col-xs-7">
											<select name="account_select[address_city_id]" address="city" class="form-control addresspicker">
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
											<select name="account_select[address_street_id]" address="street" class="form-control addresspicker">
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
										<div class="col-xs-3">
											<select name="account_select[address_building_id]" address="building" class="form-control addresspicker">
												<option value="0">любой</option>
												{foreach $building as $b}
												<option value="{$b.id}" {if $connection.building_id == $b.id}selected{/if}>{$b.name}</option>
												{/foreach}
											</select>
										</div>
										<label class="col-xs-2 control-label">Номер кв.</label>
										<div class="col-xs-2">								
											<input name="account_select[address_number]" type="text" class="form-control" value=""  placeholder="любой">
										</div>
									</div>
                                    
								</div>
                                {/if}
    
    
								<div class="col-xs-12">
									<div class="collapse-ctl" expanded="0">
										<a>Дополнительные параметры<i class="fa fa-chevron-down"></i></a>
									</div>
									<div class="collapse-data">
										<div class="row">
											<div class="col-lg-5 col-md-6 col-sm-12 form-section">
		
												<div class="form-group">
													<label class="col-xs-5 control-label">Тип абонента</label>
													<div class="col-xs-7">
														<select name="account_select[customer_type]" class="form-control">
															<option value="">любой</option>
															{foreach $customer_type as $id => $ct}
																<option value="{$id}">{$ct.name}</option>
															{/foreach}
														</select>
													</div>
												</div>

												<div class="form-group">
													<label class="col-xs-5 control-label">Основная группа абонентов</label>
													<div class="col-xs-7">
														<select name="account_select[customer_group_id]" class="form-control">
															<option value="">любая</option>
															{if !$disable_no_group}
															<option value="0">Без группы</option>
															{/if}
															{foreach $customer_group as $cg}
																<option value="{$cg.id}">{$cg.name}</option>
															{/foreach}
														</select>
													</div>
												</div>
												<div class="form-group">
													<label class="col-xs-5 control-label">Дополнительная группа абонентов</label>
													<div class="col-xs-7">
														<select name="account_select[customer_extra_group_id]" class="form-control">
															<option value="">любая</option>
															<option value="0">Без дополнительных групп</option>
															{foreach $customer_extra_group as $cg}
																<option value="{$cg.id}">{$cg.name}</option>
															{/foreach}
														</select>
													</div>
												</div>

				
												<div class="form-group">
													<label class="col-xs-5 control-label">Тип учетной записи</label>
													<div class="col-xs-7">
														<select name="account_select[account_type]" class="form-control">
															<option value="">любой</option>
															{foreach $account_type as $id => $at}
																{if $at.active}
																<option value="{$id}">{$at.name}</option>
																{/if}
															{/foreach}
														</select>
													</div>
												</div>	
	
												<div class="form-group">
													<label class="col-xs-5 control-label">Подключена услуга (тип)</label>
													<div class="col-xs-7">
														<select name="account_select[service_class_id]" class="form-control">
															<option value="">любая</option>
															{foreach $service_class as $sc}
															<option value="{$sc.id}">{$sc.name}</option>
															{/foreach}
														</select>
													</div>
													<div class="collapse-form-ctl" collapse_id="service" expanded="0" style="position:absolute; right:0; margin-top:5px;">
														<a class="btn-link" style="margin-right:18px"><i class="fa fa-chevron-down"></i></a>
													</div>

												</div>
												<div class="form-group collapse-form-data" collapse_id="service" style="display:none">
													<label class="col-xs-5 control-label">Подключена услуга (название)</label>
													<div class="col-xs-7">
														<select name="account_select[service_id]" class="form-control">
															<option value="">любая</option>
															{call name=service_tree group=$service_group service=$service}
														</select>
													</div>
												</div>

												
	
												<div class="form-group">
													<label class="col-xs-5 control-label">IP-адрес / Логин / Телефон</label>
													<div class="col-xs-7">
														<input name="account_select[account_params]" type="text" class="form-control" value=""  placeholder="любой">
													</div>
												</div>
												
												<div class="form-group">
													<label class="col-xs-5 control-label">Подключена скидка (тип)</label>
													<div class="col-xs-7">
														<select name="account_select[discount_class_id]" class="form-control">
															<option value="">любая</option>
															{foreach $discount_class as $dc}
															<option value="{$dc.id}">{$dc.name}</option>
															{/foreach}
														</select>
													</div>
													<div class="collapse-form-ctl" collapse_id="discount" expanded="0" style="position:absolute; right:0; margin-top:5px;">
														<a class="btn-link" style="margin-right:18px"><i class="fa fa-chevron-down"></i></a>
													</div>

												</div>
												<div class="form-group collapse-form-data" collapse_id="discount" style="display:none">
													<label class="col-xs-5 control-label">Подключена скидка (название)</label>
													<div class="col-xs-7">
														<select name="account_select[discount_id]" class="form-control">
															<option value="">любая</option>
															{call name=discount_tree group=$discount_group discount=$discount}
														</select>
													</div>
												</div>
												

												
												{if $module.service_autopay}
												<div class="form-group">
													<label class="col-xs-5 control-label">Статус автоплатежа</label>
													<div class="col-xs-7">
														<select name="account_select[autopay]" class="form-control">
															<option value="">любой</option>
															<option value="1">Подключен</option>
															<option value="0">НЕ подключен</option>
														</select>
													</div>
												</div>
												{/if}

											</div>
											
											<div class="col-lg-5 col-md-6 col-sm-12 form-section">
												<div class="form-group">
													<label class="col-xs-5 control-label">Тип подключения</label>
													<div class="col-xs-7">
														<select name="account_select[connection_type]" class="form-control">
															<option value="">любой</option>
															{foreach $connection_type as $id => $ct}
																{if $ct.active}
																<option value="{$id}">{$ct.name}</option>
																{/if}
															{/foreach}
														</select>
													</div>
												</div>
												<div class="form-group">
													<label class="col-xs-5 control-label">Тип адреса подключения</label>
													<div class="col-xs-7">
														<select name="account_select[address_type]" class="form-control">
															<option value="">любой</option>
															{foreach $address_type as $id => $at}
																{if $at.active}
																<option value="{$id}">{$at.name}</option>
																{/if}
															{/foreach}
														</select>
													</div>
												</div>
												<div class="form-group">
													<label class="col-xs-5 control-label">Статус подключения</label>
													<div class="col-xs-7">
														<select name="account_select[connection_status]" class="form-control">
															<option value="">любой</option>
															{foreach $connection_status as $id => $cs}
																<option value="{$id}">{$cs}</option>
															{/foreach}
														</select>
													</div>
												</div>
												<div class="form-group">
													<label class="col-xs-5 control-label">IP-адрес оборудования</label>
													<div class="col-xs-7">
														<input name="account_select[connection_params]" type="text" class="form-control" value=""  placeholder="любой">
													</div>
												</div>
												
												<div class="form-group">
													<label class="col-xs-5 control-label">Дата создания абонента</label>
													<input name="account_select[customer_date_add_from]" type="hidden" value="" >
													<input name="account_select[customer_date_add_to]" type="hidden" value="" >
													<div class="col-xs-7">
														<div name="datepicker_period" class="input-group date">
															<span class="input-group-addon">с</span>
															<input name="customer_date_add_from" type="text" class="form-control" value="">
															<span class="input-group-addon">по</span>
															<input name="customer_date_add_to" type="text" class="form-control" value="">
														</div>
													</div>
												</div>
												
	
												<!--div class="form-group">
													<div class="checkbox col-xs-offset-5 col-xs-7" >
														<input name="account_select[exclude_disconnected]" type="hidden" value="1" />
														<label>
															<input name="account_select[exclude_disconnected]" 
															type="checkbox" value="0">Выбирать отключенных
														</label>
													</div>
												</div-->
	
											</div>
										</div>
	
	
									</div>
									<div style="border-bottom: 1px solid #d7d7d7;float: right;margin-top: -25px;position: absolute;left: 245px;right: -15px;"></div>
								</div>
	
	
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
