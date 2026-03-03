<table class="table table-bordered table-striped table-bank_statement">
	<thead>
		<tr>
			{math assign="col_count" equation='x+y' x=4 y=$format.info|@count}
			<td colspan="{$col_count}">Данные выписки</td>
			<td colspan="3">Сопоставлено по номеру ЛС</td>
		</tr>
		<tr>
			<td style="width: 10px;">№</td>
			<td style="width: 10px;"><input name="cb_total" type="checkbox"></td>
			<td style="width: 100px;">Номер ЛС</td>
			<td style="width: 100px;">Сумма</td>
			{foreach $format.info as $i}
				<td>{$i.label|escape}</td>	
			{/foreach}
			<td style="width: 300px;">Абонент</td>
			<td style="width: 100px;">Лицевой&nbsp;счет</td>
			<td style="width: 160px;">Статус</td>
		</tr>
	</thead>
	<tbody>
		{foreach $bank_statement as $bs}
		{$bs_id=$bs@index+1}
		{$personal_account_ok=0}
		{$rowspan=0}
		{if $bs.payment}
		{else}
			{if $bs.customer}
				{foreach $bs.customer as $c_id => $c}
					{math assign="rowspan" equation='x+y' x=$rowspan y=$c.personal_account|@count} 
					{foreach $c.personal_account as $p_id => $p}
						{if $p_id}{$personal_account_ok=1}{/if}
					{/foreach}
				{/foreach}
			{else}
				{$bs.customer= [0 => ['personal_account' => [0 => []]]]}
			{/if}
		{/if}
		{$state_id=0}
		{$state_name="Пропуск"}
		{$cb_disabled=0}
		{$cb_checked=0}
		{if $rowspan > 1}{$state_id=-1}{$state_name="Выбор ЛС"}{$cb_checked=1}{/if}
		{if $rowspan == 1}{$state_id=1}{$state_name="OK"}{$cb_checked=1}{/if}
		{if $personal_account_ok == 0}{$state_id=-2}{$state_name="Нет соответствия"}{$cb_disabled=1}{$cb_checked=0}{/if}
		{if $bs.payment}{$state_id=-3}{$state_name="Дубликат"}{$cb_disabled=1}{$cb_checked=0}{/if}
		
		{foreach $bs.customer as $c_id => $c}
		{foreach $c.personal_account as $pa_id => $pa}
		<tr>
			<td>{$bs_id}</td>
			<td><input type="checkbox"
				{if $cb_disabled}disabled{/if}
				{if $cb_checked}checked{/if}
				bs_id="{$bs_id}"
				ext_id="{$bs.ext_id}"
				></td>
			<td>{$bs.acc}</td>
			<td sum="{$bs.sum}">{$bs.sum}</td>
			{foreach $bs.info as $i => $v}
				<td {if $v.name != ''}data_name="{$v.name|escape}" data_value="{$v.value|escape}"{/if}>{$v.value|escape}</td>	
			{/foreach}
			
			{if $bs.payment}
				<td><a customer_id="{$bs.payment.customer_id}" card_link><i class="fa fa-address-card-o"></i></a>{$bs.payment.customer_name|escape}</td>
				<td>{$bs.payment.personal_account_num|escape}</td>
			{else}
				<td>
					{if $c_id}
						<a customer_id="{$c_id}" card_link><i class="fa fa-address-card-o"></i></a>
						{$c.name|escape}
					{else}
						-
					{/if}
				</td>
				<td>{if $pa_id}	
						<nobr><label><input bs_id="{$bs_id}" personal_account_id="{$pa_id}" type="hidden">
						<span>{$pa.num|escape}</span>{if $pa.comment}<i class="comment">{$pa.comment}</i>{/if}</label></nobr>
					{else}
					-
					{/if}
				</td>
			{/if}
			
			<td bs_id="{$bs_id}" state_id="{$state_id}"><i class="fa fa-circle fa-payment-state" state="{$state_id}"></i><span>{$state_name}</span></td>

		</tr>
		{/foreach}
		{/foreach}
		{/foreach}
	</tbody>
</table>
	
