{extends file='bl_admin/settings/settings_edit_template.tpl'}

{block name=settings_edit_title}
		{if $settings.id == 0}
		Добавление шаблона документа
		{else}
		Редактирование шаблона документа
		{/if}
{/block}

{block name=settings_edit_ctl}service_smotreshka_settings_edit{/block}

{block name=settings_edit_fields}	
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
							Файл шаблона &hellip;<input name="document_template" style="display: none;" type="file" accept=".docx, .csv">
						</span>
					</label>
					<input class="form-control" readonly type="text" name="filename">
					</div>
				</div>
			</div>
		</div>
	</div>
{/block}

{block name=ext_buttons}
	<div class="pull-left panel-std-btn">
		<input type="button" name="download_document_template" document_template_id="{$settings.id}" class="btn btn-link" value="Скачать файл шаблона документа" {if !$settings.id}disabled{/if} >
	</div>
{/block}
