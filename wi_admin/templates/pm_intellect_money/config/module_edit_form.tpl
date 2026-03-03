{if !$payment_service}{$payment_service=[]}{/if}
<div class="window" ctl="pm_intellect_money_module_edit_form">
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
										{$selected= $payment_service.payment_type_id == $p.id || (!$payment_service.payment_type_id && $p.id == 1025)}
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
								<label class="col-xs-4 control-label">Сервер приема платежей</label>
								<div class="col-xs-8">
									<select name="payment_service[payment_server_id]" class="form-control">
										<option value=""></option>
										{foreach $payment_server as $id => $s}
											{assign var="listen" value=":"|explode:$s.listen}
											<option value="{$id}" {if $payment_service.payment_server_id == $id}selected{/if}
											>http{if $s.protocol == 'https'}s{/if}://{$s.listen}{if !$listen[1]}:8000{/if}{if $s.info} - {$s.info}{/if}</option>
										{/foreach}
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">URL-путь</label>
								<div class="col-xs-8">
									<input name="payment_service[url_path]" type="text" class="form-control" 
									value="{$payment_service.url_path}"
									placeholder="любой"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Доменное имя</label>
								<div class="col-xs-8">
									<input name="payment_service[domain]" type="text" class="form-control" 
									value="{$payment_service.domain}"
									placeholder="любое"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">ID магазина</label>
								<div class="col-xs-8">
									<input name="payment_service[eshop_id]" type="text" class="form-control" 
									value="{$payment_service.eshop_id}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Режим работы</label>
								<div class="col-xs-8">
									<select name="payment_service[test_mode]" class="form-control">
										<option value="0" {if $payment_service.test_mode == "0"}selected{/if}>Боевой</option>
										<option value="1" {if $payment_service.test_mode == "1"}selected{/if}>Тестовый</option>
									</select>
								</div>
							</div>
							<!--div class="form-group">
								<label class="col-xs-4 control-label">Описание услуги <i class="comment">Отображается абоненту при оплате</i></label>
								<div class="col-xs-8">
									<input name="payment_service[service_name]" type="text" class="form-control" 
									value="{$payment_service.service_name|escape}"
									validate="non-empty"
									>
								</div>
							</div-->

							<div class="form-group">
								<label class="col-xs-4 control-label">Secret Key</label>
								<div class="col-xs-8">
									<input name="payment_service[secret_key]" type="password" class="form-control" 
									value="{$payment_service.secret_key|escape}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Формат запросов на ResultUrl</label>
								<div class="col-xs-8">
									<select name="payment_service[result_format]" class="form-control">
										<option value="json" >JSON</option>
									</select>
								</div>
							</div>

							<div class="form-group">
								<label class="col-xs-4 control-label">Back URL <i class="comment">Адрес, на который надо перенаправить пользователя после оплаты</i></label>
								<div class="col-xs-8">
									<input name="payment_service[return_url]" type="text" class="form-control" 
									value="{$payment_service.return_url}"
									>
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
								<label class="col-xs-4 control-label">ИНН</label>
								<div class="col-xs-8">
									<input name="payment_service[inn]" type="text" class="form-control" 
									value="{$payment_service.inn}" 
									>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-xs-4 control-label">НДС</label>
								<div class="col-xs-8">
									<select name="payment_service[tax]" class="form-control">
										<option value="1" {if $payment_service.tax == '1'}selected{/if}>Ставка НДС 20%</option>
										<option value="2" {if $payment_service.tax == '2'}selected{/if}>Ставка НДС 10%</option>
										<option value="3" {if $payment_service.tax == '3'}selected{/if}>Ставка НДС расч. 20/120</option>
										<option value="4" {if $payment_service.tax == '4'}selected{/if}>Ставка НДС расч. 10/110</option>
										<option value="5" {if $payment_service.tax == '5'}selected{/if}>Ставка НДС 0%</option>
										<option value="6" {if $payment_service.tax == '6' || $payment_service.tax == ''}selected{/if}>НДС не облагается</option>
										<option value="7" {if $payment_service.tax == '7'}selected{/if}>Ставка НДС 5%</option>
										<option value="8" {if $payment_service.tax == '8'}selected{/if}>Ставка НДС 7%</option>
										<option value="9" {if $payment_service.tax == '9'}selected{/if}>Ставка НДС расч. 5/105</option>
										<option value="10" {if $payment_service.tax == '10'}selected{/if}>Ставка НДС расч. 7/107</option>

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
