{if !$sms_gateway}{$sms_gateway=[]}{/if}
<div class="window" ctl="notifier_sms_gateway_form">
	<div class="modal-dialog modal-md3">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
				<input name="sms_gateway[connect_timeout]" type="hidden" value="{$sms_gateway.connect_timeout}" />
				<input name="sms_gateway[recv_timeout]" type="hidden" value="{$sms_gateway.recv_timeout}" />
				<input name="sms_gateway[send_timeout]" type="hidden" value="{$sms_gateway.send_timeout}" />
				<input name="sms_gateway[recv_limit]" type="hidden" value="{$sms_gateway.recv_limit}" />
				
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Параметры шлюза для рассылки SMS уведомлений
					</h4>
				</div>
	
				<div class="modal-body form-horizontal form-inner" >

					<div class="row">
						
						<div class="col-md-6 col-sm-12">
					
							<div class="form-group">
								<label class="col-xs-4 control-label">Название шлюза</label>
								<div class="col-xs-8">
									<input name="sms_gateway[name]" type="text" class="form-control" value="{$sms_gateway.name|escape}"
									validate="non-empty" >
								</div>
							</div>
					
							<div class="form-group">
								<label class="col-xs-4 control-label">Описание</label>
								<div class="col-xs-8">
									<input name="sms_gateway[info]" type="text" class="form-control" value="{$sms_gateway.info|escape}"
									>
								</div>
							</div>
							
						</div>
						<div class="col-md-6 col-sm-12">
							
							<div class="form-group">
								<label class="col-xs-4 control-label">Протокол</label>
								<div class="col-xs-8">
									<select class="form-control">
                                    	<option>HTTP/S</option>
									</select>
								</div>
							</div>
					
							<div class="form-group">
								<label class="col-xs-4 control-label">HTTP метод</label>
								<div class="col-xs-8">
									<select name="sms_gateway[http_method]" class="form-control">
                                    	<option value="get" {if $sms_gateway.http_method == 'get'}selected{/if}>GET</option>
                                        <option value="post" {if $sms_gateway.http_method == 'post'}selected{/if}>POST</option>
                                    </select>
								</div>
							</div>
							
						</div>
						
						<div class="col-xs-12">
							<div class="form-group" >
								<label class="col-xs-2 control-label" >URL запроса</label>
								<div class="col-xs-10" >
									<textarea name="sms_gateway[url]" type="text"
									class="form-control">{$sms_gateway.url|escape}</textarea>
								</div>
							</div>
						</div>
						
						<div class="col-xs-12">
							<div class="form-group">
								<label class="col-xs-2 control-label">HTTP заголовки</label>
								<div class="col-xs-4">
									<select name="sms_gateway[http_headers_mode]" class="form-control">
                                    	<option value="default" {if $sms_gateway.http_headers_mode == '' || $sms_gateway.http_headers_mode == 'default'}selected{/if}>По умолчанию</option>
										<option value="append" {if $sms_gateway.http_headers_mode == 'append'}selected{/if}>Добавить к заголовкам "по умолчанию"</option>
										<option value="replace" {if $sms_gateway.http_headers_mode == 'replace'}selected{/if}>Заменить все заголовки "по умолчанию"</option>
                                    </select>
								</div>
							</div>
						</div>
						
						<div name="http_headers" class="col-xs-12" style="margin-bottom: 30px;{if $sms_gateway.http_headers_mode != 'append' && $sms_gateway.http_headers_mode != 'replace'}display:none{/if}">
							<div class="form-group">
								<label class="col-xs-2 control-label" ></label>
								<div class="col-xs-10" name="http_header_table" >
									{include file="notifier/config/http_header_table.tpl"}
								</div>
							</div>
						</div>

						<div name="post_params" class="col-xs-12" style="margin-bottom: 30px;{if $sms_gateway.http_method != 'post'}display:none{/if}">
							
							<div class="form-group">
								<label class="col-xs-2 control-label">Формат передачи</label>
								<div class="col-xs-4">
									<select name="sms_gateway[content_type]" class="form-control">
										{foreach [	'application/x-www-form-urlencoded',
													'application/json',
													'application/xml',
													'text/xml',
													'multipart/form-data'
										] as $content_type}					
										<option value="{$content_type}"
												{if $sms_gateway.content_type == $content_type}selected{/if}
												>{$content_type}</option>
										{/foreach}
									</select>
								</div>
							</div>
							
							<div class="form-group"
								 content_type="application/x-www-form-urlencoded"
								 content_type2="multipart/form-data"
								 {if $sms_gateway.content_type != 'application/x-www-form-urlencoded' &&
								 	$sms_gateway.content_type != 'multipart/form-data' &&
								 	$sms_gateway.content_type != ''
								 }style="display:none"{/if}
								 >
								<label class="col-xs-2 control-label" >Параметры POST</label>
								<div class="col-xs-10" name="post_param_table" >
									{include file="notifier/config/post_param_table.tpl"}
								</div>
							</div>
							<div class="form-group"
								 content_type="application/json"
								 {if $sms_gateway.content_type != 'application/json'}style="display:none"{/if}
								 >
								<label class="col-xs-2 control-label" >JSON</label>
								<div class="col-xs-10" name="post_param_json" >
									<textarea name="sms_gateway[post_json]" type="text"
									class="form-control">{$sms_gateway.post_json|escape}</textarea>
									<div style="padding-top:3px">
										{literal}* Вставка переменной: <b>{{$variable}}</b>{/literal}
									</div>
								</div>
							</div>
							<div class="form-group"
								 content_type="application/xml"
								 content_type2="text/xml"
								 {if $sms_gateway.content_type != 'application/xml' &&
								 	$sms_gateway.content_type != 'text/xml'
								 }style="display:none"{/if}
								 >
								<label class="col-xs-2 control-label" >XML</label>
								<div class="col-xs-10" name="post_param_xml" >
									<textarea name="sms_gateway[post_xml]" type="text"
									class="form-control">{$sms_gateway.post_xml|escape}</textarea>
									<div style="padding-top:3px">
										{literal}* Вставка переменной: <b>{{$variable}}</b>{/literal}
									</div>
								</div>
							</div>
						</div>
						
						<div class="col-xs-12" style="margin-bottom: 30px;">
							<div class="form-group" >
								<label class="col-xs-2 control-label" >Переменные</label>
								<div class="col-xs-10" name="url_param_table" >
									{include file="notifier/config/url_param_table.tpl"}
								</div>								
							</div>
						</div>
						
						<div class="col-xs-12">
							<div class="form-group">
								<label class="col-xs-2 control-label">Проверка ответа шлюза</label>
								<div class="col-xs-4">
									<select name="sms_gateway[check_send]" class="form-control">
                                    	<option value="0" {if $sms_gateway.check_send == '' || $sms_gateway.check_send == '0'}selected{/if}>Не выполнять</option>
										<option value="1" {if $sms_gateway.check_send == '1'}selected{/if}>Выполнять</option>
                                    </select>
								</div>
								
								<label class="col-xs-2 control-label">&nbsp;</label>
								<div class="checkbox col-xs-4 pull-right">
									<label>                    	
										<input name="sms_gateway[default]" type="hidden" value="0">
										<input name="sms_gateway[default]" type="checkbox" value="1" {if $sms_gateway.default}checked{/if}>
										Использовать как SMS шлюз &quot;по умолчанию&quot;
									</label>
								</div>
							</div>
						</div>
						
						<div name="check_send" class="col-md-6 col-sm-12" style="{if $sms_gateway.check_send != '1'}display:none{/if}">
					
							<div class="form-group">
								<label class="col-xs-4 control-label"><a style="margin-right:8px" title="Код состояния HTTP (целое трёхразрядное десятичное число), возвращаемый при успешной отправке сообщения на SMS-шлюз." class="form-tooltip"><i class="fa fa-info-circle"></i></a>OK-код HTTP</label>
								<div class="col-xs-8">
									<input name="sms_gateway[send_ok_http_code]" type="text" class="form-control" value="{$sms_gateway.send_ok_http_code}"
									validate="number"
									placeholder="не проверять">
								</div>
							</div>
					
							<div class="form-group">
								<label class="col-xs-4 control-label"><a style="margin-right:8px" title="Указанная подстрока должна содержаться в ответе SMS-шлюза при успешной отправке сообщения." class="form-tooltip"><i class="fa fa-info-circle"></i></a>OK-подстрока</label>
								<div class="col-xs-8">
									<input name="sms_gateway[send_ok_substring]" type="text" class="form-control" value="{$sms_gateway.send_ok_substring}"
									placeholder="не проверять">
								</div>
							</div>

							<div class="form-group">
								<label class="col-xs-4 control-label"><a style="margin-right:8px" title="Указанная подстрока НЕ должна содержаться в ответе SMS-шлюза при успешной отправке сообщения." class="form-tooltip"><i class="fa fa-info-circle"></i></a>FAIL-подстрока</label>
								<div class="col-xs-8">
									<input name="sms_gateway[send_fail_substring]" type="text" class="form-control" value="{$sms_gateway.send_fail_substring}"
									placeholder="не проверять">
								</div>
							</div>
							
						</div>
						

						
					</div>

					
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный шлюз для рассылки SMS уведомлений ?" class="btn btn-link btn-delete" value="Удалить"  {if !$sms_gateway}disabled{/if}/>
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
