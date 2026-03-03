{include file="common/i18n/i18n.tpl"}

{function name=inv_item_type_tree}
	{if $group || $inv_item_type}
		{foreach $group as $g}
			{if $g.inv_item_type || $g.inv_item_type_group}
			<tr class="group folder-icon">
				<td colspan="6"><i class="folder-icon"></i><b>{$g.name|escape}</b>{if $g.comment} <i class="comment">{$g.comment}</i>{/if}</td>
			</tr>
				{call name=inv_item_type_tree group=$g.inv_item_type_group inv_item_type=$g.inv_item_type}
			{/if}
		{/foreach}
		{foreach $inv_item_type as $t}
		<tr class="data">
			<td>{$t.name}{*if $t.comment} <i class="comment">{$t.comment}</i>{/if*}</td>
			<td {if !$t.start_quantity}style="color:#ccc"{/if}>{$t.start_quantity-0}</td>
			<td {if !$t.incoming}style="color:#ccc"{/if}>{$t.incoming-0}
				{if $t.incoming}<a incoming_select inv_item_type_id="{$t.id}"><i class="fa fa-arrow-down" 
				style="margin-right: 8px; color: #a9d750;"></i></a>{/if}</td>
			<td {if !$t.outgoing}style="color:#ccc"{/if}>{$t.outgoing-0}
				{if $t.outgoing}<a outgoing_select inv_item_type_id="{$t.id}"><i class="fa fa-arrow-up" 
				style="margin-right: 8px; color: #9cb9f5;"></i></a>{/if}</td>
			<td {if !$t.final_quantity}style="color:#ccc"{/if}>{$t.final_quantity-0}</td>
			<td ></td>
		</tr>
		{/foreach}
	{/if}

{/function}


<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Данные отчета
</div>


<table class="table table-bordered table-striped table-sortable table-hover table-condensed table-inv-report" style="margin-bottom:0; margin-top:30px; ">
	<thead>
		<tr>
			<td width="400px">Номенклатура{*<a name="select_inv_item_type" class="btn-link"><i class="fa fa-gear"></i></a>*}</td>
			<td width="160px">Начальный остаток</td>
			<td width="160px">Приход</td>
			<td width="160px">Расход</td>
			<td width="160px">Конечный остаток</td>
			<td ></td>
		</tr>
	</thead>
	<tbody>
		{call name=inv_item_type_tree group=$inv_item_type_group inv_item_type=$inv_item_type}
	</tbody>
</table>

