{if !$email_gateway}{$email_gateway=[]}{/if}
<div class="window" ctl="notifier_email_gateway_form">
	<div class="modal-dialog modal-md2">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Параметры шлюза для рассылки Email уведомлений
					</h4>
				</div>
	
				<div class="modal-body form-horizontal form-inner" style="padding-bottom: 0">

					<div class="row">
						
						<div class="col-md-6 col-sm-12" style="margin-bottom: 30px;">
					
							<div class="form-group">
								<label class="col-xs-4 control-label">Название шлюза</label>
								<div class="col-xs-8">
									<input name="email_gateway[name]" type="text" class="form-control" value="{$email_gateway.name|escape}"
									validate="non-empty" >
								</div>
							</div>
					
							<div class="form-group">
								<label class="col-xs-4 control-label">Описание</label>
								<div class="col-xs-8">
									<input name="email_gateway[info]" type="text" class="form-control" value="{$email_gateway.info|escape}"
									>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-xs-4 control-label">Имя сервера : порт</label>
								<div class="col-xs-8">
									<div class="input-group">
										<input name="email_gateway[server]" type="text" class="form-control" 
											validate="non-empty"
											value="{$email_gateway.server|escape}">
										<span class="input-group-addon" style="padding:4px;font-weight: bold;background-color: transparent;border: none;">:</span>
										<input name="email_gateway[port]" type="text" class="form-control" 
											value="{$email_gateway.port|escape}"
											placeholder=""
											style="margin-right: -100px;"
											validate="min:1,max:65535">
									</div>									
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-xs-4 control-label">Email отправителя</label>
								<div class="col-xs-8">
									<input name="email_gateway[from]" type="text" class="form-control" value="{$email_gateway.from|escape}"
									validate="non-empty" >
								</div>
							</div>
							
						</div>
						<div class="col-md-6 col-sm-12" style="margin-bottom: 30px;">
							
							<div class="form-group">
								<label class="col-xs-4 control-label">Протокол</label>
								<div class="col-xs-8">
									<select class="form-control">
                                    	<option>SMTP/S</option>
									</select>
								</div>
							</div>
					
							<div class="form-group">
								<label class="col-xs-4 control-label">Защита соединения</label>
								<div class="col-xs-8">
									<select name="email_gateway[connection_security]" class="form-control">
										<option value="">Нет</option>
										<option value="starttls" {if $email_gateway.connection_security == 'starttls'}selected{/if}>STARTTLS</option>
										<option value="ssl_tls" {if $email_gateway.connection_security == 'ssl_tls'}selected{/if}>SSL/TLS</option>
                                    </select>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-xs-4 control-label">Аутентификация</label>
								<div class="col-xs-8">
									<select name="email_gateway[auth]" class="form-control">
										<option value="">Без аутентификации</option>
										<option value="username_password" {if $email_gateway.auth =='username_password'}selected{/if}>Логин / пароль</option>
                                    </select>
								</div>
							</div>
							
							<div class="form-group" auth="username_password">
								<label class="col-xs-4 control-label">Логин / пароль</label>
								<div class="col-xs-8">
									<div class="input-group">
										<input auth="username_password" name="email_gateway[username]" type="text" class="form-control" 
											value="{$email_gateway.username|escape}"
											validate="non-empty">
										<span class="input-group-addon" style="padding:4px;font-weight: bold;background-color: transparent;border: none;">/</span>
										<input auth="username_password" name="email_gateway[password]" type="password" class="form-control" 
											value="{$email_gateway.password|escape}"
											validate="non-empty">
									</div>									
								</div>
							</div>

						</div>

						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-xs-2 control-label"></label>
								<div class="checkbox col-md-5 col-xs-10">
									<label>                    	
										<input name="email_gateway[default]" type="hidden" value="0">
										<input name="email_gateway[default]" type="checkbox" value="1" {if $email_gateway.default}checked{/if}>
										Использовать как Email шлюз &quot;по умолчанию&quot;
									</label>
								</div>
								<div class="checkbox col-md-5 col-xs-10 col-md-offset-0 col-xs-offset-2">
									<label> 
										<input name="email_gateway[repeat_on_failure]" type="hidden" value="0">
										<input name="email_gateway[repeat_on_failure]" type="checkbox" value="1" {if $email_gateway.repeat_on_failure}checked{/if}>Повторять отправку Email при сбое
									</label>
                                </div>
							</div>
						</div>
						
						
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный шлюз для рассылки Email уведомлений ?" class="btn btn-link btn-delete" value="Удалить"  {if !$email_gateway}disabled{/if}/>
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
