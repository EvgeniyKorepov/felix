{if $account}
{include file="common/i18n/i18n.tpl"}
<table class="table table-frame">
	<thead>
	<tr>
		<td>Учетная запись</td><td>Статус</td><td>Договор</td><td>Лицевой счет</td><td>Прайс-лист</td><td>Тарифный план</td><td></td>
	</tr>
	</thead>
	{foreach $account as $a}
	<tr>
		<td>{if $a.name}{$a.name}{else}{$account_type[$a.account_type].name}{/if} {if $a.comment}<i class="comment">{$a.comment}</i>{/if}</td>
		<td><i class="fa fa-circle account-block-{$a.block}"></i>{$account_block_type[$a.block]}</td>
		<td>{$a.contract.num}{if $a.contract.contract_status != 1} - {$contract_status[$a.contract.contract_status]}{/if}</td>
		<td>{if $a.personal_account.pay_in_block}<i class="fa fa-lock fa-orange" style="margin-right:8px"></i>{/if}{$a.personal_account.num}{if $a.personal_account.comment}<i class="comment">{$a.personal_account.comment}</i>{/if}</td>
		<td>{$a.pricelist.name}</td>
		<td>{$a.account_tariff.tariff.name}{if $a.account_tariff.next_tariff.id} -> {$a.account_tariff.next_tariff.name}{/if}</td>
		<td><a name="edit_account" account_id="{$a.id}" class="pull-right"><i class="fa fa-pencil-square-o"></i></a></td>
	</tr>
	{/foreach}
</table>
{/if}
