

<div class="form-group">
	{if $tariff_group.id}
	<h4>Группа тарифов &laquo;{$tariff_group.name}&raquo;</h4>
	{else}
	<h4></h4>
	{/if}
</div>

<form name="fm_contract_tariff" style="max-width:none; padding: 0 30px 30px 0px;">
	<div class="form-group">
		<input name="contract_tariff[contract_id]" type="hidden" value="{$contract_id}" />
		<table class="table table-frame">
			<thead>
			<tr>
				<td><input name="all_tariff" type="checkbox" /></td><td>Тариф</td>
			</tr>
			</thead>
			<tbody name="tariff_table_container">
				{foreach $tariff as $t}
				<tr>
					<td><input name="contract_tariff[tariff][]" value="{$t.id}" type="checkbox"/></td>
					<td>{$t.name|escape} <i class="comment">{$t.comment}</i></td>
				</tr>
				{/foreach}
			</tbody>
		</table>	
	</div>
</form>