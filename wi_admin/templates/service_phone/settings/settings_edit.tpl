{extends file='bl_admin/settings/settings_edit_template.tpl'}

{block name=settings_edit_title}
	{if $settings.name == 'service_phone_scheme'}
		{if $settings.id == 0}
		Добавление новой схемы подключения к услуге
		{else}
		Редактирование схемы подключения к услуге
		{/if}
	{else if $settings.name == 'service_phone_traffic_class'}
		{if $settings.id == 0}
		Добавление класса трафика
		{else}
		Редактирование класса трафика
		{/if}
	{/if}
{/block}

{block name=settings_edit_ctl}service_phone_settings_edit{/block}

{block name=settings_edit_fields}
	{if $settings.name == 'service_phone_scheme'}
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
				<div class="form-group">
					<label class="col-xs-4 control-label">Формат представления</label>
					<div class="col-xs-7">
						<input class="form-control" name="settings[data][format]" value="{$settings.data.format}" >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Агент авторизации</label>
					<div class="col-xs-7">
						<select class="form-control" name="settings[data][agent_id]">
							{foreach $agent as $id => $a}
							{if $a.authorization}
								<option value="{$id}"{if $id == $settings.data.agent_id} selected{/if}
								fields="{' '|implode:$a.fields}"
								>{$a.name}</option>
							{/if}
							{/foreach}
						</select>
					</div>
				</div>
				{$agent_fields= $agent[$settings.data.agent_id].fields}
				<div class="form-group">
					<label class="col-xs-4 control-label">Параметры подключения к услуге</label>
					<div class="col-xs-7">
						<div class="panel panel-default form-control" style="height:auto;">
							<div class="panel-body" name="available_fields">

								{$fields= [
									'phone_number' => 	['checkbox_label' => 'Номер телефона {$phone_number}'], 
									'login' => 			['checkbox_label' => 'Логин {$login}', 'input_label' => 'Логин &quot;по умолчанию&quot;'], 
									'password' => 		['checkbox_label' => 'Пароль {$password}', 'input_label' => 'Пароль &quot;по умолчанию&quot;'],
									'lines_limit' => 		['checkbox_label' => 'Число телефонных линий {$lines_limit}', 'input_label' => 'Число телефонных линий']
								]}
								{foreach $fields as $id => $f}								
									<div class="checkbox" name="{$id}"
									{if $agent_fields && !in_array($id, $agent_fields)}style="display:none"{/if}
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

				<div name="field_defaults">
				{foreach $fields as $id => $f}
					{if $f.input_label}
					<div class="form-group" name="{$id}" {if $agent_fields && !in_array($id, $agent_fields)}style="display:none"{/if}>
						<label class="col-xs-4 control-label">{$f.input_label}</label>
						<div class="col-xs-7">
							<input name="settings[data][defaults][{$id}]" class="form-control" value="{$settings.data.defaults[$id]|escape}">
						</div>
					</div>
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


			</div>
		</div>

	{/if}

{/block}