{extends file='bl_admin/settings/settings_edit_template.tpl'}

{block name=settings_edit_title}
	{if $settings.name == 'work_order_template'}	
		{if $settings.id == 0}
		Добавление шаблона заказ-наряда
		{else}
		Редактирование шаблона заказ-наряда
		{/if}
	{else if $settings.name == 'order_ad'}	
		{if $settings.id == 0}
		Добавление "Откуда узнали о нас"
		{else}
		Редактирование "Откуда узнали о нас"
		{/if}
	{/if}
{/block}



{block name=settings_edit_fields}	

	{if $settings.name == 'work_order_template'}	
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
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][name]" value="{$settings.data.name}" >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label"></label>
					<div class="col-xs-6">
						<div class="input-group">
						<label class="input-group-btn" name="file_btn"  >
							<span class="btn btn-primary">
								Файл шаблона &hellip;<input name="work_order_template" style="display: none;" type="file" accept=".docx">
							</span>
						</label>
						<input class="form-control" readonly type="text" name="filename">
						</div>
					</div>
				</div>
			</div>
		</div>



	{else if $settings.name == 'order_ad'}	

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
					<label class="col-xs-4 control-label">Название</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][name]" value="{$settings.data.name}" >
					</div>
				</div>
			</div>
		</div>


	{/if}

{/block}

{block name=ext_buttons}
	{if $settings.name == 'work_order_template'}	
	<div class="pull-left panel-std-btn">
		<input type="button" name="download_work_order_template" work_order_template_id="{$settings.id}" class="btn btn-link" value="Скачать файл шаблона заказ-наряда" {if !$settings.id}disabled{/if}>
	</div>
	{/if}
{/block}
