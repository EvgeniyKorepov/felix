{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{if $account_service}
		{$service= $account_service.service}
	{/if}

	{$breadcrumb= $session->get_breadcrumb(NULL, {$service.name}, 2)}
{/block}


{block name=page}
{include file='common/i18n/i18n.tpl'}
{include file='bl_customer_portal/i18n.tpl'}

{assign var=service_menu value=$session->get_menu()}

{if $account_service}
	{if $account_service.billing_period_id}
		{call name=date_literal assign=date_finish date=$account_service.billing_period.date_finish}
	{else}
		{call name=date_literal assign=date_finish date=$session->account.account_tariff.billing_period.date_finish}
	{/if}
{/if}

{$algo_max_sum= $service_promised_payment_params.algo_max_sum}

<form name="fm_service_info" action="" method="post">
	<input type="hidden" name="action_id" value="{$service_menu.id}" >
	<input type="hidden" name="service_id" value="{$service.id}" >
	<input type="hidden" name="account_service_id" value="{$account_service_id}" >
	<input type="hidden" name="method" value="" >

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>Услуга</h1>
			</div>
			<div class="form">
				<div class="form-group form-group-lg row">
					<div class="col-sm-12">
						<h1>{$service.name}</h1>
						<br>
						{if $algo_max_sum == 0 || $algo_max_sum == 1}
							<p>Если ваш баланс приближается к нулю, а возможности пополнить счет нет, воспользуйтесь услугой «Обещанный платеж».</p>
							<p>Услуга позволяет активировать на счет временный платеж, который позволит вам пользоваться услугами даже при недостаточном для списания абонентской платы балансе.</p>
						{else if $algo_max_sum == 10}
						{/if}
					</div>
				</div>
				{if $account_service}
					{if $algo_max_sum == 0 || $algo_max_sum == 1}
					<div class="form-group form-group-lg row">
						<div class="col-sm-12">
							<h1>Активированы обещанные платежи на общую сумму: {$promised_payment_sum|round:2} {$currency[$session->personal_account.currency].sign}</h1>
							<br>
							<p>Мы всегда рады помочь нашим абонентам. Не забудьте, что срок действия обещанного платежа заканчивается <b>{$date_finish}</b>.<br>Если оплата не будет произведена вовремя, доступ к услугам <b>будет заблокирован</b>.</p>
						</div>
					</div>
					<table class="table">
						<thead>
							<tr>
								<th style="width:40%;">Сумма</th>
								<th style="width:30%;">Дата подключения</th>
								<th style="width:30%;">Оплатить до</th>
							</tr>
						</thead>
						<tbody>
						{foreach $promised_payment as $pp}
							<tr>
								<td>{$pp.payment.sum|round:2} {$currency[$session->personal_account.currency].sign}</td>
								<td>{call name=date_literal date=$pp.payment.date_add}</td>
								<td>{$date_finish}</td>
							</tr>
						{/foreach}
						</tbody>
					</table>
					{else if $algo_max_sum == 10}
						{$balance=$session->personal_account.balance|round:2}
						{if $balance > 0}{$balance= 0}{else}{$balance=-$balance}{/if}
						<p>Услуга &laquo;{$service.name}&raquo; подключена.</p>
						<p>Сумма к оплате: <b>{$balance} {$currency[$session->personal_account.currency].sign}</b></p>
					{else if $algo_max_sum == 20}
						<p>Услуга &laquo;{$service.name}&raquo; подключена.</p>
					{/if}
				{else}
				{/if}
				<div class="row">
					<br><br><br>
				</div>
				<div class="row">
					<div class="cell col-lg-12">
						<button name="btn_service_ctl" type="button" class="btn btn-secondary"
						action_id=".account.service"
						>Опции и услуги</button>
					</div>
				</div>

			</div>
		</div>
	</div>



</form>

{/block}



{block name=script}
		<script src="/templates/bl_customer_portal/service_info.js"></script>
{/block}

