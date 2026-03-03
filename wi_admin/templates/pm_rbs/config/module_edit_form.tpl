{if !$payment_service}{$payment_service=[]}{/if}
{function name=http_method}

	{if $payment_service[$http_method] == ''}{$payment_service[$http_method]= 'GET'}{/if}
	<input name="payment_service[{$http_method}]" type="hidden" value="{$payment_service[$http_method]}">
	<span class="input-group-btn">
		<span class="dropdown" style="display: inline-block;">
			<button name="btn_http_method" class="btn btn-close" data-toggle="dropdown">
				<span name="http_method">{$payment_service[$http_method]}</span><span class="caret" style="margin-left: 8px;"></span></button>
			<ul class="dropdown-menu" http_method="{$http_method}">
				<li><a class="dropdown-item" GET>GET</a></li>
				<li><a class="dropdown-item" POST>POST</a></li>
			</ul>
		</span>
	</span>

{/function}

<div class="window" ctl="pm_rbs_module_edit_form">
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
										{$selected= $payment_service.payment_type_id == $p.id || (!$payment_service.payment_type_id && $p.id == 1004)}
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
								<label class="col-xs-4 control-label">Логин для API</label>
								<div class="col-xs-8">
									<input name="payment_service[user_name]" type="text" class="form-control" 
									value="{$payment_service.user_name}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Пароль для API</label>
								<div class="col-xs-8">
									<input name="payment_service[password]" type="password" class="form-control" 
									value="{$payment_service.password}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Адрес, на который надо перенаправить пользователя в случае успешной оплаты</label>
								<div class="col-xs-8">
									<input name="payment_service[return_url]" type="text" class="form-control" 
									value="{$payment_service.return_url}" >
								</div>
							</div>
							
							<div class="form-group">
								<div class="catalog-page-header" style="padding-bottom:15px; padding-top:15px">
									URL для доступа к методам REST
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-xs-4 control-label">Регистрация заказа</label>
								<div class="col-xs-8">
									<div class="input-group">
										{call name='http_method' http_method='register_url_method'}
										<input name="payment_service[register_url]" type="text" class="form-control" 
										value="{$payment_service.register_url}" 
										validate="non-empty"
										>
									</div>
								</div>
								
								
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Получение статуса заказа</label>
								<div class="col-xs-8">
									<div class="input-group">
										{call name='http_method' http_method='status_url_method'}
										<input name="payment_service[status_url]" type="text" class="form-control" 
										value="{$payment_service.status_url}" 
										validate="non-empty"
										>
									</div>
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
							
							<div name="autopay" {if !$payment_service.autopay}style="display:none"{/if}>

							<div class="form-group" >
								<label class="col-xs-4 control-label">Версия связок для автоплатежей</label>
								<div class="col-xs-2">
									<select name="payment_service[bindings_version]" class="form-control" >
										<option value="1" {if $payment_service.bindings_version == 1 || !$payment_service.bindings_version}selected{/if} >V1</option>
										<option value="2" {if $payment_service.bindings_version == 2}selected{/if}>V2</option>
									</select>
								</div>
							</div>
								
							<div class="form-group" >
								<label class="col-xs-4 control-label">Запрос списка связок</label>
								<div class="col-xs-8">
									<div class="input-group">
										{call name='http_method' http_method='bindings_url_method'}
										<input name="payment_service[bindings_url]" type="text" class="form-control" 
										value="{$payment_service.bindings_url}" 
										>
									</div>
								</div>
							</div>
														
							<div class="form-group" >
								<label class="col-xs-4 control-label">Проведение платежа по связке</label>
								<div class="col-xs-8">
									<div class="input-group">
										{call name='http_method' http_method='autopay_url_method'}
										<input name="payment_service[autopay_url]" type="text" class="form-control" 
										value="{$payment_service.autopay_url}" 
										>
									</div>
								</div>
							</div>

							<div class="form-group" >
								<label class="col-xs-4 control-label">Запрос деактивации связки</label>
								<div class="col-xs-8">
									<div class="input-group">
										{call name='http_method' http_method='unbind_url_method'}
										<input name="payment_service[unbind_url]" type="text" class="form-control" 
										value="{$payment_service.unbind_url}" 
										>
									</div>
								</div>
							</div>

							<div class="form-group" >
								<label class="col-xs-4 control-label">Запрос возврата средств</label>
								<div class="col-xs-8">
									<div class="input-group">
										{call name='http_method' http_method='refund_url_method'}
										<input name="payment_service[refund_url]" type="text" class="form-control" 
										value="{$payment_service.refund_url}" 
										>
									</div>
								</div>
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
								<label class="col-xs-4 control-label">Версия ФФД</label>
								<div class="col-xs-8">
									<select name="payment_service[ffd_version]" class="form-control">
										<option value="1.05" {if $payment_service.ffd_version == '1.05'}selected{/if}>1.05</option>
										<option value="1.0" {if $payment_service.ffd_version == '1.0'}selected{/if}>1.0</option>
									</select>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-xs-4 control-label">Ставка НДС</label>
								<div class="col-xs-8">
									<select name="payment_service[tax_type]" class="form-control">
										<option value="0" {if $payment_service.tax_type == '0'}selected{/if}>Без НДС</option>
										<option value="1" {if $payment_service.tax_type == '1'}selected{/if}>НДС по ставке 0%</option>
										<option value="2" {if $payment_service.tax_type == '2'}selected{/if}>НДС по ставке 10%</option>
										<option value="4" {if $payment_service.tax_type == '4'}selected{/if}>НДС чека по расчетной ставке 10/110</option>
										<option value="6" {if $payment_service.tax_type == '6'}selected{/if}>НДС чека по ставке 20%</option>
										<option value="7" {if $payment_service.tax_type == '7'}selected{/if}>НДС чека по расчетной ставке 20/120</option>
										<option value="8" {if $payment_service.tax_type == '8'}selected{/if}>НДС по ставке 5%</option>
										<option value="9" {if $payment_service.tax_type == '9'}selected{/if}>НДС чека по расчетной ставке 5/105</option>
										<option value="10" {if $payment_service.tax_type == '10'}selected{/if}>НДС по ставке 7%</option>
										<option value="11" {if $payment_service.tax_type == '11'}selected{/if}>НДС чека по расчетной ставке 7/107</option>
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
                                <input name="btn_use_template" type="button" class="btn btn-link" value="Использовать шаблон">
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
