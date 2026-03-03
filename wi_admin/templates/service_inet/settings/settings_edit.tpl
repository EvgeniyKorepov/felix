{extends file='bl_admin/settings/settings_edit_template.tpl'}

{if !$settings}{$settings=[]}{/if}

{block name=settings_edit_title}
	{if $settings.name == 'service_inet_scheme'}
		{if $settings.id == 0}
		Добавление новой схемы подключения к услуге
		{else}
		Редактирование схемы подключения к услуге
		{/if}
	{else if $settings.name == 'service_inet_traffic_class'}
		{if $settings.id == 0}
		Добавление класса трафика
		{else}
		Редактирование класса трафика
		{/if}
	{/if}
{/block}

{block name=settings_edit_ctl}service_inet_settings_edit{/block}

{if $settings.name == 'service_inet_scheme'}
	{block name=settings_modal_dialog}modal-dialog modal-lg{/block}
	{block name=settings_edit_cb}{/block}
{/if}

{block name=settings_edit_fields}
	{if $settings.name == 'service_inet_scheme'}

	{$fields= [
		'ip' => 		['checkbox_label' => 'IP-адрес {$ip}'], 
		'ppp_ip' => 	['checkbox_label' => 'IP-адрес(PPP) {$ppp_ip}'], 
		'real_ip' => 	['checkbox_label' => 'Внешний IP-адрес {$real_ip}'], 
		'ippool_id' => 	['checkbox_label' => 'Пул IP-адресов {$ippool_id}'], 
		'mac' => 		['checkbox_label' => 'MAC адрес {$mac}'], 
		'mac_multi' => 	['checkbox_label' => 'Поддержка нескольких MAC для одного IP'], 
		'login' => 		['checkbox_label' => 'Логин {$login}', 'input_label' => 'Логин &quot;по умолчанию&quot;'], 
		'password' => 	['checkbox_label' => 'Пароль {$password}', 'input_label' => 'Пароль &quot;по умолчанию&quot;'],
		'comment' =>	['checkbox_label' => 'Комментарий {$comment}']
	]}

	<ul name="settings_tablist" class="nav nav-tabs">
		<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_common]">Настройки схемы</a></li>
		<li name="tab_autoconnect"><a data-toggle="tab" data-target="#{$win_id} [name=tab_autoconnect]">Автоматическая настройка подключения</a></li>
	</ul>

	<div class="tab-content">
		<div class="tab-pane" name="tab_common">
			<div class="row form-inner-lrt">
				<div class="col-xs-8">
					<div class="form-group">
						<label class="col-xs-4 control-label">ID</label>
						<div class="col-xs-3">
							<input class="form-control" name="settings[id]" value="{if $settings.id}{$settings.id}{/if}" disabled >
						</div>
					</div>
				</div>
				<div class="col-xs-4">
					<div class="catalog-page-header" style="padding-bottom:0">Параметры подключения к услуге</div>
				</div>

				<div class="col-xs-8">
					<div class="form-group">
						<label class="col-xs-4 control-label">Название</label>
						<div class="col-xs-7">
							<input class="form-control" name="settings[data][name]" value="{$settings.data.name}" >
						</div>
					</div>
					<div class="form-group">
						<label class="col-xs-4 control-label">Протокол(схема) подключения</label>
						<div class="col-xs-7">
							<select class="form-control" name="settings[data][protocol]">
								{foreach $protocol as $id => $p}
									<option value="{$id}"{if $id == $settings.data.protocol} selected{/if}
									>{$p.name}</option>
								{/foreach}
							</select>
						</div>
					</div>

					<div class="form-group">
						<label class="col-xs-4 control-label">Агент авторизации</label>
						<div class="col-xs-7">
							<select class="form-control" name="settings[data][agent_id]">
								{foreach $agent as $id => $a}
								{if $a.authorization}
									<option value="{$id}"{if $id == $settings.data.agent_id} selected{/if}
									fields="{' '|implode:$a.fields} comment"
									protocol="{' '|implode:$a.protocol}"
									>{$a.name}</option>
								{/if}
								{/foreach}
							</select>
						</div>
					</div>
					<div class="form-group">
						<label class="col-xs-4 control-label" style="padding-left: 0;">Формат представления параметров</label>
						<div class="col-xs-7">
							<input class="form-control" name="settings[data][format]" value="{$settings.data.format}" >
						</div>
					</div>

					<div protocol="ipoe" style="display:none">
						<div class="form-group" name="{$id}" >
							<label class="col-xs-4 control-label">Схема выдачи IP-адреса</label>
							<div class="col-xs-7">
								<select name="settings[data][dhcp]" class="form-control">
									<option value="">Ручная настройка IP-адреса</option>
									{foreach $dhcp as $id => $d}								
									<option value="{$id}"
										{if $id == $settings.data.dhcp}selected{/if}
										>{$d.name}</option>
									{/foreach}
								</select>
							</div>
						</div>
					</div>

					<div protocol="pppoe pptp l2tp" style="display:none">
					{foreach $fields as $id => $f}
						{if $f.input_label}
							{if $id == 'login' || $id == 'password'}
								<div class="form-group" name="{$id}">
									<label class="col-xs-4 control-label">{$f.input_label}</label>
									<div class="col-xs-7">
										<div class="input-group">
											<input name="settings[data][defaults][{$id}]" class="form-control" value="{$settings.data.defaults[$id]|escape}">
											<div class="input-group-btn dropdown">
												<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown">
												<i class="fa fa-code"></i> <span class="caret"></span>
												</button>	
												<ul class="dropdown-menu dropdown-menu-right">
													{literal}
													<li name="num_format" value="{rnd:8:n}"><a><b>{rnd:8:n}</b> - случайное число (8 цифр)</a></li>
													<li name="num_format" value="{rnd:8:ncC}"><a><b>{rnd:8:ncC}</b> - случайная строка, (8 символов)</a></li>
													<li name="num_format" value='{rnd:8:"s":"123ABCDEFG"}'><a><b>{rnd:8:&quot;s&quot;:&quot;123ABCDEFG&quot;}</b> - случайная строка, (8 символов из 123ABCDEFG)</a></li>
													<li name="num_format" value="{date:%Y}"><a><b>{date:%Y}</b> - текущий год (4 цифры)</a></li>
													<li name="num_format" value="{date:%y}"><a><b>{date:%y}</b> - текущий год (2 цифры)</a></li>
													<li name="num_format" value="{date:%d.%m.%Y}"><a><b>{date:%d.%m.%Y}</b> - текущая дата</a></li>
													{/literal}
													{if $id == 'login'}
														{literal}
														<li name="num_format" value="{$customer_portal_login}"><a><b>{$customer_portal_login}</b> - логин для доступа в Личный кабинет</a></li>
														<li name="num_format" value="{$customer_id}"><a><b>{$customer_id}</b> - ID абонента</a></li>
														{/literal}
													{else}
														{literal}
														<li name="num_format" value="{$customer_portal_password}"><a><b>{$customer_portal_password}</b> - пароль для доступа в Личный кабинет</a></li>
														{/literal}
													{/if}

												</ul>
											</div>
										</div>
									</div>								
								</div>
							{else}
							<div class="form-group" name="{$id}">
								<label class="col-xs-4 control-label">{$f.input_label}</label>
								<div class="col-xs-7">
									<input name="settings[data][defaults][{$id}]" class="form-control" value="{$settings.data.defaults[$id]|escape}">
								</div>
							</div>
							{/if}
						{/if}
					{/foreach}
					</div>

					<div class="form-group">
						<label class="col-xs-4 control-label">Описание схемы подключения</label>
						<div class="col-xs-7">
							<textarea class="form-control" rows="5" name="settings[data][description]"
							>{$settings.data.description|escape}</textarea>
						</div>
					</div>

					
					{if $priv_2.options.active}
					<div class="form-group" style="margin-top:30px">
						<label class="col-xs-4 control-label"></label>
						<div class="col-xs-6">
							<div class="checkbox">
								<label>
									<input name="settings[data][active]" 
									type="checkbox" value="1" {if $settings.data.active || !$settings.id}checked="checked"{/if}>Используется
								</label>
							</div>
						</div>
					</div>
					{else}
					<input name="settings[data][active]" type="hidden" value="{$settings.data.active}" >
					{/if}
					{if $priv_2.options.default}
					<div class="form-group">
						<label class="col-xs-4 control-label"></label>
						<div class="col-xs-6">
							<div class="checkbox">
								<label>
									<input name="settings[data][default]" 
									type="checkbox" value="1" {if $settings.data.default}checked="checked"{/if}>Значение &quot;по умолчанию&quot;
								</label>
							</div>
						</div>
					</div>
					{else}
					<input name="settings[data][default]" type="hidden" value="{$settings.data.default}" >
					{/if}
					

				</div>


				<div class="col-xs-4">
					{if $settings.data}
					{$agent_fields= $agent[$settings.data.agent_id].fields}
					{/if}
					<div class="form-group">					
						<div class="col-xs-12">
							<div class="panel panel-default form-control" style="height:auto;margin-bottom: 0;">
								<div class="panel-body" name="available_fields">

									{foreach $fields as $id => $f}								
										<div class="checkbox" name="{$id}"
										{if $agent_fields && !in_array($id, $agent_fields) && $id != 'comment'}style="display:none"{/if}
										>
											<label>
												<input name="settings[data][fields][]" 
												type="checkbox" value="{$id}"
												{if $settings.data.fields && in_array($id, $settings.data.fields)}checked="checked"{/if}
												>{$f.checkbox_label}
											</label>
										</div>
									{/foreach}

								</div>

							</div>
						</div>
					</div>

				</div>
				
				<div class="col-xs-4">
					<div class="catalog-section-header2">Автоматическая настройка подключения</div>
					
					<div class="form-group">					
						<div class="col-xs-12">
							<div class="panel panel-default form-control" style="height:auto;margin-bottom: 0;">
								<div class="panel-body">

										<div class="checkbox">
											<label>
												<input name="settings[data][autoconnect][]" type="checkbox" value="by_admin"
												{if $settings.data.autoconnect && in_array('by_admin', $settings.data.autoconnect)}checked="checked"{/if}>Автоматическая настройка оператором
											</label>
										</div>
										<div class="checkbox">
											<label>
												<input name="settings[data][autoconnect][]" type="checkbox" value="by_customer"
												{if $settings.data.autoconnect && in_array('by_customer', $settings.data.autoconnect)}checked="checked"{/if}>Автоматическая настройка из ЛК
											</label>
										</div>

								</div>

							</div>
						</div>
					</div>
				</div>
				
			</div>
			
			
		</div>
		
		
		<div class="tab-pane" name="tab_autoconnect">
			<div class="row form-inner-lrt">
				<div class="col-xs-8">
					<div class="form-group">					
						<div class="checkbox">
							<label>
								<input name="settings[data][autoconnect][]" type="checkbox" value="use_guest_session"
									   {if $settings.data.autoconnect && in_array('use_guest_session', $settings.data.autoconnect)}checked="checked"{/if}
									   >Заполнять параметры подключения по данным из гостевой сессии (RADIUS)
							</label>
						</div>
					</div>
					<div class="form-group" name="from_guest_session">
					{$auto_params_type= 'from_guest_session'}
					{$auto_params= $settings.data.from_guest_session}
					{include file="service_inet/settings/auto_param_table.tpl"}
					</div>
				</div>
			</div>
			<div class="row form-inner-lrt">
				<div class="col-xs-8">
					<div class="form-group">					
						<div class="checkbox">
							<label>
								<input name="settings[data][autoconnect][]" type="checkbox" value="use_guest_lease"
									   {if $settings.data.autoconnect && in_array('use_guest_lease', $settings.data.autoconnect)}checked="checked"{/if}
									   >Заполнять параметры подключения по данным гостевого доступа (DHCP)
							</label>
						</div>
					</div>
					<div class="form-group" name="from_guest_lease">
					{$auto_params_type= 'from_guest_lease'}
					{$auto_params= $settings.data.from_guest_lease}
					{include file="service_inet/settings/auto_param_table.tpl"}
					</div>

				</div>
			</div>
		</div>
		
	</div>




	{else if $settings.name == 'service_inet_traffic_class'}
		<div class="row">
			<div class="col-xs-12">
				<div class="form-group">
					<label class="col-xs-4 control-label">ID</label>
					<div class="col-xs-3">
						<input class="form-control" name="settings[id]" value="{if $settings.id}{$settings.id}{/if}" disabled >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Название</label>
					<div class="col-xs-7">
						<input class="form-control" name="settings[data][name]" value="{$settings.data.name}" >
					</div>
				</div>
			</div>
		</div>



	{/if}

{/block}