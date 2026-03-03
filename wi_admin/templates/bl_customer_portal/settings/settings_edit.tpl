{extends file='bl_admin/settings/settings_edit_template.tpl'}

{block name=settings_edit_title}
	{if $settings.name == 'profile'}
		{if $settings.id == 0}
		Добавление профиля
		{else}
		Редактирование профиля &laquo;{$settings.data.name}&raquo;
		{/if}
	{else if $settings.name == 'common'}
		{if $settings.id == '1'}
		Форма входа в ЛК
		{else if $settings.id == '2'}
		Блокировка при переборе паролей
		{/if}
	{/if}
{/block}

{if $settings.name == 'profile'}
{block name=settings_edit_ctl}bl_customer_portal_settings_edit{/block}
{/if}

{block name=settings_edit_fields}
	{if $settings.name == 'profile'}

		{function name=priv_tree}
			{if $priv}
				{$root_node= !empty($priv['.'])}
				{if !$root_node}<ul>{/if}
				{if $parent_id == '.'}{$parent_id= ''}{/if}
				{foreach $priv as $id => $s}
					{if $id == '.'}{$id= ''}{/if}
					{$id= "`$parent_id`.`$id`"}
					<li id="{$id}" data-id="{$id}" data-position="{$s.position}"
					class="{if $s.group}folder{/if}{if $s.available} selected{/if}">
					{if $s.settings}{$s.name}<i class="fa fa-gear" {if $s.settings}settings="{$s.settings}" menu_id="{$id}"{/if}></i>{else}{$s.name}{/if}
					
						{if $s.group}
							{call name=priv_tree priv=$s.group parent_id=$id}
						{/if}
					</li>
				{/foreach}
				{if !$root_node}</ul>{/if}
			{/if}
		{/function}


		<div class="row">
			<div class="col-xs-12">

				<ul name="settings_tablist" class="nav nav-tabs">
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_common]">Настройки профиля</a></li>
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_web]">Веб-интерфейс</a></li>
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_app]">Мобильное приложение</a></li>
				</ul>
	
				<div class="tab-content tab-content-frame">		
					<div class="tab-pane" name="tab_common">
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
										<input class="form-control" name="settings[data][name]" value="{$settings.data.name|escape}" >
									</div>
								</div>
								<div class="form-group">
									<label class="col-xs-4 control-label">Ссылка на Личный кабинет</label>
									<div class="col-xs-7">
										<input class="form-control" name="settings[data][link]" value="{$settings.data.link|escape}" >
									</div>
								</div>
								<div class="form-group">
									<label class="col-xs-4 control-label">Логин &quot;по умолчанию&quot;</label>
									<div class="col-xs-7">
										<input class="form-control" name="settings[data][login_format]" value="{$settings.data.login_format|escape}" >
									</div>
								</div>
								<div class="form-group">
									<label class="col-xs-4 control-label">Пароль &quot;по умолчанию&quot;</label>
									<div class="col-xs-7">
										<input class="form-control" name="settings[data][password_format]" value="{$settings.data.password_format|escape}" >
									</div>
								</div>

							</div>
						</div>
						
						{*block name=settings_edit_cb*}
						<div class="row">
							<div class="col-xs-12">
								{if $priv_2.options.active}
								<div class="form-group">
									<label class="col-xs-4 control-label"></label>
									<div class="col-xs-6">
										<div class="checkbox">
											<label>
												<input name="settings[data][active]" 
												type="checkbox" value="1" {if $settings.data.active}checked="checked"{/if}>Профиль используется
											</label>
										</div>
									</div>
								</div>
								{/if}
								{if $priv_2.options.default}
								<div class="form-group">
									<label class="col-xs-4 control-label"></label>
									<div class="col-xs-6">
										<div class="checkbox">
											<label>
												<input name="settings[data][default]" 
												type="checkbox" value="1" {if $settings.data.default}checked="checked"{/if}>Профиль &quot;по умолчанию&quot;
											</label>
										</div>
									</div>
								</div>
								{/if}
							</div>
						</div>
						{*/block*}


					</div>

					<div class="tab-pane" name="tab_web">		
							<div class="row">
									<div class="col-xs-12">
										<input type="hidden" name="profile_web_priv" value="" >
										<div name="tree_web_priv">
											<ul id="treeData" style="display:none;">
												{call name=priv_tree priv=$profile_web_priv parent_id=''}
											</ul>
										</div>
									</div>
							</div>
					</div>
					<div class="tab-pane" name="tab_app">		
							<div class="row">
									<div class="col-xs-12">
										<input type="hidden" name="profile_app_priv" value="" >
										<div name="tree_app_priv">
											<ul id="treeData" style="display:none;">
												{call name=priv_tree priv=$profile_app_priv parent_id=''}
											</ul>
										</div>
									</div>
							</div>
					</div>

				</div>

			</div>
		</div>


	{/if}


	{if $settings.name == 'common'}

	<input name="settings[data][name]" type="hidden" value="{$settings.data.name}">
	<input name="settings[data][active]" type="hidden" value="1">

		{if $settings.id == '1'}		
		<div class="row">
			<div class="col-xs-12">
				<div class="form-group">
					<label class="col-xs-1 control-label"></label>
					<div class="col-xs-11">
						<div class="checkbox">
							<label>
								<input name="settings[data][login_substitution]" type="hidden" value="0">
								<input name="settings[data][login_substitution]" 
								type="checkbox" value="1" {if $settings.data.login_substitution}checked="checked"{/if}>Подставлять логин на основании IP-адреса абонента при входе в ЛК
							</label>
						</div>
					</div>
				</div>
				
			</div>
		</div>
		{else if $settings.id == '2'}
		<div class="row">
			<div class="col-xs-12">
				
				<div class="form-group">
					<label class="col-xs-1 control-label"></label>
					<div class="col-xs-11">
						<div class="checkbox">
							<label>
								<input name="settings[data][brute_force_block]" type="hidden" value="0">
								<input name="settings[data][brute_force_block]" 
								type="checkbox" value="1" {if $settings.data.brute_force_block}checked="checked"{/if}>Выполнять блокировку IP при переборе паролей
							</label>
						</div>
					</div>
				</div>

			</div>
		</div>
		{/if}
	{/if}

{/block}

{block name=settings_edit_cb}{/block}