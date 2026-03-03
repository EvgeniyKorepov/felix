{if !$payment_service}{$payment_service=[]}{/if}
<div class="window" ctl="pm_qiwi_kassa_module_edit_form">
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
										{$selected= $payment_service.payment_type_id == $p.id || (!$payment_service.payment_type_id && $p.id == 1009)}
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
								<label class="col-xs-4 control-label">Тип API</label>
								<div class="col-xs-8">
									<select name="payment_service[api_type]" class="form-control">
										<option value="1" {if $payment_service.api_type == '' || $payment_service.api_type == 1}selected{/if}>API для физических лиц</option>
										<option value="2" {if $payment_service.api_type == 2}selected{/if}>API для юридических лиц</option>
									</select>
								</div>
							</div>
							<div api_type="1" {if $payment_service.api_type != '' && $payment_service.api_type != 1}style="display:none"{/if}>
								<div class="form-group">
									<label class="col-xs-4 control-label">Секретный ключ</label>
									<div class="col-xs-8">
										<textarea name="payment_service[private_key]" class="form-control" 
										validate="non-empty" rows="6"
										>{$payment_service.private_key}</textarea>
									</div>
								</div>
							</div>
							<div api_type="2" {if $payment_service.api_type != 2}style="display:none"{/if}>
								<div class="form-group">
									<label class="col-xs-4 control-label">Site ID</label>
									<div class="col-xs-8">
										<input name="payment_service[site_id]" type="text" class="form-control" 
									value="{$payment_service.site_id|escape}" validate="non-empty">
									</div>
								</div>
								<div class="form-group">
									<label class="col-xs-4 control-label">Токен</label>
									<div class="col-xs-8">
										<input name="payment_service[api_key]" type="text" class="form-control" 
									value="{$payment_service.api_key|escape}" validate="non-empty">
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
