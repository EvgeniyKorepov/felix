{if $personal_account}
{include file="common/i18n/i18n.tpl"}
<table class="table table-frame">
	<thead>
	<tr>
		<td>Тип</td><td>Номер</td><td>Баланс</td><td>Размер кредита</td><td></td>
	</tr>
	</thead>
	{foreach $personal_account as $pa}
	<tr>
		<td>{$personal_account_type[$pa.personal_account_type].name}</td>
		<td>{if $pa.pay_in_block}<i class="fa fa-lock fa-orange" style="margin-right:8px"></i>{/if}{$pa.num}{if $pa.comment}<i class="comment">{$pa.comment}</i>{/if}</td>
		<td>{$pa.balance|round:2} {$currency[$pa.currency].short_name}</td>
		<td>{$pa.credit|round:2} {$currency[$pa.currency].short_name}</td>
		<td><a name="edit_personal_account" personal_account_id="{$pa.id}" class="pull-right"><i class="fa fa-pencil-square-o"></i></a></td>
	</tr>
	{/foreach}
</table>
{/if}
