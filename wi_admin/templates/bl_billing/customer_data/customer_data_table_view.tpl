
{capture "customer_group"}
	{if $customer.customer_group.id || $customer.extra_group}
	<tr><td>Группа</td><td name="customer_group_name">
		{$customer.customer_group.name}{if $customer.extra_group}{if $customer.customer_group.id},{/if}
			{$extra_group='|'|explode:$customer.extra_group}
			{foreach $extra_group as $gid}
				{$customer_extra_group[$gid].name}{if !$gid@last},{/if}
			{/foreach}
		{/if}			
	</td></tr>
	{/if}
{/capture}

{if $customer.customer_type == 1} <!-- физическое лицо -->

<table class="table table-frame">
	<thead>
	<tr><td width="30%">Персональные данные</td><td><a name="edit_customer_data" class="pull-right"><i class="fa fa-pencil-square-o"></i></a></td></tr>
	</thead>
	<tbody name="component_customer_data_table">
		<tr><td>ФИО</td><td name="customer_name">{$customer.name}</td></tr>
		{$smarty.capture.customer_group}
	</tbody>
</table>

{elseif $customer.customer_type == 2} <!-- юридическое лицо -->

<table class="table table-frame">
	<thead>
	<tr><td width="30%">Юридическое лицо</td><td><a name="edit_customer_data" class="pull-right"><i class="fa fa-pencil-square-o"></i></a></td></tr>
	</thead>
	<tbody name="component_customer_data_table">
		<tr><td>Название организации</td><td name="customer_name">{$customer.name}</td></tr>
		{$smarty.capture.customer_group}
		<tr><td>ОГРН</td><td>{$customer.data.ogrn}</td></tr>
		<tr><td>ИНН</td><td>{$customer.data.inn}</td></tr>
		<tr><td>КПП</td><td>{$customer.data.kpp}</td></tr>
		<tr><td>Юридический адрес</td><td>{$customer.data.ur_address}</td></tr>
		<tr><td>Почтовый адрес</td><td>{$customer.data.post_address}</td></tr>
		{if $customer.data.invoice_address}
		<tr><td>Адрес доставки счета</td><td>{$customer.data.invoice_address}</td></tr>
		{/if}
	</tbody>
	{if $customer.data.bank_name || $customer.data.bank_bik || $customer.data.bank_corr_account || $customer.data.bank_account}
	<thead>
		<tr><td colspan="2">Банковские реквизиты</td></tr>
	</thead>
	<tbody name="component_customer_data_table">
		<tr><td>Банк</td><td>{$customer.data.bank_name}</td></tr>
		<tr><td>БИК</td><td>{$customer.data.bank_bik}</td></tr>
		<tr><td>Корреспондентский счет</td><td>{$customer.data.bank_corr_account}</td></tr>
		<tr><td>Расчетный счет</td><td>{$customer.data.bank_account}</td></tr>
	</tbody>
	{/if}
</table>

{elseif $customer.customer_type == 3} <!-- ИП -->

<table class="table table-frame">
	<thead>
	<tr><td width="30%">Персональные данные</td><td><a name="edit_customer_data" class="pull-right"><i class="fa fa-pencil-square-o"></i></a></td></tr>
	</thead>
	<tbody name="component_customer_data_table">
		<tr><td>ФИО</td><td name="customer_name">{$customer.name}</td></tr>
		{$smarty.capture.customer_group}
        <tr><td>ОГРНИП</td><td>{$customer.data.ogrnip}</td></tr>
		<tr><td>ИНН</td><td>{$customer.data.inn}</td></tr>
		<tr><td>Юридический адрес</td><td>{$customer.data.ur_address}</td></tr>
		<tr><td>Почтовый адрес</td><td>{$customer.data.post_address}</td></tr>
		{if $customer.data.invoice_address}
		<tr><td>Адрес доставки счета</td><td>{$customer.data.invoice_address}</td></tr>
		{/if}
	</tbody>
</table>


{/if}



