{include file="common/i18n/i18n.tpl"}

<div id="{$win_id}" class="window" ctl="inv_movement_customer_form" >
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
		<form name="fm_movement_customer" class="form-horizontal">
			<input type="hidden" name="inv_movement[id]" value="{$inv_movement.id}">
			<input type="hidden" name="inv_movement[dst_location_type]" value="12"> {* 12 - абонент*}
			<input type="hidden" name="inv_movement[dst_location_id]" value="{$customer_id}">
			<input type="hidden" name="sn_type" value='{$sn_type|@json_encode nofilter}'>
			<input name="__trim_input" type="hidden" value="1" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Добавление абонентского оборудования
				</h4>
			</div>

			<div class="modal-body" >
				<div class="row form-inner-lr">
					<div class="col-xs-12">
						{if $module['bl_oms']}
						<div class="form-group">
							<label class="col-xs-4 control-label">Заказ-наряд</label>
							<div class="col-xs-8">
									<input name="wo_number" class="form-control" placeholder="Номер заказ-наряда" inv_document_type_name="{$inv_document_type[1].name}" inv_document_type="1" errstr="Заказ-наряд не найден.">
							</div>
						</div>
						<!--div class="form-group">
							<label class="col-xs-4 control-label"></label>
							<div class="col-xs-8">
								<div class="checkbox">
									<label><input name="customer_payment" type="checkbox" value="1"
									>без заказ-наряда</label>
								</div>
							</div>							
						</div-->
						{/if}
						<div class="form-group">
							<label class="col-xs-4 control-label" style="padding-left:0">Оборудование</label>
							<div class="col-xs-8">
								<div class="input-group">
									<input name="serial_number" class="form-control" placeholder="Серийный номер оборудования" >
									<span class="input-group-addon btn-default" style="cursor: pointer" name="search_serial_number">
										<i class="fa fa-search" style="margin-right: 8px"></i>Найти
									</span>
								</div>
							</div>
						</div>
						
						<div search_result style="display:none;">
								<input type="hidden" name="inv_movement[src_location_type]" value="">
								<input type="hidden" name="inv_movement[src_location_id]" value="">
							
								<div search_result_frame style="padding: 10px;">

								<div class="form-group">
									<label class="col-xs-4 control-label">Модель оборудования</label>
									<div class="col-xs-8" >
										<label class="control-label" style="font-weight: bold !important;" inv_item_type_name></label>
									</div>
								</div>
								<div class="form-group">
									<label class="col-xs-4 control-label">Серийный номер</label>
									<div class="col-xs-8" >
										<label class="control-label" style="font-weight: bold !important;" inv_item_serial_number></label>
									</div>
								</div>
								<div class="form-group">
									<label class="col-xs-4 control-label">Текущее размещение</label>
									<div class="col-xs-8" >
										<label class="control-label" style="font-weight: bold !important;" inv_item_location></label>
									</div>
								</div>
							
							</div>
							
							<div class="form-group">
								<label class="col-xs-4 control-label"></label>
								<div class="col-xs-8">
									<div class="checkbox" style="margin-top:15px">
										<label><input name="customer_payment" type="checkbox" value="1" 
										>Выполнить списание ДС с лицевого счета абонента</label>
									</div>
								</div>							
							</div>

							<div customer_payment style="display: none">
							
								<div class="form-group" >
									<label class="col-xs-4 control-label">Тип списания</label>
									<div class="col-xs-8">
										<select name="payment[payment_type_id]" class="form-control" >

										{foreach $payment_type as $pt}
											{if $pt.flags}
											<option value="{$pt.id}">{$pt.name}</option>
											{/if}
										{/foreach}

										</select>
									</div>
								</div>

								<div class="form-group">
									<label class="col-xs-4 control-label">Сумма списания</label>
									<div class="col-xs-4">
										<div class="input-group" payment_sum>
											<input name="payment[sum]" class="form-control" validate="positive" >
											{foreach $currency as $id => $c}
											<span currency_id="{$id}" class="input-group-addon" style="display: none;border-left: none;">
												{$c.sign}
											</span>
											{/foreach}
										</div>
									</div>
								</div>
								
																								

								{if $personal_account|@count == 1}
								<input type="hidden" name="payment[personal_account_id]" value="{$personal_account[0].id}">
								{else if $personal_account|@count > 1}
								<div class="form-group">
									<label class="col-xs-4 control-label">Лицевой счет</label>
									<div class="col-xs-8">
										<select name="payment[personal_account_id]" class="form-control">
											{foreach $personal_account as $pa}
											<option value="{$pa.id}">{$pa.num}{if $pa.comment} / {$pa.comment}{/if}</option>
											{/foreach}
										</select>
									</div>
								</div>
								{/if}
																
								{if $account|@count == 1}
								<input type="hidden" name="payment[account_id]" value="{$account[0].id}">
								{else if $account|@count > 1}
								<div class="form-group">
									<label class="col-xs-4 control-label">Учетная запись</label>
									<div class="col-xs-8">
										<select name="payment[account_id]" class="form-control">
											{foreach $account as $a}
											<option value="{$a.id}">
												{if $a.name}&laquo;{$a.name}&raquo;{else}{if $a.account_type}&laquo;{$account_type[$a.account_type].name}&raquo;{/if}{/if}
											</option>
											{/foreach}
										</select>
									</div>
								</div>
								{/if}
								
								<input type="hidden" name="payment[comment]" value="" >
								<input type="hidden" name="payment[billing_period_id]" value="0" />
								
							</div>

						
						</div>

						
						
						<div class="form-group" >
							<label class="col-xs-4 control-label" style="padding-left: 0;">Дополнительная информация</label>
							<div class="col-xs-8">
								<textarea class="form-control"></textarea>
							</div>
						</div>
				
				
				
					</div>
				</div>
			</div>

		</form>
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" disabled />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>