

<form name="fm_pricelist_tariff" class="form-horizontal" style="max-width:none; padding-right:45px;">

	<div class="form-group">
		<div class="catalog-section-header" style="padding-bottom:0; padding-top:15px;">
			{if $tariff_group.id}Группа тарифов &laquo;{$tariff_group.name}&raquo;{else}{/if}
		</div>
	</div>

	<div class="form-group">
		<input name="pricelist_tariff[pricelist_id]" type="hidden" value="{$pricelist_id}" />
		<table class="table table-frame">
			<thead>
			<tr>
				<td><input name="all_tariff" type="checkbox" /></td><td>Тариф</td>
			</tr>
			</thead>
			<tbody name="tariff_table_container">
				{foreach $tariff as $t}

					{assign var=disabled value=''}
					{foreach $pricelist_tariff as $pt}
						{if $t.id == $pt.tariff_id}
							{assign var=disabled value='disabled'}
							{break}
						{/if}
					{/foreach}


				<tr>
					<td><input name="pricelist_tariff[tariff][]" value="{$t.id}" type="checkbox" {$disabled}/></td>
					<td>{$t.name|escape} <i class="comment">{$t.comment}</i></td>
				</tr>
				{/foreach}
			</tbody>
		</table>	
	</div>
</form>