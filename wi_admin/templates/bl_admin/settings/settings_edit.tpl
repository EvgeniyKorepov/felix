{extends file='bl_admin/settings/settings_edit_template.tpl'}

{block name=settings_edit_ctl}bl_admin_settings_edit{/block}

{block name=settings_edit_title}
	{if $settings.name == 'web_interface'}
		Настройки веб-интерфейса администратора
	{else if $settings.name == 'ext_auth'}
		Дополнительная аутентификация
	{/if}
{/block}

{block name=settings_edit_fields}
	{if $settings.name == 'web_interface'}
	<div class="row">
		<div class="col-xs-12">
			<div class="form-group">
				<label class="col-xs-4 control-label">Название</label>
				<div class="col-xs-7">
					<input class="form-control" name="settings[data][name]" value="{$settings.data.name}" readonly>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Заголовок окна браузера</label>
				<div class="col-xs-7">
					<input class="form-control" name="settings[data][title]" value="{$settings.data.title}" >
				</div>
			</div>
		</div>
	</div>

	{else if $settings.name == 'ext_auth'}

	<div class="row">
		<div class="col-xs-12">
			<div class="form-group">
				<label class="col-xs-4 control-label">Название</label>
				<div class="col-xs-7">
					<input class="form-control" name="settings[data][name]" value="{$settings.data.name}" readonly>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Шлюз для отправки СМС</label>
				<div class="col-xs-7">
					<select class="form-control" name="settings[data][gateway]">
						<option value="">по умолчанию</option>
						{foreach $gateway as $id => $g}
							<option value="{$id}" {if $settings.data.gateway == $id}selected{/if}>{$g}</option>
						{/foreach}
					</select>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Шаблон номера телефона</label>
				<div class="col-xs-7">
					<input class="form-control" name="settings[data][number_format]" value="{$settings.data.number_format}" >
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Шаблон PIN-кода</label>
				<div class="col-xs-7">
					<input class="form-control" name="settings[data][code_format]" value="{$settings.data.code_format}" >
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Время действия PIN-кода [сек]</label>
				<div class="col-xs-7">
					<input class="form-control" name="settings[data][code_live_time]" value="{$settings.data.code_live_time}" >
				</div>
			</div>
		</div>
	</div>


	{/if}
{/block}