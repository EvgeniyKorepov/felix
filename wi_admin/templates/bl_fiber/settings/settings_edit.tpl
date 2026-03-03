{extends file='bl_admin/settings/settings_edit_template.tpl'}

{block name=settings_edit_ctl}bl_fiber_settings_edit{/block}

{block name=settings_edit_title}
	{if $settings.name == 'line_color'}	
		{if $settings.id == 0}
		Добавление "Цветового выделения ВОЛС"
		{else}
		Редактирование "Цветового выделения ВОЛС"
		{/if}
	{else if $settings.name == 'fiber_color'}	
		{if $settings.id == '0'}
		Добавление "Цвета оптических волокон"
		{else}
		Редактирование "Цвета оптических волокон"
		{/if}
	{/if}
{/block}

{block name=settings_list}

	
	<form name="fm_settings" class="form-horizontal" >
		<input name="id" type="hidden" value="{$id}" />
		<input name="settings[name]" type="hidden" value="{$settings.name}" />
	
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				{$caption|escape}
			</div>
		</div>
	
		<div class="form-group">
			{if $settings.name == 'line_color'}	
				<table class="table table-frame" >
					<thead>
					<tr>
						<td style="width:120px">Волоконность</td>
						<td>Цвет на схеме ВОЛС</td>
						<td width="1px"></td>
					</tr>
					</thead>
					<tbody name="settings_table_container">
						{foreach $settings.data as $id => $s}
						<tr>
							<td {if $s.default == 1}style="font-weight:bold"{/if}>{$s.total_fiber_count}</td>
							<td><div style="width:100%;background-color:{$s.color}">&nbsp;</div></td>
							<td><a name="edit_settings" settings_id="{$id}" class="btn-link"><i class="fa fa-pencil"></i></a></td>
						</tr>
						{/foreach}
					</tbody>
				</table>
			{else if $settings.name == 'fiber_color'}	
				<table class="table table-frame" >
					<thead>
					<tr>
						<td style="width:120px">Код цвета</td>
						<td>Название</td>
						<td>Цвет</td>
						<td width="1px"></td>
					</tr>
					</thead>
					<tbody name="settings_table_container">
						{foreach $settings.data as $id => $s}
						<tr>
							<td {if $s.active != 1}class="status-inactive"{/if} {if $s.default == 1}style="font-weight:bold"{/if}>{$id}</td>
							<td style="width:200px" {if $s.active != 1}class="status-inactive"{/if} {if $s.default == 1}style="font-weight:bold"{/if}>{$s.name|escape}</td>
							<td><div style="width:100%;background-color:{$s.color}">&nbsp;</div></td>
							<td><a name="edit_settings" settings_id="{$id}" class="btn-link"><i class="fa fa-pencil"></i></a></td>
						</tr>
						{/foreach}
					</tbody>
				</table>
			{/if}
			{if $priv_2.options.add}
			<a name="add_settings" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить</a>
			{/if}
		</div>

	</form>
	

{/block}


{block name=settings_edit_fields}	

	{if $settings.name == 'line_color'}	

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
					<label class="col-xs-4 control-label">Волоконность</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][total_fiber_count]" value="{$settings.data.total_fiber_count}" validate="non-empty,positive,integer" >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Цвет</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][color]" value="{$settings.data.color}" >
					</div>
				</div>
			</div>
		</div>

	{else if $settings.name == 'fiber_color'}	

		<div class="row">
			<div class="col-xs-12">
				<div class="form-group">
					<label class="col-xs-4 control-label">Код цвета</label>
					<div class="col-xs-3">
						<input class="form-control" name="settings[id]" value="{if $settings.id}{$settings.id}{/if}" {if $settings.id}disabled{/if} 
							validate="non-empty"
						>
						<input type="hidden" name="settings[data][id]" value="{$settings.data.id}">
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Название</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][name]" value="{$settings.data.name}"
							   validate="non-empty"
						>
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Цвет</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][color]" value="{$settings.data.color}" >
					</div>
				</div>
			</div>
		</div>


	{/if}

{/block}

