{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$account_select.limit_rows
	limit_offset=$account_select.limit_offset
	rows_count=$total.account_count

	assign=page_numbers
}

{$column= $admin_settings.account_select.column}

{function name=column_header}
		{if $column[$column_var]}
			<td>
				<a column="{$column_var}">{if $account_select.sort == $column_var}<i class="fa fa-sort-{($account_select.sort_desc)?'asc':'desc'}"></i>{else}<i class="fa fa-sort"></i>{/if}{$column_name}
				</a>
				{if $column_var=='account.pricelist.name' && $column['account.pricelist.change']}
					<a name="change_pricelist"><i class="fa fa-pencil" style="float:none;margin-left:16px;"></i></a>
				{/if}
				{if $column_var=='account_tariff.next_tariff.name' && $column['account_tariff.next_tariff.change']}
					<a name="change_next_tariff"><i class="fa fa-pencil" style="float:none;margin-left:16px;"></i></a>
				{/if}
				{if $column_var=='account_tariff.billing_period' && $column['account_tariff.billing_period.change']}
					<a name="change_billing_period"><i class="fa fa-pencil" style="float:none;margin-left:16px;"></i></a>
				{/if}
			</td>
		{/if}
{/function}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Выбранные абоненты
</div>


<table class="table table-bordered table-striped table-sortable table-hover" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		{call name=column_header column_name='ID' 						column_var='customer.id'}
		{call name=column_header column_name='Дата создания' 			column_var='customer.date_add'}
		{call name=column_header column_name='Абонент'		 			column_var='customer.name'}
		{if $admin_session.admin_priv['BL_BILLING.CUSTOMER_CONTACT.GET_LIST']}
		{call name=column_header column_name='Контактная информация'		column_var='customer.contact'}
		{/if}
		{call name=column_header column_name='Группа'		 			column_var='customer_group.name'}
		{call name=column_header column_name='Адрес подключения' 		column_var='connection.address.name'}
		{call name=column_header column_name='Тип подключения' 			column_var='connection.connection_type'}
		{call name=column_header column_name='Оборудование' 			column_var='connection.params'}
		{call name=column_header column_name='Лицевой счет' 			column_var='personal_account.num'}
		{call name=column_header column_name='Баланс ЛС' 				column_var='personal_account.balance'}
		{call name=column_header column_name='Договор' 					column_var='contract.num'}
		{call name=column_header column_name='Учетная запись'			column_var='account_type'}
		{call name=column_header column_name='Статус' 					column_var='block'}
		{call name=column_header column_name='Прайс-лист' 				column_var='account.pricelist.name'}
		{call name=column_header column_name='Тариф' 					column_var='account_tariff.tariff.name'}
		{call name=column_header column_name='Следующий тариф' 			column_var='account_tariff.next_tariff.name'}
		{call name=column_header column_name='Расчетный период' 		column_var='account_tariff.billing_period'}
		{call name=column_header column_name='До окончания периода' 	column_var='account_tariff.billing_period.time_left'}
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
		
		{if $column['customer.id']}
			{if $new_customer}<td>{$a.customer.id}</td>{else}<td style="border-top:0"></td>{/if}
		{/if}

		{if $column['customer.date_add']}
			{if $new_customer}<td><nobr>{if $a.customer.date_add}{$a.customer.date_add|date_format:$i18n.date_format.date}{/if}</nobr></td>{else}<td style="border-top:0"></td>{/if}
		{/if}

		{if $column['customer.name']}
			<td {if $new_customer}class="td-customer-link"{else}style="border-top:0"{/if} style="width:300px">
			{if $new_customer}
				<a customer_id="{$a.customer.id}">{if !empty($a.customer.name)}{$a.customer.name}{else}ID: {$a.customer.id}{/if}</a></td>
			{/if}
			</td>
		{/if}

		{if $column['customer.contact'] && $admin_session.admin_priv['BL_BILLING.CUSTOMER_CONTACT.GET_LIST']}
			{if $new_customer}
				<td>{$contacts="\n"|explode:$a.customer.contact}
					{foreach $contacts as $contact}
						{$c="|"|explode:$contact}
						{if ($c[0] == 91)}
						{$c[2]} {if ($c[3] != '')}({$c[3]}) {/if}{$c[4]}
						{else}
						{$c[2]}
						{/if}<br>
					{/foreach}
				</td>
			{else}
				<td style="border-top:0"></td>
			{/if}
		{/if}

		{if $column['customer_group.name']}
			{if $new_customer}
				<td>{$a.customer_group.name}{if $a.customer.extra_group}{if $a.customer_group.id},{/if}
						{$extra_group='|'|explode:$a.customer.extra_group}
						{foreach $extra_group as $gid}
							{$customer_extra_group[$gid].name}{if !$gid@last},{/if}
						{/foreach}
					{/if}</td>
			{else}
				<td style="border-top:0"></td>
			{/if}
		{/if}

		{if $column['connection.address.name']}
			{if $new_connection}
				<td>{$a.connection.address.name}{*if $a.connection.address.comment} <i class="comment">{$a.connection.address.comment}</i>{/if*}</td>
			{else}
				<td style="border-top:0"></td>
			{/if}
		{/if}

		{if $column['connection.connection_type']}
			{if $new_connection}
				<td>{$connection_type[$a.connection.connection_type].name}</td>
			{else}
				<td style="border-top:0"></td>
			{/if}
		{/if}

		{if $column['connection.params']}
			{if $new_connection}
				<td>{$a.connection.params}</td>
			{else}
				<td style="border-top:0"></td>
			{/if}
		{/if}

		{if $column['personal_account.num']}
			{if $new_personal_account}
				<td>{if $a.personal_account.pay_in_block}<i class="fa fa-lock fa-orange" style="margin-right:8px"></i>{/if}{$a.personal_account.num}<i class="comment">{$a.personal_account.comment}</i></td>
			{else}
				<td style="border-top:0"></td>
			{/if}
		{/if}

		{if $column['personal_account.balance']}
			{if $new_personal_account}
				<td {if $a.personal_account.balance < 0}class="negative-balance"{/if}>{if $a.personal_account.id}{$a.personal_account.balance|round:2} {$currency[$a.personal_account.currency].sign}{/if}</td>
			{else}
				<td style="border-top:0"></td>
			{/if}
		{/if}

		{if $column['contract.num']}
			{if $new_contract}
				<td>{$a.contract.num}</td>
			{else}
				<td style="border-top:0"></td>
			{/if}
		{/if}

		
		{if $column['account_type']}
			<td>{if $a.id}<nobr><i class="fa fa-circle account-block-{$a.block}"></i>{if $a.name}{$a.name}{else}{$account_type[$a.account_type].name}{/if}</nobr>{/if}</td>
		{/if}
		{if $column['block']}<td>{$account_block_type[$a.block]}
		{if $a.block}
			{assign var=duration value=((($smarty.now-$a.block_date)/86400)|round:0)}
			<nobr>( 
			{if $duration}
				{$duration} {$tools->get_number_ending({$duration},array('день','дня','дней'))}
			{else}
				{assign var=duration value=((($smarty.now-$a.block_date)/3600)|round:0)}
				{if $duration}
					{$duration} {$tools->get_number_ending({$duration},array('час','часа','часов'))}
				{else}
					{assign var=duration value=((($smarty.now-$a.block_date)/60)|round:0)}
					{if $duration}
						{$duration} {$tools->get_number_ending({$duration},array('минута','минуты','минут'))}
					{else}
						меньше минуты
					{/if}
				{/if}
			{/if} )</nobr>
		{/if}
		</td>{/if}
		{if $column['account.pricelist.name']}
		<td>
			{if $a.pricelist.id}
				<nobr>{$a.contract.basic_contract.num} - {$a.pricelist.name}</nobr>
			{/if}
		</td>{/if}
		{if $column['account_tariff.tariff.name']}<td><nobr>{$a.account_tariff.tariff.name}</nobr></td>{/if}
		{if $column['account_tariff.next_tariff.name']}<td><nobr>{$a.account_tariff.next_tariff.name}</nobr></td>{/if}
		{if $column['account_tariff.billing_period']}<td>
				{if $a.account_tariff.billing_period.id}
					{$billing_period= $a.account_tariff.billing_period}
					{$billing_period.date_open|date_format:$i18n.date_format.date}
						<sup>{$billing_period.date_open|date_format:$i18n.date_format.time}</sup>
					&nbsp;&ndash;&nbsp;
					{if $billing_period.status != 0}
					{$billing_period.date_finish|date_format:$i18n.date_format.date}
						<sup>{$billing_period.date_finish|date_format:$i18n.date_format.time}</sup>
					{else}
					{$billing_period.date_close|date_format:$i18n.date_format.date}
						<sup>{$billing_period.date_close|date_format:$i18n.date_format.time}</sup>
					( Закрыт )
					{/if}
					{if $billing_period.comment}
						<i class="comment">{$billing_period.comment}</i>
					{/if}
				{/if}
		</td>{/if}
		{if $column['account_tariff.billing_period.time_left']}<td
		{$time_left= $a.account_tariff.billing_period.time_left}
		{if $time_left < 0}class="negative-balance"{/if}
		>
			{if $a.account_tariff.billing_period.id}
				{assign var=duration value=(($time_left/86400)|round:0)}
				<nobr>
				{if $duration}
					{$duration} {$tools->get_number_ending({$duration},array('день','дня','дней'))}
				{else}
					{assign var=duration value=(($time_left/3600)|round:0)}
					{if $duration}
						{$duration} {$tools->get_number_ending({$duration},array('час','часа','часов'))}
					{else}
						{assign var=duration value=(($time_left/60)|round:0)}
						{if $duration}
							{$duration} {$tools->get_number_ending({$duration},array('минута','минуты','минут'))}
						{else}
							меньше минуты
						{/if}
					{/if}
				{/if}</nobr>
			{/if}
		</td>{/if}
		{if $column['params']}<td>{$a.params|nl2br|replace:"-1|":"<i class='fa fa-circle status-inactive-light' style='margin-right:8px'></i>"|replace:"0|":"<i class='fa fa-circle-o status-inactive-light' style='margin-right:8px'></i>"|replace:"1|":"<i class='fa fa-circle status-active' style='margin-right:8px'></i>"}</td>{/if}
	</tr>
	{$customer_id= $a.customer.id}
	{$connection_id= $a.connection.id}
	{$personal_account_id= $a.personal_account.id}
	{$contract_id= $a.contract.id}
{/foreach}
</table>

