<table class="table table-frame table-narrow table-hover" style="margin-bottom:0;">
	<thead>
		<tr>
		<td style="width:250px">Следующий тариф</td>
		<td>Списание</td>
		<td style="width:0px">
			<a {if $tariff.id && !$tariff.contract_id}name="add_tariff_transition"{/if} class="btn-link pull-right{if !$tariff.id || $tariff.contract_id} disabled{/if}">
			<i class="fa fa-plus fa-green" style="margin-right:0"></i>
			</a>
		</td>
		</tr>
	</thead>
	<tbody>
		{foreach $tariff_transition as $tt}
		<tr>
			<td>{$tt.to_tariff.name|escape}{if $tt.to_tariff.comment}<i class="comment">{$tt.to_tariff.comment|escape}</i>{/if}</td>
			<td>
				{$tt.price_transition} {$currency[$tariff.currency].sign}
				<a name="edit_tariff_transition"
				   to_tariff_id="{$tt.to_tariff_id}"
				   style="margin-left:8px"
				><i class="fa fa-pencil"></i></a>
			</td>
			<td><a name="del_tariff_transition"
				   to_tariff_id="{$tt.to_tariff_id}"
				   class="pull-right"
					confirm="Вы действительно хотите удалить выбранную запись ?"
				><i class="fa fa-remove"></i></a></td>
		</tr>
		{/foreach}
	</tbody>
</table>
