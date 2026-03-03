{extends file='bl_admin/settings/settings_edit_template.tpl'}

{block name=settings_edit_ctl}bl_nms_settings_edit{/block}

{block name=settings_edit_title}
	{if $settings.name == 'notifier'}
		{if $settings.id == 0}
		Добавление адресата для уведомлений
		{else}
		Редактирование адресата для уведомлений
		{/if}
	{/if}
{/block}



{block name=settings_edit_fields}	
	{if $settings.name == 'notifier'}
		<div class="row">
			<div class="col-xs-12">
				<div class="form-group">
					<label class="col-xs-4 control-label">ID</label>
					<div class="col-xs-3">
						<input class="form-control" name="settings[id]" value="{if $settings.id}{$settings.id}{/if}" disabled >
						<input type="hidden" name="settings[data][id]" value="{$settings.data.id}">
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Название адресата</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][name]" value="{$settings.data.name}">
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Шлюз для рассылки уведомлений</label>
					<div class="col-xs-6">
						<input type="hidden" name="settings[data][delivery]" value="">
						<select class="form-control" name="settings[data][gateway]">
							<option></option>
							{foreach $gateway as $idt => $gt}
								<optgroup label="{$idt}">
								{foreach $gt as $id => $g}
									<option value="{$id}" delivery="{$idt}" {if $settings.data.gateway == $id}selected{/if}>{$g}</option>
								{/foreach}
								</optgroup>
							{/foreach}
						</select>
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Список номеров</label>
					<div class="col-xs-6">
						<textarea class="form-control" name="settings[data][numbers]">{$settings.data.numbers}</textarea>
					</div>
				</div>

			</div>
		</div>

	{/if}
{/block}

{*block name=ext_buttons}
{if $settings.id}
<div class="pull-left panel-std-btn">
	<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данного адресата для уведомлений ?" class="btn btn-link btn-delete" value="Удалить">
</div>
{/if}
{/block*}
