{if !$payment_service}{$payment_service=[]}{/if}
<div class="window" ctl="pm_best2pay_module_edit_form">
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
										{$selected= $payment_service.payment_type_id == $p.id || (!$payment_service.payment_type_id && $p.id == 1028)}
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
								<label class="col-xs-4 control-label">Номер сектора</label>
								<div class="col-xs-8">
									<input name="payment_service[shop_id]" type="text" class="form-control" 
									value="{$payment_service.shop_id}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Пароль для подписи</label>
								<div class="col-xs-8">
									<input name="payment_service[secret_key]" type="password" class="form-control" 
									value="{$payment_service.secret_key}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Алгоритм хэша подписи</label>
								<div class="col-xs-8">
									<select name="payment_service[signature_encoding]" class="form-control">
										<option value="1" {if $payment_service.signature_encoding == '1' || $payment_service.signature_encoding == ''}selected{/if}>SHA256</option>
										<option value="0" {if $payment_service.signature_encoding == '0'}selected{/if}>MD5</option>
									</select>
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
											<option value="" {if $payment_service.payment_method == '0' || $payment_service.payment_method == ''}selected{/if}>Банковской картой</option>
											<option value="1" {if $payment_service.payment_method == '1'}selected{/if}>СБП</option>
										</optgroup>
									</select>
								</div>
							</div>

							<div class="form-group">
								<label class="col-xs-4 control-label">Описание Заказа</label>
								<div class="col-xs-8">
									<input name="payment_service[description]" type="text" class="form-control" 
									value="{$payment_service.description}" placeholder="Услуги связи" >
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Адрес, на который надо перенаправить пользователя после оплаты</label>
								<div class="col-xs-8">
									<input name="payment_service[return_url]" type="text" class="form-control" 
									value="{$payment_service.return_url}" >
								</div>
							</div>
							
							{*<div class="form-group">
								<label class="col-xs-4 control-label"></label>
								<div class="checkbox col-xs-8">
									<label>                    	
										<input name="payment_service[autopay]" type="checkbox" value="1"
										{if $payment_service.autopay}checked{/if}
										>Включить поддержку автоплатежей
									</label>
								</div>
							</div>*}
							
							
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
								<label class="col-xs-4 control-label">Система налогообложения</label>
								<div class="col-xs-8">
									<select name="payment_service[taxation]" class="form-control">
										<option value="0" {if $payment_service.taxation == '0'}selected{/if}>Общая, ОСН</option>
										<option value="1" {if $payment_service.taxation == '1' || $payment_service.taxation == ''}selected{/if}>Упрощенная доход, УСН доход</option>
										<option value="2" {if $payment_service.taxation == '2'}selected{/if}>Упрощенная доход минус расход, УСН доход - расход</option>
										<option value="3" {if $payment_service.taxation == '3'}selected{/if}>Единый налог на вмененный доход, ЕНВД</option>
										<option value="4" {if $payment_service.taxation == '4'}selected{/if}>Единый сельскохозяйственный налог, ЕСН</option>
										<option value="5" {if $payment_service.taxation == '5'}selected{/if}>Патентная система налогообложения, Патент</option>
									</select>
								</div>
							</div>
								
							<div class="form-group">
								<label class="col-xs-4 control-label">Ставка НДС</label>
								<div class="col-xs-8">
									<select name="payment_service[vat_code]" class="form-control">
										<option value="1" {if $payment_service.vat_code == '1'}selected{/if}>ставка НДС 20%</option>
										<option value="2" {if $payment_service.vat_code == '2'}selected{/if}>ставка НДС 10%</option>
										<option value="3" {if $payment_service.vat_code == '3'}selected{/if}>ставка НДС расч. 20/120</option>
										<option value="4" {if $payment_service.vat_code == '4'}selected{/if}>ставка НДС расч. 10/110</option>
										<option value="5" {if $payment_service.vat_code == '5'}selected{/if}>ставка НДС 0%</option>
										<option value="6" {if $payment_service.vat_code == '6' || $payment_service.vat_code == ''}selected{/if}>НДС не облагается</option>
										<option value="7" {if $payment_service.vat_code == '7'}selected{/if}>ставка НДС 5%</option>
										<option value="8" {if $payment_service.vat_code == '8'}selected{/if}>ставка НДС 7%</option>
										<option value="9" {if $payment_service.vat_code == '9'}selected{/if}>ставка НДС расч. 5/105</option>
										<option value="10" {if $payment_service.vat_code == '10'}selected{/if}>ставка НДС расч. 7/107</option>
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
