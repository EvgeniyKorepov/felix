<table class="table table-frame table-narrow table-hover" style="margin-bottom:20px;">
	<thead>
		<tr>
		<td style="width:250px">Тип платежа</td>
		<td style="width:250px">Тариф</td>
		<td style="width:250px">Услуга</td>
		<td style="width:0px">
		</td>
		</tr>
	</thead>
	<tbody>
		{foreach $discount_payment_type as $dpt}
		<tr>
			<td>{if $dpt.payment_type.id}{$dpt.payment_type.name}{else}любой{/if}</td>
			<td>{if $dpt.tariff.id}{$dpt.tariff.name}{else}любой{/if}</td>
			<td>{if $dpt.service.id}{$dpt.service.name}{else}любая{/if}</td>
			<td><a name="edit_discount_payment_type"
				   discount_payment_type_id="{$dpt.id}"
				   class="pull-right"
				><i class="fa fa-pencil"></i></a></td>
		</tr>
		{/foreach}
	</tbody>
</table>
