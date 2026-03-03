
{function name=tariff_tree}
	{foreach $tariff as $t}{$selected= $t.id == $pay_out_history.tariff_id}
	<option value="{$t.id}"{if $selected} selected{/if}>{$t.name|escape}{if $t.comment} {literal}{{/literal}{$t.comment}{literal}}{/literal}{/if}</option>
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


<div id="{$win_id}" class="window window-bg-dark modal-fullscreen" ctl="pay_out_history_form">

	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">История списаний с лицевых счетов</h4>
			</div>

			<div class="modal-body">
				<form name="fm_pay_out_history" >
					<input name="pay_out_history[oper]" type="hidden" value="-1">
					<input name="pay_out_history[get_total]" type="hidden" value="1">

					<input name="pay_out_history[sort]" type="hidden" value="{$admin_settings.pay_out_history.default_sort}" />
					<input name="pay_out_history[sort_desc]" type="hidden" value="{$admin_settings.pay_out_history.default_sort_desc}" />
					<input name="pay_out_history[limit_offset]" type="hidden" value="0">
					<input name="pay_out_history[limit_rows]" type="hidden" value="10">

					<div name="select_params">
						<div name="top_line" 
						style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
						>Параметры выборки списаний с лицевых счетов
							<a name="settings" class="btn btn-link pull-right" 
								style="margin-top: -6px; padding: 0; margin-right: 6px;">
								<i class="fa fa-gear" style="margin-right: 6px;color: #ccc;"></i>Настройки
							</a>
							<a name="export" class="btn btn-link pull-right" 
								style="margin-top: -6px; padding: 0; margin-right: 12px;">
								<i class="fa fa-arrow-circle-o-down" style="margin-right: 6px;"></i>Выгрузка
							</a>
						</div>

						<div class="form-horizontal form-inner-lrt2">

							<div class="row">

								<div class="col-lg-5 col-md-6 col-sm-12 form-section">
								
									<div class="form-group row">
										<label class="col-xs-5 control-label">Период</label>
										<input name="pay_out_history[period_from]" type="hidden" value="" >
										<input name="pay_out_history[period_to]" type="hidden" value="" >
										<div class="col-xs-7">
											<div name="datepicker_period" class="input-group input-daterange">
												<input name="period_from" type="text" class="form-control" value="">
												<span class="input-group-addon">по</span>
												<input name="period_to" type="text" class="form-control" value="">
											</div>
										</div>
									</div>
		
									<div class="form-group" >
										<label class="col-xs-5 control-label">Тарифный план</label>
										<div class="col-xs-7">
											<select name="pay_out_history[tariff_id]" type="text" class="form-control" >
												<option value="0">любой</option>
												{call name=tariff_tree group=$tariff_group tariff=$tariff}
											</select>
										</div>
									</div>
		
									<div class="form-group">
										<label class="col-xs-5 control-label">Тип платежа</label>
										<input type="hidden" name="pay_out_history[virtual_money]" value="" />
										<div class="col-xs-7">
											<select name="pay_out_history[payment_type_id]" type="text" class="form-control" >
												<option value="0">любой</option>
												<option value="0" virtual_money="0" selected>Только реальные</option>
												<option value="0" virtual_money="1">Только виртуальные</option>
												{for $virtual_money= 0 to 1}												
													{if !$virtual_money}<optgroup label="Реальные">
													{else}<optgroup label="Виртуальные">
													{/if}
													{foreach $payment_type as $pt}
													{if $pt.virtual_money == $virtual_money && $pt.oper == -1}
													<option value="{$pt.id}">{$pt.name}</option>
													{/if}
													{/foreach}
													</optgroup>
												{/for}
											</select>
										</div>
									</div>
		
		
								</div>
		
								<div class="col-lg-5 col-md-6 col-sm-12 form-section">
		
									<div class="form-group">
										<label class="col-xs-5 control-label">Инициатор</label>
										<div class="col-xs-7">
											<select name="pay_out_history[initiator_type]" type="text" class="form-control" >
												<option value="">любой</option>
												<option value="0" >Система</option>
												<option value="1" >Администратор</option>
												<option value="2" >Абонент</option>
											</select>
										</div>
									</div>
		
									<div class="form-group hidden" name="admin_select">
										<label class="col-xs-5 control-label">Администратор</label>
										<div class="col-xs-7">
											<select name="pay_out_history[initiator_id]" type="text" class="form-control" disabled >
												<option value="0">любой</option>
												{foreach $admin as $a}
												<option value="{$a.id}">{if $a.name}{$a.name} ({$a.login}){else}{$a.login}{/if}</option>
												{/foreach}
											</select>
										</div>
									</div>
		
		
									<div class="form-group" >
										<label class="col-xs-5 control-label">Тип учетной записи</label>
										<div class="col-xs-7">
											<select name="pay_out_history[account_type]" type="text" class="form-control" >
												<option value="0">любой</option>
												{foreach $account_type as $id => $at}
												{$selected= $id == $pay_out_history.account_type}
												<option value="{$id}"{if $selected} selected{/if}>{$at.name}</option>
												{/foreach}
											</select>
										</div>
									</div>
		
									<div class="form-group">
										<label class="col-xs-5 control-label">Валюта платежа</label>
										<div class="col-xs-7">
											<select name="pay_out_history[currency]" type="text" class="form-control" >
												{foreach $currency as $id => $c}
													{if $c.active}
													<option value="{$id}" 
														{if $c.default}selected default{/if}
													>
													{$c.name}
													</option>
													{/if}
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
													<label class="col-xs-5 control-label">Дополнительная услуга (тип)</label>
													<div class="col-xs-7">
														<select name="pay_out_history[service_class_id]" class="form-control">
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
													<label class="col-xs-5 control-label">Дополнительная услуга (название)</label>
													<div class="col-xs-7">
														<select name="pay_out_history[service_id]" class="form-control">
															<option value="">любая</option>
															{call name=service_tree group=$service_group service=$service}
														</select>
													</div>
												</div>
												
												
												<div class="form-group">
													<label class="col-xs-5 control-label">Идентификатор</label>
													<div class="col-xs-7">
														<input name="pay_out_history[payment_id]" type="text" class="form-control" value=""  placeholder="любой">
													</div>
												</div>
												
												<div class="form-group">
													<label class="col-xs-5 control-label">Комментарий</label>
													<div class="col-xs-7">
														<input name="pay_out_history[comment]" type="text" class="form-control" value=""  placeholder="любой">
													</div>
												</div>
												
												<div class="form-group">
													<label class="col-xs-5 control-label">Основная группа абонентов</label>
													<div class="col-xs-7">
														<select name="pay_out_history[customer_group_id]" class="form-control">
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

											</div>
		
											<div class="col-lg-5 col-md-6 col-sm-12 form-section">
		
												{if $module['cat_address']}			


													<div class="form-group">
														<label class="col-xs-5 control-label">Город</label>
														<div class="col-xs-7">
															<select name="pay_out_history[address_city_id]" address="city" class="form-control addresspicker">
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
															<select name="pay_out_history[address_street_id]" address="street" class="form-control addresspicker">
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
															<select name="pay_out_history[address_building_id]" address="building" class="form-control addresspicker">
																<option value="0">любой</option>
																{foreach $building as $b}
																<option value="{$b.id}" {if $connection.building_id == $b.id}selected{/if}>{$b.name}</option>
																{/foreach}
															</select>
														</div>
													</div>
												
												{/if}
												
												<div class="form-group">
													<label class="col-xs-5 control-label">Группировка платежей</label>
													<div class="col-xs-7">
														<select name="pay_out_history[group_by]" class="form-control">
															<option value="">без группировки</option>
															<!--option value="billing_period">Объединять однотипные платежи в расчетном периоде для каждой учетной записи</option-->
															<option value="personal_account">Объединять списания для каждого лицевого счета</option>
															<option value="personal_account_payment_type">Объединять ОДНОТИПНЫЕ списания для каждого лицевого счета</option>
														</select>
													</div>
												</div>
												
												<div class="form-group">
													<label class="col-xs-5 control-label">Номер лицевого счета</label>
													<div class="col-xs-7">
														<input name="pay_out_history[personal_account_num]" type="text" class="form-control" value=""  placeholder="любой">
													</div>
												</div>
												
												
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
