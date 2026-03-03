<form name="fm_inv_item_type" class="form-horizontal" >
	<input name="serial_item" type="hidden" value="{$inv_item_type.serial_item}" />
	<input name="__trim_input" type="hidden" value="1"  />

	<div class="catalog-page-header2">
			&laquo;<span name="label_inv_item_type_name">{$inv_item_type.name|escape}</span>&raquo;
	</div>

	{if $inv_item_type.serial_item}
	<div class="form-group" style="padding-right: 15px;">
		<table class="table table-frame table-striped table-hover">
			<thead>
			<tr>
				<td><input name="all_inv_item" type="checkbox" /></td><td>Серийный номер</td><td>Доп. информация</td>
			</tr>
			</thead>
			<tbody name="inv_item_table_container">
				{foreach $inv_item as $i}
				<tr>
					<td><input name="inv_item[]" value="{$i.id}" type="checkbox" /></td>
					<td>			
						{if $i.sn_list != ''}
							{$sn_list="\n"|explode:$i.sn_list}
							{$first=1}
							{foreach $sn_list as $e}{$sn="|"|explode:$e}{if !$first}, {/if}{if $sn_type[$sn[0]].short_name}{$sn_type[$sn[0]].short_name}: {/if}{$sn[1]}{$first= 0}{/foreach}
						{/if}
					</td>
					<td>{$i.info}</td>
				</tr>
				{/foreach}
			</tbody>
		</table>
	</div>
	
	{else}
		{if $inv_item}
		<input name="inv_item[id]" type="hidden" value="{$inv_item[0].id}">
		<div class="form-group">
			<label class="col-xs-3 control-label">Количество</label>
			<div class="col-xs-5">
				<div class="input-group">
					<input name="inv_item[quantity]" type="text" class="form-control" value="" placeholder="{$inv_item[0].quantity}">
					<span class="input-group-addon"  >{$inv_item[0].inv_item_type.unit}</span>
				</div>
			</div>
		</div>
		{/if}
	{/if}

</form>
	