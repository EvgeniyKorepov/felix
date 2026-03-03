{if !$payment_service}{$payment_service=[]}{/if}
<div class="window" ctl="pm_paymaster_module_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					{if $payment_service}
					Редактирование параметров сервиса приема платежей
					{else}
					Добавление сервиса приема платежей
					{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-xs-4 control-label">Тип платежа</label>
								<div class="col-xs-8">
									<select name="payment_service[payment_type_id]" class="form-control">
									{foreach $payment_type as $p}
										{$selected= $payment_service.payment_type_id == $p.id || (!$payment_service.payment_type_id && $p.id == 1027)}
										<option value="{$p.id}" {if $selected}selected{/if}
										>{$p.name}</option>
									{/foreach}
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Описание</label>
								<div class="col-xs-8">
									<input name="payment_service[info]" type="text" class="form-control" 
									value="{$payment_service.info|escape}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">ID магазина (merchantId)</label>
								<div class="col-xs-8">
									<input name="payment_service[shop_id]" type="text" class="form-control" 
									value="{$payment_service.shop_id}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Секретный токен</label>
								<div class="col-xs-8">
									<input name="payment_service[secret_key]" type="password" class="form-control" 
									value="{$payment_service.secret_key}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Режим работы</label>
								<div class="col-xs-8">
									<select name="payment_service[test_mode]" class="form-control" >
											<option value="" {if $payment_service.test_mode != '1'}selected{/if}>Боевой (прием реальных платежей)</option>
											<option value="1" {if $payment_service.test_mode == '1'}selected{/if}>Тестовый (тестирование приема платежей)</option>
										</optgroup>
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Способ оплаты</label>
								<div class="col-xs-8">
									<select name="payment_service[payment_method]" class="form-control" >
											<option value="bankcard" 
											{if $payment_service.payment_method == 'bankcard'}selected{/if}
											>Банковская карта</option>
											<option value="sbp" 
											{if $payment_service.payment_method == 'sbp'}selected{/if}
											>Система быстрых платежей (СБП)</option>
											<option value="sbp" 
											{if $payment_service.payment_method == 'qiwi'}selected{/if}
											>QIWI</option>
										</optgroup>
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Адрес, на который надо перенаправить пользователя после оплаты</label>
								<div class="col-xs-8">
									<input name="payment_service[return_url]" type="text" class="form-control" 
									value="{$payment_service.return_url}" >
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-xs-4 control-label"></label>
								<div class="checkbox col-xs-8">
									<label>                    	
										<input name="payment_service[autopay]" type="checkbox" value="1"
										{if $payment_service.autopay}checked{/if}
										>Включить поддержку автоплатежей
									</label>
								</div>
							</div>
							
							
							<div class="form-group">
								<div class="catalog-page-header" style="padding-bottom:0; padding-top:15px">
									Фискализация
								</div>
							</div>
															
							<div class="form-group">
								<input name="payment_service[send_fiscal_data]" type="hidden" value="">
								<label class="col-xs-4 control-label"></label>
								<div class="checkbox col-xs-8">
									<label>                    	
										<input name="payment_service[send_fiscal_data]" type="checkbox" value="1"
										{if $payment_service.send_fiscal_data}checked{/if}
										>Передавать данные для фискализации
									</label>
								</div>
							</div>
							
							<div name="send_fiscal_data" {if !$payment_service.send_fiscal_data}style="display:none"{/if}>
							
							<div class="form-group">
								<label class="col-xs-4 control-label">Ставка НДС</label>
								<div class="col-xs-8">
									<select name="payment_service[vat_code]" class="form-control">
										<option value="None" {if $payment_service.vat_code == 'None'}selected{/if}>Без НДС</option>
										<option value="Vat0" {if $payment_service.vat_code == 'Vat0'}selected{/if}>НДС по ставке 0%</option>
										<option value="Vat5" {if $payment_service.vat_code == 'Vat5'}selected{/if}>НДС по ставке 5%</option>
										<option value="Vat7" {if $payment_service.vat_code == 'Vat7'}selected{/if}>НДС по ставке 7%</option>
										<option value="Vat10" {if $payment_service.vat_code == 'Vat10'}selected{/if}>НДС по ставке 10%</option>
										<option value="Vat20" {if $payment_service.vat_code == 'Vat20'}selected{/if}>НДС чека по ставке 20%</option>
										<option value="Vat105" {if $payment_service.vat_code == 'Vat105'}selected{/if}>НДС чека по расчетной ставке 5/105</option>
										<option value="Vat107" {if $payment_service.vat_code == 'Vat107'}selected{/if}>НДС чека по расчетной ставке 7/107</option>
										<option value="Vat110" {if $payment_service.vat_code == 'Vat110'}selected{/if}>НДС чека по расчетной ставке 10/110</option>
										<option value="Vat120" {if $payment_service.vat_code == 'Vat120'}selected{/if}>НДС чека по расчетной ставке 20/120</option>
									</select>
								</div>
							</div>
								
							<div class="form-group">
								<label class="col-xs-4 control-label">Описание товарной позиции</label>
								<div class="col-xs-8">
									<input name="payment_service[item_name]" type="text" class="form-control" 
									value="{$payment_service.item_name}" 
									placeholder="Услуги связи"
									>
								</div>
							</div>
							
							</div>
                            
						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный сервис приема платежей ?" class="btn btn-link btn-delete" value="Удалить" {if !$payment_service}disabled{/if}/>
                            </div>
							<div class="pull-right panel-std-btn">
								<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
								<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
							</div>
						</div>
					</div>
				</div>	<!-- /modal-footer -->
	
			</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
