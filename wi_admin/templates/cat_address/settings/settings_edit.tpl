{extends file='bl_admin/settings/settings_edit_template.tpl'}

{block name=settings_edit_title}
	{if $settings.name == 'address_type'}
		{if $settings.id == 0}
		Добавление типа адресов
		{else}
		Редактирование типа адресов
		{/if}
	{else if $settings.name == 'address_format'}
		{if $settings.id === 0}
		Добавление формата отображения адресов
		{else}
		Редактирование формата отображения адресов
		{/if}
	{/if}
{/block}

{block name=settings_edit_ctl}cat_address_settings_edit{/block}

{block name=settings_edit_fields}
	{if $settings.name == 'address_type'}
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
					<label class="col-xs-4 control-label">Сокращенное название</label>
					<div class="col-xs-7">
						<input class="form-control" name="settings[data][short_name]" value="{$settings.data.short_name}" >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label"></label>
					<div class="col-xs-6">
						<div class="checkbox">
							<label>
								<input name="settings[data][mountpoint]" 
								type="checkbox" value="1" {if $settings.data.mountpoint}checked="checked"{/if}>Точка монтажа оборудования
							</label>
						</div>
					</div>
				</div>
				<div class="form-group" number_format style="display: none">
					<label class="col-xs-4 control-label">Формат номера</label>
					<div class="col-xs-7">
						<input class="form-control" name="settings[data][number_format]" value="{$settings.data.number_format}" >
					</div>
				</div>
			</div>
		</div>
	{else if $settings.name == 'address_format'}
		<div class="row">
			<div class="col-xs-12">
				<div class="form-group">
					<label class="col-xs-12">Название</label>
					<div class="col-xs-12">
						<input class="form-control" name="settings[data][name]" value="{$settings.data.name}" >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-12 ">Формат отображения</label>
					<div class="col-xs-12">
						<textarea rows="10" class="form-control" name="settings[data][format]" >{$settings.data.format|escape}</textarea>
					</div>
				</div>
			</div>
		</div>
	{/if}
{/block}