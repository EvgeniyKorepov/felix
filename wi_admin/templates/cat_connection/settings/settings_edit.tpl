{extends file='bl_admin/settings/settings_edit_template.tpl'}

{block name=settings_edit_title}
	{if $settings.name == 'connection_type'}
		{if $settings.id == 0}
		Добавление типа подключения к оборудованию
		{else}
		Редактирование типа подключения к оборудованию
		{/if}
	{/if}
{/block}

{block name=settings_edit_ctl}cat_connection_settings_edit{/block}

{block name=settings_edit_fields}
	{if $settings.name == 'connection_type'}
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
				<div class="form-group" style="margin-bottom: 20px;">
					<label class="col-xs-4 control-label">Параметры подключения</label>
					<div class="col-xs-7">
					<table class="table table-frame table-hover" name="params_table" >
						<thead>
						<tr>
							<td style="width:20%">ID</td>
							<td>Название параметра</td>
							<td width="1px"></td>
						</tr>
						</thead>
						<tbody>
							{foreach $settings.data.params as $p}
							<tr>
								<td>{$p.id|escape}</td>
								<td>{$p.label|escape}</td>
								<td><a name="edit_param" class="btn-link" 
									   param_id="{$p.id|escape}" 
									   param_label="{$p.label|escape}" 
									   param_validate="{$p.validate|escape}" 
									   param_placeholder="{$p.placeholder|escape}" 
									   ><i class="fa fa-pencil"></i></a></td>
							</tr>
							{/foreach}
						</tbody>
					</table>

					<a name="add_param" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить параметр</a>
					</div>
				</div>
				<div class="form-group" style="margin-bottom: 20px;">
					<label class="col-xs-4 control-label">Проверки параметров подключения</label>
					<div class="col-xs-7">
					<table class="table table-frame table-hover" name="check_table" >
						<thead>
						<tr>
							<td>Тип проверки</td>
							<td>Список ID параметров</td>
							<td width="1px"></td>
						</tr>
						</thead>
						<tbody>
							{foreach $settings.data.check as $c}
							<tr>
								<td>{if $c.type == 'unique'}Проверка на уникальность{/if}</td>
								<td>
									{foreach $c.fields as $f name=fields}{if $smarty.foreach.fields.index != 0} + {/if}{$f}{/foreach}
								</td>
								<td><a name="edit_check" class="btn-link" 
									   check_type="{$c.type|escape}" 
									   check_fields='{$c.fields|@json_encode nofilter}'
									   check_errstr="{$c.errstr|escape}" 
									   ><i class="fa fa-pencil"></i></a></td>
							</tr>
							{/foreach}
						</tbody>
					</table>

					<a name="add_check" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить проверку параметров</a>
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Формат представления</label>
					<div class="col-xs-7">
						<textarea class="form-control" name="settings[data][format]" >{$settings.data.format|escape}</textarea>
					</div>
				</div>

				<div class="form-group">
					<label class="col-xs-4 control-label">Описание типа подключений</label>
					<div class="col-xs-7">
						<textarea class="form-control" rows="2" name="settings[data][description]" >{$settings.data.description|escape}</textarea>
					</div>
				</div>
			</div>
		</div>



	{/if}
{/block}