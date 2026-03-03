{if !$attribute}{$attribute=[]}{/if}
<div class="window" ctl="agent_radius_attribute_edit_form">
	<div class="modal-dialog modal-md3">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					{if $service == 'service_dhcp'}
						{if $attribute}
							{if $ag_name == 'auth'}
							Редактирование условия
							{else}
							Редактирование DHCP атрибута
							{/if}
						{else}
							{if $ag_name == 'auth'}
							Новое условие
							{else}
							Добавление DHCP атрибута
							{/if}
						{/if}
					{else}
						{if $attribute}
							{if $ag_name == 'ext_auth'}
							Редактирование условия
							{else}
							Редактирование RADIUS атрибута
							{/if}
						{else}
							{if $ag_name == 'ext_auth'}
							Новое условие
							{else}
							Добавление RADIUS атрибута
							{/if}
						{/if}
					{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner-lrt2">		
						<div class="col-sm-12">

{if ($service == 'service_dhcp' && $ag_name == 'auth') || ($service == 'service_inet' && $ag_name == 'ext_auth')}
							
							<div class="form-group">
								<label class="col-xs-2 control-label">Выражение для поиска</label>
								<div class="col-xs-10">
									<textarea rows="3" name="attribute[name]" class="form-control">{$attribute.name}</textarea>
									<a name="add_var" class="btn-link dropdown-toggle" style="display: block;margin-top: 20px;" data-toggle="dropdown">
									<i class="fa fa-plus fa-green"></i>Параметр</a>

									</ul>
								</div>
							</div>
							
							<div class="form-group" style="margin-top:30px">
								<label class="col-xs-2 control-label">Значение индекса</label>
								<div class="col-xs-10">
									<textarea rows="2" name="attribute[value]" class="form-control">{$attribute.value}</textarea>
									<a name="add_var" class="btn-link dropdown-toggle" style="display: block;margin-top: 20px;" data-toggle="dropdown">
									<i class="fa fa-plus fa-green"></i>Параметр</a>

									</ul>
								</div>
							</div>
{else}
							
							<div class="form-group">
								<label class="col-xs-2 control-label">Имя</label>
								<div class="col-xs-10">
									<input name="attribute[name]" type="text" class="form-control"
                                    value="{$attribute.name}"
                                    validate="non-empty"
									>
								</div>
							</div>

							<div class="form-group">
								<label class="col-xs-2 control-label">Значение</label>
								<div class="col-xs-10">
									<textarea rows="3" name="attribute[value]" class="form-control">{$attribute.value}</textarea>
									<a name="add_var" class="btn-link dropdown-toggle" style="display: block;margin-top: 20px;" data-toggle="dropdown">
									<i class="fa fa-plus fa-green"></i>Параметр</a>

									<ul class="dropdown-menu dropdown-menu-left">
{if $service == 'service_inet'}
										{literal}
										<li name="parameter" value="{$login}"><a><b>{$login}</b> - Логин</a></li>
										<li name="parameter" value="{$password}"><a><b>{$password}</b> - Пароль</a></li>
										<li class="divider"></li> 
										<li name="parameter" value="{$ppp_ip}"><a><b>{$ppp_ip}</b> - IP-адрес</a></li>
										<li name="parameter" value="{$real_ip}"><a><b>{$real_ip}</b> - IP-адрес из поля &quot;Внешний IP-адрес&quot;</a></li>
										<li name="parameter" value="{$rate_in}"><a><b>{$rate_in}</b> - Ограничение входящей скорости (к абоненту)</a></li>
										<li name="parameter" value="{$rate_out}"><a><b>{$rate_out}</b> - Ограничение исходящей скорости (от абонента)</a></li>
										<li class="divider"></li> 
										<li name="parameter" value="{$old_rate_in}"><a><b>{$old_rate_in}</b> - Ограничение входящей скорости (к абоненту) текущей сессии</a></li>
										<li name="parameter" value="{$old_rate_out}"><a><b>{$old_rate_out}</b> - Ограничение исходящей скорости (от абонента) текущей сессии</a></li>
										<li name="parameter" value="{$framed_ip}"><a><b>{$framed_ip}</b> - IP-адрес текущей сессии</a></li>
										<li name="parameter" value="{$user_name}"><a><b>{$user_name}</b> - User-Name (имя пользователя) текущей сессии</a></li>
										<li name="parameter" value="{$acct_session_id}"><a><b>{$acct_session_id}</b> - Идентификатор текущей сессии</a></li>
										
										
										
										{/literal}
{else if $service == 'service_phone'}
										{literal}
										<li name="parameter" value="{$phone_number}"><a><b>{$phone_number}</b> - Номер телефона абонента</a></li>
										<li name="parameter" value="{$password}"><a><b>{$password}</b> - Пароль</a></li>
										<li class="divider"></li> 
										<li name="parameter" value="{$session_timeout}"><a><b>{$session_timeout}</b> - Максимальное время разговора (в секундах)</a></li>
										<li name="parameter" value="{$lines_limit}"><a><b>{$lines_limit}</b> - Ограничение на число линий (на один номер)</a></li>
										<li name="parameter" value="{$ivr_message}"><a><b>{$ivr_message}</b> - Код сообщения IVR</a></li>
										{/literal}
{else if $service == 'service_dhcp'}
										{literal}
										<li name="parameter" value="{$ip}"><a><b>{$ip}</b> - IP-адрес</a></li>
										<li name="parameter" value="{$real_ip}"><a><b>{$real_ip}</b> - IP-адрес из поля &quot;Внешний IP-адрес&quot;</a></li>
										<li name="parameter" value="{$gateway}"><a><b>{$gateway}</b> - IP-адрес шлюза</a></li>
										<li name="parameter" value="{$netmask}"><a><b>{$netmask}</b> - Маска подсети</a></li>
										{/literal}

{/if}
									</ul>
								</div>
							</div>
{/if}
							<div class="form-group" style="margin-top:30px">
								<label class="col-xs-2 control-label">Комментарий</label>
								<div class="col-xs-10">
									<input name="attribute[comment]" type="text" class="form-control"
                                    value="{$attribute.comment|escape}"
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
								<a name="btn_delete" style="margin-left:0;" class="btn btn-link btn-delete {if !$attribute}disabled{/if}" confirm="{if ($service == 'service_dhcp' && $ag_name == 'auth') || ($service == 'service_inet' && $ag_name == 'ext_auth')}Вы действительно хотите удалить данное условие ?{else}Вы действительно хотите удалить данный RADIUS атрибут ?{/if}" class="btn btn-link btn-delete"><i class="fa fa-remove"></i>Удалить</a>             
                            </div>
							<div class="pull-left panel-std-btn hidden-sm" style="width:50px">&nbsp;</div>
							<div class="pull-left panel-std-btn">
								<a name="btn_move_down" type="button" class="btn btn-link {if !$attribute}hidden{/if}"><i class="fa fa-caret-down" style="margin-right: 8px"></i>Вниз</a>
								<a name="btn_move_up" type="button" class="btn btn-link {if !$attribute}hidden{/if}"><i class="fa fa-caret-up" style="margin-right: 8px"></i>Вверх</a>
							</div>
							<div class="pull-left panel-std-btn hidden-sm" style="width:50px">&nbsp;</div>
							<div class="pull-left panel-std-btn">
								<a name="btn_copy" type="button" class="btn btn-link {if !$attribute}hidden{/if}" confirm="Вы действительно хотите добавить копию данного элемента ?"><i class="fa fa-copy" style="margin-right: 8px"></i>Добавить копию</a>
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
