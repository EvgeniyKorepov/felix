{if !$payment_service}{$payment_service=[]}{/if}
<div class="window" ctl="pm_robokassa_module_edit_form">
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
										{$selected= $payment_service.payment_type_id == $p.id || (!$payment_service.payment_type_id && $p.id == 1002)}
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
								<label class="col-xs-4 control-label">Идентификатор магазина</label>
								<div class="col-xs-8">
									<input name="payment_service[merchant_login]" type="text" class="form-control" 
									value="{$payment_service.merchant_login}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Алгоритм расчета хеша</label>
								<div class="col-xs-8">
									<select class="form-control">
										<option>MD5</option>
									</select>
								</div>
							</div>

							<div class="form-group">
								<label class="col-xs-4 control-label">Пароль #1</label>
								<div class="col-xs-8">
									<input name="payment_service[merchant_passwd1]" type="password" class="form-control" 
									value="{$payment_service.merchant_passwd1}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Пароль #2</label>
								<div class="col-xs-8">
									<input name="payment_service[merchant_passwd2]" type="password" class="form-control" 
									value="{$payment_service.merchant_passwd2}"
									validate="non-empty"
									>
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
								<label class="col-xs-4 control-label"><span style="margin-left: -35px;">Метод отсылки данных по Result URL</span></label>
								<div class="col-xs-8">
									<select class="form-control">
										<option>POST</option>
									</select>
								</div>
							</div>

							<div class="form-group">
								<label class="col-xs-4 control-label">Форма регистрации магазина</label>
								<div class="col-xs-8">
									<select name="payment_service[merchant_type]" class="form-control">
										<option value="" {if $payment_service.merchant_type == 'corporate_person' || $payment_service.merchant_type == '' }selected{/if}>Юридическое лицо</option>
										<option value="private_person" {if $payment_service.merchant_type == 'private_person'}selected{/if}>Физическое лицо</option>
									</select>
								</div>
							</div>
							{if $payment_service.merchant_type != 'private_person'}{$disabled= 1}{/if}
							<div class="form-group" style="{if $disabled}display:none{/if}">
								<label class="col-xs-4 control-label">Комиссия оплачивается</label>
								<div class="col-xs-8">
									<select name="payment_service[fee_method]" class="form-control">
										<option value="" {if $payment_service.fee_method == 'customer' || $payment_service.fee_method == '' }selected{/if}>Абонентом</option>
										<option value="operator" {if $payment_service.fee_method == 'operator'}selected{/if}>Оператором</option>
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Способ оплаты &laquo;по умолчанию&raquo;</label>
								<div class="col-xs-8">
									<select name="payment_service[inc_curr_label]" class="form-control">
									{if $payment_service.inc_curr_label}{$inc_curr_label=$payment_service.inc_curr_label}{else}{$inc_curr_label='BankCard'}{/if}
									{foreach $currencies.Groups.Group as $g}
										<optgroup label="{$g.Description}">
										{foreach $g.Items.Currency as $c}
											<option value="{$c.Alias}" {if $c.Alias|lower == $inc_curr_label|lower}selected{/if}>{$c.Name}</option>
										{/foreach}
										</optgroup>
									{/foreach}
									</select>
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
								<label class="col-xs-4 control-label">НДС</label>
								<div class="col-xs-8">
									<select name="payment_service[tax]" class="form-control">
										<option value="none" {if $payment_service.tax == 'none' || $payment_service.tax == ''}selected{/if}>Без НДС</option>
										<option value="vat0" {if $payment_service.tax == 'vat0'}selected{/if}>НДС по ставке 0%</option>
										<option value="vat5" {if $payment_service.tax == 'vat5'}selected{/if}>НДС чека по ставке 5%</option>
										<option value="vat7" {if $payment_service.tax == 'vat7'}selected{/if}>НДС чека по ставке 7%</option>
										<option value="vat10" {if $payment_service.tax == 'vat10'}selected{/if}>НДС чека по ставке 10%</option>
										<option value="vat20" {if $payment_service.tax == 'vat20'}selected{/if}>НДС чека по ставке 20%</option>
										
										<option value="vat105" {if $payment_service.tax == 'vat105'}selected{/if}>НДС чека по расчетной ставке 5/105</option>
										<option value="vat107" {if $payment_service.tax == 'vat107'}selected{/if}>НДС чека по расчетной ставке 7/107</option>
										<option value="vat110" {if $payment_service.tax == 'vat110'}selected{/if}>НДС чека по расчетной ставке 10/110</option>
										<option value="vat120" {if $payment_service.tax == 'vat120'}selected{/if}>НДС чека по расчетной ставке 20/120</option>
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
