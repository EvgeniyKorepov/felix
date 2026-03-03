{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb(NULL, {$service.name}, 2, true)}
{/block}


{block name=page}
{include file='bl_customer_portal/i18n.tpl'}

{assign var=service_menu value=$session->get_menu()}

{if $service.billing_scheme.billing_period_type}
    {call   name=print_period_unit2
            unit=$service.billing_scheme.billing_period_unit
            duration=$service.billing_scheme.billing_period_duration
            assign=billing_period}
{/if}

{$algo_max_sum= $promised_payment.service_params.algo_max_sum}

{capture name="service_info"}
	<h1>Подключить услугу &laquo;{$service.name}&raquo; ?</h1>
	<br>
	{if $algo_max_sum == 0 || $algo_max_sum == 1}
		<p>Если ваш баланс приближается к нулю, а возможности пополнить счет нет, воспользуйтесь услугой &laquo;{$service.name}&raquo;.</p>
		<p>Услуга позволяет активировать на счет временный платеж, который позволит вам пользоваться услугами даже при недостаточном для списания абонентской платы балансе.</p>
		<p>Вам нужно будет в течение <b>{$service.billing_scheme.billing_period_duration}</b> {$billing_period} пополнить лицевой счет на сумму обещанного платежа.<br>Если оплата не будет произведена вовремя, доступ к услугам <b>будет заблокирован</b>.
	{else if $algo_max_sum == 10}
		<p>При подключении услуги &laquo;{$service.name}&raquo; будет выполнен платеж по тарифному плану и подключенным услугам "с уходом в минус".</p>
		<p>Вам нужно будет в течение <b>{$service.billing_scheme.billing_period_duration}</b> {$billing_period} выполнить оплату, чтобы баланс лицевого счета стал <b>положительным или равным нулю</b>.<br>Если оплата не будет произведена вовремя, доступ к услугам <b>будет заблокирован</b>.
	{/if}
{/capture}


<form name="fm_service_attach" action="" method="post">
	<input type="hidden" name="action_id" value="{$service_menu.id}" >
	<input type="hidden" name="service_id" value="{$service.id}" >
	<input type="hidden" name="method" value="" >

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>Услуга</h1>
			</div>
			<div class="form">
				
				<input type="hidden" name="algo_max_sum" value="{$algo_max_sum}" >
				
				{if $promised_payment.error}
					<div class="form-group form-group-lg row">
						<div class="col-sm-12">
							{$smarty.capture.service_info}
							<br>
							<br>
							<br>
						</div>

						<div class="col-sm-12">
							<h2>К сожалению в даный момент услуга &laquo;{$service.name}&raquo; недоступна.</h2>
						</div>
					{if $promised_payment.error == 'minimal_balance'}
						<div class="col-sm-12">
							<p>Баланс лицевого счета меньше <b> {$promised_payment.service_params.minimal_balance} </b>{$currency[$session->personal_account.currency].sign}.</p>
						</div>
					{elseif $promised_payment.error == 'timely_payment'}
						<div class="col-sm-12">
							<p>Последняя задолженность не была погашена своевременно.</p>
						</div>
					{elseif $promised_payment.error == 'not_needed'}
						<div class="col-sm-12">
							<p>На лицевом счету достаточно денежных средств.</p>
						</div>
					{elseif $promised_payment.error == 'block'}
						<div class="col-sm-12">
							<p>Учетная запись заблокирована.</p>
						</div>
					{elseif $promised_payment.error == 'time_after_block'}
						<div class="col-sm-12">
							{$days= $promised_payment.service_params.time_after_block}
							<p>С момента финансовой блокировки учетной записи прошло более 
							<b> {$days} </b>{$tools->get_number_ending({$days},array('день','дня','дней'))}.</p>
						</div>
					{elseif $promised_payment.error == 'time_to_close'}
						<div class="col-sm-12">
							{$days= 0}
							{if $promised_payment.service_params.time_to_close}
							{$days= $promised_payment.service_params.time_to_close+0}
							{/if}
							{if $days == 0}
							<p>Расчетный период не закрыт.</p>
							{else}
							<p>До окончания текущего расчетного периода более чем 
							<b> {$days} </b>{$tools->get_number_ending({$days},array('день','дня','дней'))}.</p>
							{/if}
						</div>
					{/if}
					</div>
					<div class="row">
						<br><br><br>
					</div>
					<div class="error_form_panel" {if $mobile_app}style="padding: 0px"{/if}>
						<button name="btn_main_menu" type="button" class="btn btn-wide btn-primary">На Главную</button>
					
						<button name="btn_service_ctl" type="button" class="btn btn-wide btn-secondary"
						action_id=".account.service"
						>Опции и услуги</button>
						
					</div>
				{else}
					<div class="form-group form-group-lg row">
						<div class="col-sm-12">
							{$smarty.capture.service_info}
						</div>
					</div>
					
					{if $algo_max_sum == 0 || $algo_max_sum == 1}
						<div class="form-group form-group-lg row">
							<div class="col-sm-12">
								<h1><nobr>Доступная сумма: {$promised_payment.max_sum|round:2} {$currency[$session->personal_account.currency].sign}</nobr></h1>
								<input name="promised_payment_max_sum" value="{$promised_payment.max_sum}" type="hidden">
							</div>
						</div>
						<div class="form-group form-group-lg row">
							<label class="col-md-3 col-sm-4 form-control-label">Сумма платежа</label>
							<div class="col-md-3 col-sm-5">
								<div class="input-group">
									{if !$promised_payment.service_params.manual_sum}
										<input name="promised_payment_sum" type="hidden" value="{$promised_payment.max_sum}">
									{/if}
									<input name="promised_payment_sum" type="number" step="0.01" class="form-control" value="{$promised_payment.max_sum|round:2}" placeholder="" {if !$promised_payment.service_params.manual_sum}disabled{/if} >
									<span class="input-group-addon" style="border:none; background-color:transparent;"> {$currency[$session->personal_account.currency].sign}</span>
								</div>
							</div>
						</div>
					{else if $algo_max_sum == 10}
						<input name="promised_payment_sum" type="hidden" value="0">
					{else if $algo_max_sum == 20}
						<input name="promised_payment_sum" type="hidden" value="0">
					{/if}
					<div class="row">
						<br><br><br>
					</div>
					<div class="row">
						<div class="cell col-lg-12">
							<button name="btn_do_service_attach" type="button" class="btn btn-wide btn-primary" >Подключить</button>
							<button name="btn_cancel" type="button" class="btn btn-secondary btn-wide" >Отмена</button>
						</div>
					</div>
				{/if}
			</div>
		</div>
	</div>



</form>

{/block}



{block name=script}
		<script src="/templates/bl_customer_portal/service_attach.js"></script>
		<script src="/templates/service_promised_payment/service_attach.js"></script>
{/block}

