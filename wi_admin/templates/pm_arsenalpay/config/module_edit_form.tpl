{if !$payment_service}{$payment_service=[]}{/if}
<div class="window" ctl="pm_arsenalpay_module_edit_form">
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
										{$selected= $payment_service.payment_type_id == $p.id || (!$payment_service.payment_type_id && $p.id == 1010)}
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
								<label class="col-xs-4 control-label">Виджет №</label>
								<div class="col-xs-8">
									<input name="payment_service[widget]" type="text" class="form-control" 
									value="{$payment_service.widget}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Секретный ключ для callback-уведомлений CallbackKey</label>
								<div class="col-xs-8">
									<input name="payment_service[callback_key]" type="text" class="form-control" 
									value="{$payment_service.callback_key}"
									validate="non-empty"
									>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-xs-4 control-label">Описание товарной позиции (для отправки фискальных онлайн чеков)</label>
								<div class="col-xs-8">
									<input name="payment_service[item_name]" type="text" class="form-control" 
									value="{$payment_service.item_name}" 
									placeholder="Услуги связи"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">EMail &laquo;по умолчанию&raquo; для отправки фискальных чеков</label>
								<div class="col-xs-8">
									<input name="payment_service[default_email]" type="text" class="form-control" 
									value="{$payment_service.default_email}"
									placeholder="info@example.net"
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
								<label class="col-xs-4 control-label">Контактная информация (отображается в ЛК абонента)</label>
								<div class="col-xs-8">
									<textarea name="payment_service[contact_info]" class="form-control" rows="6">{$payment_service.contact_info|escape}</textarea>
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