<div class="row">
	<div class="col-sm-3">
		<label class="control-label" style="margin-top:20px;">Выбрано: абонентов - <b>{$total.customer_count}</b>, <nobr> учетных записей - <b>{$total.account_count}</b></nobr></label>
	</div>
	<div class="col-sm-9" style="height: 0">
		{if $page_numbers.pages_count > 1}
		{if $page_numbers.first_page > 1}{$begin_offset= 2}{else}{$begin_offset= 0}{/if}
		{if $page_numbers.last_page < $page_numbers.pages_count}{$end_offset= 2}{else}{$end_offset= 0}{/if}
	
		<nav class="pull-right" style="margin-left: 60px;" name="pagination">
			<ul class="pagination pagination-sm">
				<li {if $page_numbers.prev_page}page="{$page_numbers.prev_page}"{else}class="disabled"{/if}>
					<a><span aria-hidden="true">Предыдущая</span></a>
				</li>

				{if $begin_offset}
					<li page="1"><a>1</a></li>
					<li class="disabled"><a><b>&hellip;</b></a></li>
				{/if}

				{for $i=($page_numbers.first_page+$begin_offset) to ($page_numbers.last_page-$end_offset)}
					<li {if $i == $page_numbers.active_page}class="active"{else}page="{$i}"{/if}><a>{$i}</a></li>
				{/for}

				{if $end_offset}
					<li class="disabled"><a><b>&hellip;</b></a></li>
					<li page="{$page_numbers.pages_count}"><a>{$page_numbers.pages_count}</a></li>
				{/if}
				
				<li {if $page_numbers.next_page}page="{$page_numbers.next_page}"{else}class="disabled"{/if}>
					<a><span aria-hidden="true">Следующая</span></a>
				</li>
			</ul>
		</nav>
		{/if}
		<div class="pull-right limit_rows">
			<div class="form-group" style="padding: 20px 0 0 0;">
				<div class="input-group col-xs-12">
					<span class="input-group-addon" style="background-color: transparent; border: none;">
						<label class="control-label" style="margin-top:2px;" >Записей на странице</label>
					</span>
					<select
						name="account_select[limit_rows]" class="form-control">
						{foreach array(10,20,100,200,500) as $i}
							<option value="{$i}"{if $account_select.limit_rows == $i}selected{/if}>{if $i}{$i}{else}все записи{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>

