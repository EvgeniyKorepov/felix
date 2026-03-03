
{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$payment_limit_rows
	limit_offset=$payment_limit_offset
	rows_count=($payment_total.pay_in.count+$payment_total.pay_out.count)

	assign=page_numbers
}

{$column= $admin_settings_payment_table.column}


<div class="col-xs-12" >

<table class="table table-frame table-hover table-bordered">
	<thead>
		<tr>
			{if $column['payment.id']}<td style="width:80px">ID</td>{/if}
			{if $column['payment.date_add']}<td style="width:80px"><nobr>Дата/Время</nobr></td>{/if}
			{if $column['payment.sum']}<td style="width:150px">Поступило</td>{/if}
			{if $column['payment.sum']}<td style="width:150px">Списано</td>{/if}
			{if $column['payment.balance']}<td style="width:150px">Баланс</td>{/if}
			{if $column['payment.payment_type']}<td>Тип платежа</td>{/if}
			{if $column['payment.oper']}<td class="hidden-sm">Тип операции</td>{/if}
			{if $column['payment.account']}<td>Учетная запись</td>{/if}
			{if $column['payment.personal_account']}<td>Лицевой счет</td>{/if}
			{if $column['payment.initiator']}<td>Инициатор</td>{/if}
			{if $column['payment.receipt_status']}<td>Фискальный чек</td>{/if}
			{if $column['payment.edit']}<td style="width:40px;"></td>{/if}
		</tr>
	</thead>
	<tbody>
	{foreach $payment as $p}
	<tr {if $p.deleted}style="color:#999999"{/if}>
		{if $column['payment.id']}
			<td>{$p.id}</td>
		{/if}
		{if $column['payment.date_add']}
			<td>{$p.date_add|date_format:$i18n.date_format.date}&nbsp;<sup>{$p.date_add|date_format:$i18n.date_format.time}</sup>&nbsp;&nbsp;</td>
		{/if}
		{if $column['payment.sum']}
			<td{if $p.oper == 1} style="background-color:{if !$p.deleted}{if $p.payment_type.virtual_money}#fbf4d9{else}#ebfbd9{/if}{else}#f8f8f8{/if}; padding-left:30px; padding-right:30px;"{/if}>
			{if $p.oper == 1}+&nbsp;<b>{if !$p.deleted}{$p.sum|round:2}{else}{$p.deleted_sum|round:2}{/if}</b>&nbsp;{$currency[$p.personal_account.currency].short_name}{if $p.deleted}&nbsp;-&nbsp;удалено{/if}{/if}
		</td>
		{/if}
		{if $column['payment.sum']}
		<td{if $p.oper == -1} style="background-color:{if !$p.deleted}{if $p.payment_type.virtual_money}#fbedfe{else}#edf7fe{/if}{else}#f8f8f8{/if}; padding-left:30px; padding-right:30px;"{/if}>
			{if $p.oper == -1}-&nbsp;<b>{if !$p.deleted}{$p.sum|round:2}{else}{$p.deleted_sum|round:2}{/if}</b>&nbsp;{$currency[$p.personal_account.currency].short_name}{if $p.deleted}&nbsp;-&nbsp;удалено{/if}{if $p.discount_status == 1}<a class="payment-discount-info-link" payment_id="{$p.id}"><i class="fa fa-percent fa-{if !$p.deleted}blue-{/if}gray pull-right" style="margin-right: -19px;margin-top: 3px;"></i></a>{/if}{/if}
		</td>
		{/if}
		{if $column['payment.balance']}
		<td style="padding-left:30px; padding-right:30px;{if $p.balance < 0}background-color:#FFDDDD{/if}">
			{$b=$p.balance}{if $p.balance < 0}{$b=-$b}{/if}
			{if $p.balance < 0}-&nbsp;{/if}<b>{$b|round:2}</b>&nbsp;{$currency[$p.personal_account.currency].short_name}
		</td>
		{/if}
		{if $column['payment.payment_type']}
		<td>
			{$extra_info= 0}
			{if $p.oper == -1}{$extra_info= 1}{/if}
			{if $extra_info}
				<div onclick="" class="payment-extra-info-link pay_out" style="width:100%; display:table;">
					<div style="display:table-cell;width:95%">
						<span>
						{$p.payment_type.name}
						{if $p.payment_type.id > -1000}
							{if $p.service.id} &laquo;<b>{$p.service.name}</b>&raquo;
							{else}
								{if $p.tariff.id}
									&laquo;<b>{$p.tariff.name}</b>&raquo;
								{/if}
							{/if}
						{/if}
						</span>
						{if $p.comment}
							<i class="comment">{$p.comment}</i>
						{/if}
					</div>
					<div style="display:table-cell; vertical-align:middle;">
					<i class="fa fa-angle-down"></i>
					<i class="fa fa-angle-up"></i>
					</div>
				</div>
	
				<div class="payment-extra-info" style="margin-top:20px;" >
				{if $p.oper == -1}
					{if $p.tariff.id}
						<div><span>Тариф:</span> {$p.tariff.name}</div>
					{/if}
					{if $p.service.id}
						<div><span>Услуга:</span> {$p.service.name}</div>
					{/if}
					{if $p.billing_period.id}
						<div><span>Расчетный период:</span>
						{$p.billing_period.date_open|date_format:$i18n.date_format.date}
							<sup>{$p.billing_period.date_open|date_format:$i18n.date_format.time}</sup>
						&nbsp;&ndash;&nbsp;
							{if $p.billing_period.status}
								{$p.billing_period.date_finish|date_format:$i18n.date_format.date}
									<sup>{$p.billing_period.date_finish|date_format:$i18n.date_format.time}</sup>
							{else}
								{$p.billing_period.date_close|date_format:$i18n.date_format.date}
									<sup>{$p.billing_period.date_close|date_format:$i18n.date_format.time}</sup>
							{/if}
							{if $p.billing_period.delta}
									<nobr>
								{$d=$p.billing_period.delta}
								&nbsp;&nbsp;( {if $d < 0}{$d=-$d}сокращен на{else}продлен на{/if}&nbsp;
								{assign var=duration value=(($d/86400)|round:0)}
								{if $duration}
									{$duration} {$tools->get_number_ending({$duration},array('день','дня','дней'))}
								{else}
									{assign var=duration value=(($d/3600)|round:0)}
									{if $duration}
										{$duration} {$tools->get_number_ending({$duration},array('час','часа','часов'))}
									{else}
										{assign var=duration value=(($d/60)|round:0)}
										{if $duration}
											{$duration} {$tools->get_number_ending({$duration},array('минута','минуты','минут'))}
										{else}
											меньше минуты
										{/if}
									{/if}
								{/if})</nobr>
													
							{/if}
							{if $p.billing_period.comment}
								<i class="comment">{$p.billing_period.comment}</i>
							{/if}
						</div>
					{/if}
					{if $p.discount_status == 1}
						<div><span>Скидка:</span> {$p.discount_sum|round:2} {$currency[$p.personal_account.currency].short_name}
						<a class="payment-discount-info-link" payment_id="{$p.id}"><i class="fa fa fa-info-circle" style="margin-left: 8px;"></i></a>
						</div>
					{/if}
				{/if}
				</div>
			{else}
				<span class="payment-extra-info-link pay_in" payment_id="{$p.id}">{$p.payment_type.name}</span>
				{if $p.comment}
					<i class="comment">{$p.comment}</i>
				{/if}
			{/if}
		</td>
		{/if}
		{if $column['payment.oper']}
		<td class="hidden-sm"><nobr>{if $p.oper == 1}Пополнение счета{elseif $p.oper == -1}Списание{/if}</nobr></td>
		{/if}
		{if $column['payment.account']}
		<td>{if $p.oper == -1}
				{if $p.account.name}
					{$p.account.name}
				{else if $p.account.account_type}
					{$account_type[$p.account.account_type].name}
				{else}ID: {$p.account.id}
				{/if}
				{if $p.account.comment}
					<i class="comment">{$p.account.comment}</i>
				{/if}
			{/if}
		</td>
		{/if}
		{if $column['payment.personal_account']}
		<td>{$p.personal_account.num}{if $p.personal_account.comment}<i class="comment">{$p.personal_account.comment}</i>{/if}</td>
		{/if}
		{if $column['payment.initiator']}
		<td>
			{$initiator_type[$p.initiator_type]}
			{if $p.initiator_type == 1}
				(&nbsp;{if $p.admin.name}{$p.admin.name}{else}{$p.admin.login}{/if}&nbsp;)
			{/if}
		</td>
		{/if}
		{if $column['payment.receipt_status']}
		<td>
			{if $p.receipt_status}
				{$receipt_status[$p.receipt_status].name}
			{/if}
		</td>
		{/if}
		{if $column['payment.edit']}
		<td><a name="edit_payment" payment_id="{$p.id}" class="pull-right"><i class="fa fa-pencil-square-o"></i></a></td>
		{/if}
	</tr>
	{/foreach}
	</tbody>
</table>

</div>

<div class="col-xs-12">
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
	<div class="pull-right limit_rows" {if $page_numbers.pages_count <= 1}style="margin-right:15px;"{/if}>
		<div class="form-group" style="padding: 20px 0;">
			<div class="input-group col-xs-12">
				<input type="hidden" name="payment_limit_offset" value="{$payment_limit_offset}" >
				<span class="input-group-addon" style="background-color: transparent; border: none;">
					<label class="control-label" style="padding-top:0;" >Записей на странице</label>
				</span>
				<select
					name="payment_limit_rows" class="form-control">
					{foreach array(10,20,100,200,500) as $i}
						<option value="{$i}"{if $payment_limit_rows == $i}selected{/if}>{if $i}{$i}{else}все записи{/if}</option>
					{/foreach}
				</select>
			</div>
		</div>
	</div>
</div>





