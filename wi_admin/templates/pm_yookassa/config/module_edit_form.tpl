{if !$payment_service}{$payment_service=[]}{/if}
<div class="window" ctl="pm_yookassa_module_edit_form">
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
										{$selected= $payment_service.payment_type_id == $p.id || (!$payment_service.payment_type_id && $p.id == 1024)}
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
								<label class="col-xs-4 control-label">ID магазина (shopId)</label>
								<div class="col-xs-8">
									<input name="payment_service[shop_id]" type="text" class="form-control" 
									value="{$payment_service.shop_id}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Секретный ключ</label>
								<div class="col-xs-8">
									<input name="payment_service[secret_key]" type="password" class="form-control" 
									value="{$payment_service.secret_key}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Способ оплаты</label>
								<div class="col-xs-8">
									<select name="payment_service[payment_method]" class="form-control" >
										<option value="">Выбирается абонентом</option>
										<optgroup label="Произвольные банковские карты">
											<option value="bank_card" 
											{if $payment_service.payment_method == 'bank_card'}selected{/if}
											>Банковская карта</option>
										</optgroup>
										<optgroup label="Электронные кошельки">
											<option value="yoo_money"
											{if $payment_service.payment_method == 'yoo_money'}selected{/if}
											>ЮMoney</option>
											<option value="qiwi"
											{if $payment_service.payment_method == 'qiwi'}selected{/if}
											>QIWI Кошелек</option>
										</optgroup>
										<optgroup label="Оплата через приложения банков">
											<option value="sberbank"
											{if $payment_service.payment_method == 'sberbank'}selected{/if}
											>SberPay</option>
											<option value="tinkoff_bank"
											{if $payment_service.payment_method == 'tinkoff_bank'}selected{/if}
											>Tinkoff Pay</option>
											<option value="sbp"
											{if $payment_service.payment_method == 'sbp'}selected{/if}
											>СБП (Система быстрых платежей)</option>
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
										<option value="1" {if $payment_service.vat_code == '1'}selected{/if}>Без НДС</option>
										<option value="2" {if $payment_service.vat_code == '2'}selected{/if}>НДС по ставке 0%</option>
										<option value="3" {if $payment_service.vat_code == '3'}selected{/if}>НДС по ставке 10%</option>
										<option value="4" {if $payment_service.vat_code == '4'}selected{/if}>НДС чека по ставке 20%</option>
										<option value="5" {if $payment_service.vat_code == '5'}selected{/if}>НДС чека по расчетной ставке 10/110</option>
										<option value="6" {if $payment_service.vat_code == '6'}selected{/if}>НДС чека по расчетной ставке 20/120</option>
										<option value="7" {if $payment_service.vat_code == '7'}selected{/if}>НДС по ставке 5%</option>
										<option value="8" {if $payment_service.vat_code == '8'}selected{/if}>НДС по ставке 7%</option>
										<option value="9" {if $payment_service.vat_code == '9'}selected{/if}>НДС чека по расчетной ставке 5/105</option>
										<option value="10" {if $payment_service.vat_code == '10'}selected{/if}>НДС чека по расчетной ставке 7/107</option>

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
								
							<div class="form-group">
								<label class="col-xs-4 control-label">Система налогообложения</label>
								<div class="col-xs-8">
									<select name="payment_service[tax_system_code]" class="form-control">
										<option value="" {if $payment_service.tax_system_code == '' || $payment_service.tax_system_code == '0'}selected{/if}>не задано (определяется в ЮKassa автоматически)</option>
										<option value="1" {if $payment_service.tax_system_code == '1'}selected{/if}>Общая система налогообложения</option>
										<option value="2" {if $payment_service.tax_system_code == '2'}selected{/if}>Упрощенная (УСН, доходы)</option>
										<option value="3" {if $payment_service.tax_system_code == '3'}selected{/if}>Упрощенная (УСН, доходы минус расходы)</option>
										<option value="4" {if $payment_service.tax_system_code == '4'}selected{/if}>Единый налог на вмененный доход (ЕНВД)</option>
										<option value="5" {if $payment_service.tax_system_code == '5'}selected{/if}>Единый сельскохозяйственный налог (ЕСН)</option>
										<option value="6" {if $payment_service.tax_system_code == '6'}selected{/if}>Патентная система налогообложения</option>

									</select>
								</div>
							</div>								

							<div class="form-group">
								<label class="col-xs-4 control-label">Признак способа расчета</label>
								<div class="col-xs-8">
									<select name="payment_service[payment_mode]" class="form-control">
										<option value="full_prepayment" {if $payment_service.payment_mode == '' || $payment_service.payment_mode == 'full_prepayment'}selected{/if}>Полная предоплата</option>
										<option value="partial_prepayment" {if $payment_service.payment_mode == 'partial_prepayment'}selected{/if}>Частичная предоплата</option>
										<option value="advance" {if $payment_service.payment_mode == 'advance'}selected{/if}>Аванс</option>
										<option value="full_payment" {if $payment_service.payment_mode == 'full_payment'}selected{/if}>Полный расчет</option>
										<option value="partial_payment" {if $payment_service.payment_mode == 'partial_payment'}selected{/if}>Частичный расчет и кредит</option>
										<option value="credit" {if $payment_service.payment_mode == 'credit'}selected{/if}>Кредит</option>
										<option value="credit_payment" {if $payment_service.payment_mode == 'credit_payment'}selected{/if}>Выплата по кредиту</option>

									</select>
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
