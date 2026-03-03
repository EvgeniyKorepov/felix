{include file='common/i18n/i18n.tpl'}

<div class="row">
	<div class="col-sm-12">
		<div class="catalog-section-header">
			Тарифы включенные в прайс-лист
		</div>
	</div>
</div>

<div class="row">
	<div class="col-xs-12">
	{if $pricelist_tariff}
		<table class="table table-frame">
			<thead>
			<tr>
				<td >Название</td>
				<td style="width:100px;">Стоимость</td>
				<td style="width:100px;">Период</td>
				<td style="width:1px">
				<a name="del_pricelist_tariff" 
						account_group_id="{$ag.id}" tariff_id="0" class="pull-right"
						confirm="Вы действительно хотите очистить весь список доступных тарифов ?"
						><i class="fa fa-remove"></i></a>
				</td>
			</tr>
			</thead>
			<tbody name="tariff_table_container">
				{foreach $pricelist_tariff as $pt}
					<tr>
						<td>{$pt.tariff.name} <i class="comment">{$pt.tariff.comment}</i></td>
						<td>{$pt.tariff.price_periodic} {$currency[$pt.tariff.currency].short_name}</td>
						<td>
						{$pt.tariff.billing_scheme.billing_period_duration}
						{call 	name=print_period_unit 
								unit=$pt.tariff.billing_scheme.billing_period_unit 
								duration=$pt.tariff.billing_scheme.billing_period_duration
						}
						</td>
						<td><a name="del_pricelist_tariff" 
						account_group_id="{$ag.id}" tariff_id="{$pt.tariff.id}" class="pull-right"
						confirm="Вы действительно хотите удалить выбранный тариф из списка доступных тарифов ?"
						><i class="fa fa-remove"></i></a></td>
					</tr>
				{/foreach}
			</tbody>
		</table>
	{/if}
	</div>
</div>
