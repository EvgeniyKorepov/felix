{if !$tvip_config}{$tvip_config=[]}{/if}
<div class="window" ctl="service_tvip_module_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_tvip_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Редактирование параметров подключения к сервису TVIP
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
					<div class="row">		
						<div class="col-md-10 col-sm-12">
							<div class="form-group" >
								<label class="col-xs-6 control-label">ID</label>
								<div class="col-xs-6">
									<input type="text" class="form-control" readonly
									value="{if $index}{$index-0}{/if}"
									>
								</div>
							</div>

							<div class="form-group" >
								<label class="col-xs-6 control-label">Описание подключения</label>
								<div class="col-xs-6">
									<input name="tvip_config[name]" type="text" class="form-control"
									value="{$tvip_config.name|escape}"
									>
								</div>
							</div>

							<div class="form-group" >
								<label class="col-xs-6 control-label">API URL</label>
								<div class="col-xs-6">
									<input name="tvip_config[api_root]" type="text" class="form-control"
									value="{$tvip_config.api_root}"
									placeholder="https://my.tvip.media/api"
									>
								</div>
							</div>
							<div class="form-group" >
								<label class="col-xs-6 control-label">Логин (API)</label>
								<div class="col-xs-6">
									<input name="tvip_config[api_login]" type="text" class="form-control"
									value="{$tvip_config.api_login}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group" >
								<label class="col-xs-6 control-label">Пароль (API)</label>
								<div class="col-xs-6">
									<input name="tvip_config[api_password]" type="password" class="form-control"
									value="{$tvip_config.api_password}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group" >
								<label class="col-xs-6 control-label">ID провайдера</label>
								<div class="col-xs-6">
									<input name="tvip_config[provider]" type="text" class="form-control"
									value="{$tvip_config.provider}"
									validate="non-empty,positive,integer"
									>
								</div>
							</div>

							<div class="form-group" >
								<label class="col-xs-6 control-label">Шаблон логина для подписки</label>
								<div class="col-xs-6">
									<div class="input-group">
										<input name="tvip_config[login_format]" type="text" 
										class="form-control" value="{$tvip_config.login_format|escape}"
										placeholder="{literal}{rnd:6:n}{/literal}"
										>
										<div class="input-group-btn dropdown">
											<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown">
											<i class="fa fa-code"></i> <span class="caret"></span>
											</button>	
											<ul class="dropdown-menu dropdown-menu-right">
												{literal}
												<li name="num_format" value="{rnd:8:n}"><a><b>{rnd:8:n}</b> - случайное число (8 цифр)</a></li>
												<li name="num_format" value="{rnd:8:ncC}"><a><b>{rnd:8:ncC}</b> - случайная строка, (8 символов)</a></li>
												<li name="num_format" value="{date:%Y}"><a><b>{date:%Y}</b> - текущий год (4 цифры)</a></li>
												<li name="num_format" value="{date:%y}"><a><b>{date:%y}</b> - текущий год (2 цифры)</a></li>
												<li name="num_format" value="{date:%d.%m.%Y}"><a><b>{date:%d.%m.%Y}</b> - текущая дата</a></li>
												<li name="num_format" value="{$personal_account}"><a><b>{$personal_account}</b> - номер лицевого счета</a></li>
												<li name="num_format" value="{$customer_portal_login}"><a><b>{$customer_portal_login}</b> - логин для доступа в Личный кабинет</a></li>
												{/literal}
											</ul>
										</div>
									</div>
								</div>
							</div>
							<div class="form-group" >
								<label class="col-xs-6 control-label">Шаблон пароля для подписки</label>
								<div class="col-xs-6">
									<div class="input-group">
										<input name="tvip_config[password_format]" type="text" 
										class="form-control" value="{$tvip_config.password_format|escape}"
										placeholder="{literal}{rnd:6:n}{/literal}"
										>
										<div class="input-group-btn dropdown">
											<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown">
											<i class="fa fa-code"></i> <span class="caret"></span>
											</button>	
											<ul class="dropdown-menu dropdown-menu-right">
												{literal}
												<li name="num_format" value="{rnd:8:n}"><a><b>{rnd:8:n}</b> - случайное число (8 цифр)</a></li>
												<li name="num_format" value="{rnd:8:ncC}"><a><b>{rnd:8:ncC}</b> - случайная строка, (8 символов)</a></li>
												<li name="num_format" value="{date:%Y}"><a><b>{date:%Y}</b> - текущий год (4 цифры)</a></li>
												<li name="num_format" value="{date:%y}"><a><b>{date:%y}</b> - текущий год (2 цифры)</a></li>
												<li name="num_format" value="{date:%d.%m.%Y}"><a><b>{date:%d.%m.%Y}</b> - текущая дата</a></li>
												<li name="num_format" value="{$customer_portal_password}"><a><b>{$customer_portal_password}</b> - пароль для доступа в Личный кабинет</a></li>
												{/literal}
											</ul>
										</div>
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
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данное подключение к сервису TVIP ?" class="btn btn-link btn-delete" value="Удалить"  {if !$tvip_config}disabled{/if}/>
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
