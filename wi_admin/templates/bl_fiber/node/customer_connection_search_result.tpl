

{function name=column_header}
		<td>
			{$column_name}
		</td>
{/function}


<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #9E9E9E;"
>Выберите нужное подключение абонента из найденных
</div>


<input name="customer_count" value="{$total.customer_count}" type="hidden" >

<table class="table table-bordered table-striped table-hover" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		{call name=column_header column_name='Абонент'		 			column_var='customer.name'}
		{call name=column_header column_name='Адрес подключения абонента'	column_var='connection.address.name'}
		{call name=column_header column_name='Тип подключения' 			column_var='connection.connection_type'}
		{call name=column_header column_name='Оборудование' 			column_var='connection.params'}
		{call name=column_header column_name='Лицевой счет' 			column_var='personal_account.num'}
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
		
		<td {if $new_customer}{else}style="border-top:0"{/if} style="width:300px">
		{if $new_customer}
			{if !empty($a.customer.name)}{$a.customer.name}{else}ID: {$a.customer.id}{/if}</td>
		{/if}
		</td>
		{if $new_connection && $a.connection.id}
			<td class="td-customer-link"><a connection_id="{$a.connection.id}">{$a.connection.address.name}{if $a.connection.address.comment} <i class="comment">{$a.connection.address.comment}</i>{/if}</a></td>
		{else}
			<td style="border-top:0"></td>
		{/if}
		{if $new_connection && $a.connection.id}
			<td>{$connection_type[$a.connection.connection_type].name}</td>
		{else}
			<td style="border-top:0"></td>
		{/if}
		{if $new_connection && $a.connection.id}
			<td>{$a.connection.params}</td>
		{else}
			<td style="border-top:0"></td>
		{/if}
		{if $new_personal_account}
			<td>{$a.personal_account.num}<i class="comment">{$a.personal_account.comment}</i></td>
		{else}
			<td style="border-top:0"></td>
		{/if}
	</tr>
	{$customer_id= $a.customer.id}
	{$connection_id= $a.connection.id}
	{$personal_account_id= $a.personal_account.id}
	{$contract_id= $a.contract.id}
{/foreach}
</table>


<div class="row">
	<div class="col-sm-12">
		<label class="control-label" style="margin-top:20px;">
		{if $total.customer_count > $limit_rows}
			Найдено <b>больше {$limit_rows}</b> абонентов. Уточните параметры поиска.
		{else}
			<!--Найдено абонентов: <b>{$total.customer_count}</b>. -->
		{/if}
		</label>
	</div>
</div>

