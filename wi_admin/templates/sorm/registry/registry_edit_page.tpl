<form name="fm_registry" class="form-horizontal" style="max-width: none;" >
	<input name="system_id" type="hidden" value="{$system_id}" />
	<input name="registry_id" type="hidden" value="{$registry_id}" />
	<input name="__trim_input" type="hidden" value="1"  />

	<div class="catalog-page-header" style="padding-bottom: 20px;">
			Справочник &laquo;<span name="label_registry_name">{$registry_settings.name|escape}</span>&raquo;
	</div>

		<div class="row">
			<div class="col-sm-12">

				<div class="form-group">
					<div class="col-xs-10" style="padding-left: 42px;margin-bottom: 10px;{if $registry_settings.comment == ''}display:none{/if}">
						<i class="fa fa-info-circle" style="font-size:18px;color: #449ECF;left: 16px;position: absolute;"></i>
						<span>{$registry_settings.comment|escape}</span>
					</div>
				</div>
				{if $registry_settings.options.auto}
				<div class="form-group">
					<div class="col-xs-10" style="padding-left: 42px;margin-bottom: 10px;">
						<i class="fa fa-magic" style="font-size:18px;color: #449ECF;left: 16px;position: absolute;"></i>
						<span>Справочник формируется автоматически</span>
					</div>
				</div>
				{/if}
				<div class="form-group">
					<div class="col-xs-10" style="padding-left: 42px;margin-bottom: 10px;">
						<i class="fa fa-files-o" style="font-size:18px;color: #449ECF;left: 16px;position: absolute;"></i>
						<span>{if $registry_settings.dir|substr:0:1 != '/'}/{/if}{$registry_settings.dir}{if $registry_settings.filename|substr:0:1 != '/'}/{/if}{$registry_settings.filename|replace:'//':'/'|replace:'{$timestamp}':'{ время_выгрузки }'}</span>
					</div>
				</div>
				
			</div>
		</div>
				
	{if !$registry_settings.options.hidden}
		{$auto=$registry_settings.options.auto}
		<div class="row">
			<div class="col-sm-12">
				<table class="table table-bordered table-striped">
					<thead>
						<tr>
							{foreach $registry_settings.fields as $f}
							<td>{$f.name}</td>
							{/foreach}
							{if $registry_settings.metafields}
								{foreach $registry_settings.metafields as $f}
								<td>{$f.name}</td>
								{/foreach}
							{/if}
							<td style="width: 1px"></td>
							
						</tr>
					</thead>
					<tbody>
						{foreach $registry as $r}
						<tr>
							{foreach $r.data as $d}
							<td>{$d}</td>
							{/foreach}
							{if $registry_settings.metafields}
								{foreach $registry_settings.metafields as $f}
								<td width="20%">{$r.metadata[$f@index]|escape}</td>
								{/foreach}
							{/if}
							<td>
								
								<a {if !$auto}name="edit_record" record_id="{$r.id}"{/if} class="pull-right{if $auto} disabled{/if}" style="padding:0 10px;"><i class="fa fa-pencil"></i></a>
							</td>
						</tr>
						{/foreach}
					</tbody>
				</table>
			</div>
			<div class="col-sm-12">
			{if !$auto}
			<a name="add_record" class="btn-link">
				<i class="fa fa-plus fa-green"></i>Добавить запись
			</a>
			{/if}
			</div>
		</div>
	{else}
	{/if}


</form>
	