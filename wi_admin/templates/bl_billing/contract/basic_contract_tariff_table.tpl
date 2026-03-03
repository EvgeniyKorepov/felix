{include file='common/i18n/i18n.tpl'}

<div class="form-section-name section-name">Тарифы доступные по договору</div>
<div class="col-xs-12" style="padding:0 30px;">
<!--
{$account_group|@array_unshift:['id' => 0]} 
-->
{foreach $account_group as $ag}

	{$got_group= 0}

	{foreach $contract_tariff as $ct}
		{if $ct.account_group_id == $ag.id}
			{$got_group= 1}
			{break}
		{/if}
	{/foreach}

	{if $got_group}
		{if $ag.id}
		<h4>Группа учетных записей &laquo;{$ag.name}&raquo;</h4>
		{/if}
			<table class="table table-frame">
				<thead>
				<tr>
					<td width="70%">Название</td>
					<td width="15%">Стоимость</td>
					<td>Расчетный период</td>
					<td>
					<a name="del_contract_tariff" 
							account_group_id="{$ag.id}" tariff_id="0" class="pull-right"
							confirm="Вы действительно хотите очистить весь список доступных тарифов для данной группы ?"
							><i class="fa fa-remove"></i></a>
					</td>
				</tr>
				</thead>
				<tbody name="tariff_table_container">
					{foreach $contract_tariff as $ct}
						{if $ct.account_group_id == $ag.id}
						<tr>
							<td>{$ct.tariff.name} <i class="comment">{$ct.tariff.comment}</i></td>
							<td>{$ct.tariff.price_periodic} {$currency[$ct.tariff.currency].short_name}</td>
							<td>
							{$ct.tariff.billing_scheme.billing_period_duration}
							{call 	name=print_period_unit 
									unit=$ct.tariff.billing_scheme.billing_period_unit 
									duration=$ct.tariff.billing_scheme.billing_period_duration
							}
							</td>
							<td><a name="del_contract_tariff" 
							account_group_id="{$ag.id}" tariff_id="{$ct.tariff.id}" class="pull-right"
							confirm="Вы действительно хотите удалить выбранный тариф из списка доступных тарифов ?"
							><i class="fa fa-remove"></i></a></td>
						</tr>
						{/if}
					{/foreach}
				</tbody>
			</table>
	{/if}

{/foreach}
</div>
