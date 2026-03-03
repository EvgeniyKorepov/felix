{include file='common/i18n/i18n.tpl'}

<form name="fm_pricelist_tariff" class="form-horizontal" style="max-width:none;">

	<div class="form-group">
		<div class="catalog-section-header" style="padding-bottom:0; padding-top:15px;">
			{if $tariff_group.id}Группа тарифов &laquo;{$tariff_group.name}&raquo;{else}{/if}
		</div>
	</div>

	<div class="form-group" style="margin-right: 45px;">
		<table class="table table-frame table-hover">
			<thead>
			<tr>
				<td style="width:0px"></td>
				<td>Название</td>
				<td style="width:100px">Переход</td>
				<td style="width:100px">Списание</td>
				<td style="width:100px">Период</td>
				<td style="width:0px"></td>
			</tr>
			</thead>
			<tbody name="tariff_table_container">
				{foreach $tariff as $t}
					{$tariff_transition_cost= 0}
					{foreach $tariff_transition as $tt}
						{if $tt.to_tariff_id == $t.id}
							{$tariff_transition_cost= $tt.price_transition}
						{/if}
					{/foreach}

				<tr>
					<td><input name="tariff_id" type="radio" value="{$t.id}" style="margin:0 5px;" 
							{if $t.id == $account.account_tariff.tariff_id }disabled{/if} 
							{if $tariff_change_mode != 'change_now'}
								{if $t.id == $account.account_tariff.next_tariff.id }checked{/if} 
							{/if}
							/>					
					</td>
					<td>{$t.name|escape} <i class="comment">{$t.comment}</i></td>
					<td>{$tariff_transition_cost} {$currency[$t.currency].short_name}</td>
					<td>{$t.price_periodic} {$currency[$t.currency].short_name}</td>
					<td>										
					{$t.billing_scheme.billing_period_duration}
					{call 	name=print_period_unit 
							unit=$t.billing_scheme.billing_period_unit 
							duration=$t.billing_scheme.billing_period_duration
					}
					</td>
					<td>
						<a name="tariff_info" tariff_id="{$t.id}"><i class="fa fa-info-circle" style="margin-left:8px;"></i></a>
					</td>
				</tr>
				{/foreach}
			</tbody>
		</table>	
	</div>
</form>