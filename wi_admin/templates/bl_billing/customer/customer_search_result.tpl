

{function name=column_header}
		<td>
			<a column="{$column_var}">{if $customer_search.sort == $column_var}<i class="fa fa-sort-{($customer_search.sort_desc)?'asc':'desc'}"></i>{else}<i class="fa fa-sort"></i>{/if}{$column_name}
			</a>
		</td>
{/function}


<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Найденный абонент(ы)
</div>



<input name="customer_count" value="{$total.customer_count}" type="hidden" >

<table class="table table-bordered table-striped table-sortable table-hover" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		{call name=column_header column_name='ID' 						column_var='customer.id'}
		{call name=column_header column_name='Тип абонента'		 		column_var='customer.customer_type'}
		{call name=column_header column_name='Абонент'		 			column_var='customer.name'}
		{call name=column_header column_name='Адрес подключения' 		column_var='connection.address.name'}
		{call name=column_header column_name='Лицевой счет' 			column_var='personal_account.num'}
		{call name=column_header column_name='Учетная запись'			column_var='account_type'}
		{call name=column_header column_name='Тариф' 					column_var='account_tariff.tariff.name'}
		{call name=column_header column_name='Подключение к услугам' 	column_var='params'}
	</tr>
	</thead>
{$customer_id= 0}
{$connection_id= 0}
{$personal_account_id= 0}
{$contract_id= 0}
{foreach $account as $a}
	<tr>
		{$new_customer= $customer_id != $a.customer.id}
		{$new_connection= $connection_id != $a.connection.id || $a.connection.id == 0}
		{$new_personal_account= $personal_account_id != $a.personal_account.id || $a.personal_account.id == 0 || $new_connection}
		{$new_contract= $contract_id != $a.contract_id || $a.contract_id == 0 || $new_personal_account}
		
		{if $new_customer}<td>{$a.customer.id}</td>{else}<td style="border-top:0"></td>{/if}
		{if $new_customer}<td style="width:100px"><nobr>{$customer_type[$a.customer.customer_type].name}</nobr></td>{else}<td style="border-top:0"></td>{/if}
		<td {if $new_customer}class="td-customer-link"{else}style="border-top:0"{/if} style="width:300px">
		{if $new_customer}
			<a customer_id="{$a.customer.id}">{if !empty($a.customer.name)}{$a.customer.name}{else}ID: {$a.customer.id}{/if}</a></td>
		{/if}
		</td>
		{if $new_connection}
			<td>{$a.connection.address.name}{if $a.connection.address.comment} <i class="comment">{$a.connection.address.comment}</i>{/if}</td>
		{else}
			<td style="border-top:0"></td>
		{/if}
		{if $new_personal_account}
			<td>{$a.personal_account.num}<i class="comment">{$a.personal_account.comment}</i></td>
		{else}
			<td style="border-top:0"></td>
		{/if}
		<td>{if $a.id}<nobr><i class="fa fa-circle account-block-{$a.block}"></i>{if $a.name}{$a.name}{else}{$account_type[$a.account_type].name}{/if}</nobr>{/if}</td>
		<td><nobr>{$a.account_tariff.tariff.name}</nobr></td>
		<td>{$a.params|nl2br|replace:"-1|":"<i class='fa fa-circle status-inactive-light' style='margin-right:8px'></i>"|replace:"0|":"<i class='fa fa-circle-o status-inactive-light' style='margin-right:8px'></i>"|replace:"1|":"<i class='fa fa-circle status-active' style='margin-right:8px'></i>"}</td>
	</tr>
	{$customer_id= $a.customer.id}
	{$connection_id= $a.connection.id}
	{$personal_account_id= $a.personal_account.id}
	{$contract_id= $a.contract.id}
{/foreach}
</table>


<div class="row" style="margin-bottom:50px">
	<div class="col-sm-12">
		<label class="control-label" style="margin-top:20px;">
		{if $total.customer_count > $limit_rows}
			Найдено <b>больше {$limit_rows}</b> абонентов. Уточните параметры поиска.
		{else}
			Найдено абонентов: <b>{$total.customer_count}</b>. 
		{/if}
		</label>
	</div>
</div>

