<table class="table table-bordered table-striped table-bank_statement">
	<thead>
		<tr>
			{$file_type=$format.file_type}
			{if $file_type == '1c'}
				{$col_count=6}
			{else}
				{math assign="col_count" equation='x+y' x=4 y=$format.info|@count}
			{/if}
			<td colspan="{$col_count}">Данные выписки</td>
			<td colspan="3">Сопоставлено по ИНН</td>
		</tr>
		<tr>
			<td style="width: 10px;">№</td>
			<td style="width: 10px;"><input name="cb_total" type="checkbox"></td>
			{if $file_type == '1c'}
				<td style="width: 100px;">Дата</td>
				<td style="width: 100px;">Сумма</td>
				<td style="width: 400px;">Плательщик</td>
				<td>Назначение</td>
			{else}
				<td style="width: 100px;">ИНН</td>
				<td style="width: 100px;">Сумма</td>
				{foreach $format.info as $i}
					<td>{$i.label|escape}</td>	
				{/foreach}
			{/if}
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

		{$f0=1}
		{$f00=1}
		{foreach $bs.customer as $c_id => $c}
		{$f1=1}
		{foreach $c.personal_account as $pa_id => $pa}
		<tr>
			{if $f0}
				{$f0=0}
				<td>{$bs_id}</td>
				<td><input type="checkbox"
					{if $cb_disabled}disabled{/if}
					{if $cb_checked}checked{/if}
					bs_id="{$bs_id}"
					ext_id="{$bs.ext_id}"
					></td>
				{if $file_type == '1c'}
					<td>{$bs.date}</td>
					<td sum="{$bs.sum}">{$bs.sum}</td>
					<td>{$bs.payer|escape}</td>
					<td comment="{$bs.comment|escape}">
						{if $bs.comment|strlen > 50}
							{$br= 50}
						{/if}
						{if $br}
							{$bs.comment|escape|mb_substr:0:$br}
							<span class="object-info-min">
								...
							</span>
							<span class="object-info-more">
								ещё
							</span>
							<span class="object-info-extra">
								{$bs.comment|escape|mb_substr:($br)|nl2br}
							</span>
							<span class="object-info-less">
								свернуть
							</span>
						{else}
							{$bs.comment|escape}
						{/if}									
					</td>
				{else}
					<td>{$bs.inn}</td>
					<td sum="{$bs.sum}">{$bs.sum}</td>
					{foreach $bs.info as $i => $v}
						<td {if $v.name != ''}data_name="{$v.name|escape}" data_value="{$v.value|escape}"{/if}>{$v.value|escape}</td>	
					{/foreach}
				{/if}
			{else}				
				<td></td><td></td><td></td><td></td>
				{if $file_type == '1c'}
					<td></td><td></td>
				{else}
					{foreach $format.info as $i}
						<td></td>	
					{/foreach}
				{/if}
			{/if}
			{if $bs.payment}
				<td><a customer_id="{$bs.payment.customer_id}" card_link><i class="fa fa-address-card-o"></i></a>{$bs.payment.customer_name|escape}</td>
				<td>{$bs.payment.personal_account_num|escape}</td>
			{else}
				{if $f1}
					{$f1=0}
					<td>
						{if $c_id}
							<a customer_id="{$c_id}" card_link><i class="fa fa-address-card-o"></i></a>
							{$c.name|escape}
						{else}
							-
						{/if}
					</td>
				{else}
					<td></td>
				{/if}
				<td>{if $pa_id}	
						<nobr><label>
						{if $rowspan > 1}
							<input bs_id="{$bs_id}" type="radio" name="customer_{$c.id}_{$bs_id}" personal_account_id="{$pa_id}">
						{else}
							<input bs_id="{$bs_id}" personal_account_id="{$pa_id}" type="hidden">
						{/if}
						<span>{$pa.num|escape}</span>{if $pa.comment}<i class="comment">{$pa.comment}</i>{/if}</label></nobr>
					{else}
					-
					{/if}
				</td>
			{/if}
			{if $f00}
				{$f00=0}
				<td bs_id="{$bs_id}" state_id="{$state_id}"><i class="fa fa-circle fa-payment-state" state="{$state_id}"></i><span>{$state_name}</span></td>
			{else}
				<td></td>
			{/if}
		</tr>
			{if $bs.payment}{break}{/if}
		{/foreach}
			{if $bs.payment}{break}{/if}
		{/foreach}
		{/foreach}
	</tbody>
</table>