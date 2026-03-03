{if !$payment_service}{$payment_service=[]}{/if}
<div class="window" ctl="pm_osmp_module_edit_form">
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
										{$selected= $payment_service.payment_type_id == $p.id || ($payment_service.payment_type_id == '' && $p.id == 1001)}
										<option value="{$p.id}" {if $selected}selected{/if}
										>{$p.name}</option>
									{/foreach}
										<option value="" disabled></option>
										{$selected= $payment_service.payment_type_id == '0'}
										<option value="0" {if $selected}selected{/if}>Вычисляемое значение</option>
									</select>
								</div>
							</div>
							<div name="payment_type_calc" class="form-group" {if $payment_service.payment_type_id != '0'}style="display:none"{/if}>
								<label class="col-xs-12">Вычисляемое значение</label>
								<div class="col-xs-12">
									<textarea rows="3" name="payment_service[payment_type_calc]" class="form-control">{$payment_service.payment_type_calc|escape}</textarea>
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
											>http{if $s.protocol == 'https'}s{/if}://{$s.listen}{if !$listen[1]}:8000{/if}{if $s.info} - {$s.info}{/if}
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
                                <input name="payment_service[ignore_command_field]" type="hidden" value="">
                                <label class="col-xs-4 control-label"></label>
                                <div class="checkbox col-xs-8">
                                <label>                    	
                                    <input name="payment_service[ignore_command_field]" type="checkbox" value="1"
                                    {if $payment_service.ignore_command_field}checked{/if}
                                    >Игнорировать параметр &laquo;command&raquo; (всегда режим &laquo;pay&raquo;)
                                </label>
                                </div>
                            </div>
                            <div class="form-group">
                                <input name="payment_service[ignore_check_sum]" type="hidden" value="">
                                <label class="col-xs-4 control-label"></label>
                                <div class="checkbox col-xs-8">
                                <label>                    	
                                    <input name="payment_service[ignore_check_sum]" type="checkbox" value="1"
                                    {if $payment_service.ignore_check_sum}checked{/if}
                                    >Не выполнять проверку суммы в режиме &laquo;check&raquo;
                                </label>
                                </div>
                            </div>
                            <div class="form-group">
                                <input name="payment_service[no_comments]" type="hidden" value="">
                                <label class="col-xs-4 control-label"></label>
                                <div class="checkbox col-xs-8">
                                <label>                    	
                                    <input name="payment_service[no_comments]" type="checkbox" value="1"
                                    {if $payment_service.no_comments}checked{/if}
                                    >Отключить комментарии в ответах платежного модуля
                                </label>
                                </div>
                            </div>
                            <div class="form-group">
                                <input name="payment_service[xml_encoding_attribute]" type="hidden" value="">
                                <label class="col-xs-4 control-label"></label>
                                <div class="checkbox col-xs-8">
                                <label>                    	
                                    <input name="payment_service[xml_encoding_attribute]" type="checkbox" value="1"
                                    {if $payment_service.xml_encoding_attribute}checked{/if}
                                    >Добавлять кодировку ( UTF-8 ) в тег &laquo;xml&raquo;
                                </label>
                                </div>
                            </div>
                            <div class="form-group">
                                <input name="payment_service[default_personal_account_num]" type="hidden" value="">
                                <label class="col-xs-4 control-label"></label>
                                <div class="checkbox col-xs-8">
                                <label>                    	
                                    <input name="default_personal_account_num" type="checkbox" value="1"
                                    {if $payment_service.default_personal_account_num != ''}checked{/if}
                                    >Зачислять &quot;нераспознанные&quot; платежи
                                </label>
                                </div>
                            </div>
                            <div class="form-group" {if $payment_service.default_personal_account_num == ''}style="display:none"{/if}>
                                <label class="col-xs-4 control-label"></label>
                                <label class="col-xs-3 control-label">на Лицевой счет</label>
                                <div class="col-xs-5">
									<input name="payment_service[default_personal_account_num]" type="text" class="form-control" 
									value="{$payment_service.default_personal_account_num|escape}"
									>
                                </div>
                            </div>
							<div class="form-group">
								<div class="catalog-page-header" style="padding-bottom:15px; padding-top:15px">
									Дополнительные поля
								</div>
							</div>
							<div class="form-group" >
								<div class="col-xs-12" name="field_table" >
									{include file="pm_osmp/config/field_table.tpl"}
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
