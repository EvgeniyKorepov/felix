{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb(NULL, {$tariff.name}, 2)}
{/block}



{block name=page}
{include file='bl_customer_portal/i18n.tpl'}

{assign var=tariff_menu value=$session->get_menu()}

{call 	name=print_period_unit 
		unit=$tariff.billing_scheme.billing_period_unit 
		duration=$tariff.billing_scheme.billing_period_duration
		assign=billing_period}

{if $tariff.billing_scheme.charge_period_type}
	{call 	name=print_period_unit 
			unit=$tariff.billing_scheme.charge_period_unit 
			duration=$tariff.billing_scheme.charge_period_duration
			assign=charge_period}
{/if}


<form name="fm_tariff_change" action="" method="post">
	<input type="hidden" name="action_id" value="{$tariff_menu.id}" >
	<input type="hidden" name="tariff_id" value="{$tariff.id}" >
	<input type="hidden" name="method" value="" >

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>{$tariff_menu.name}</h1>
			</div>
			<div class="form">
				<div class="row">
					<div class="cell col-lg-12">
						<h1>Подключить тариф &laquo;{$tariff.name}&raquo; ?</h1>
						<br>
						<table class="table table-hover">
							<tbody>
								<tr>
									<td>
										Стоимость подключения тарифного плана
									</td>
									<td style="width:50%;text-align:right;font-size:1.5rem; line-height:1.5rem">
										{$tariff_transition_cost= 0}
										{if $tariff_transition}
											{$tariff_transition_cost= $tariff_transition.price_transition}
										{/if}
										{$tariff_transition_cost} {$currency[$tariff.currency].sign}
									</td>
								</tr>
								<tr>
									<td>
										Абонентская плата за расчетный период
									</td>
									<td style="text-align:right;font-size:1.5rem; line-height:1.5rem">
										{$tariff.price_periodic|round:2} {$currency[$tariff.currency].sign}
									</td>
								</tr>
								<tr>
									<td>Расчетный период</td>
									<td style="text-align:right;font-size:1.5rem; line-height:1.5rem; white-space:nowrap">																
										{if $tariff.billing_scheme.billing_period_duration > 1}
											{$tariff.billing_scheme.billing_period_duration}
										{/if}
										{$billing_period}
									</td>
								</tr>
								{if $tariff.billing_scheme.charge_period_type}
								<tr>
									<td>Период списаний</td>
									<td style="text-align:right;font-size:1.5rem; line-height:1.5rem; white-space:nowrap">																
										{$tariff.billing_scheme.charge_period_duration}
										{$charge_period}										
									</td>
								</tr>
								{/if}
								<tr>
									<td>Порядок списания абонентской платы</td>
									<td style="text-align:right;">
										{if $tariff.billing_scheme.charge_period_type == 0}
											{if $tariff.billing_scheme.charge_method == 0}
											Списание абонентской платы выполняется в начале расчетного периода
											{else if $tariff.billing_scheme.charge_method == 1}
											Списание абонентской платы выполняется в конце расчетного периода
											{else if $tariff.billing_scheme.charge_method == 2}
											Резервирование суммы равной абонентской плате выполняется в начале расчетного периода, списание абонентской платы выполняется в конце расчетного периода
											{/if}
										{else}
											Списание абонентской платы выполняется в течение всего расчетного периода равными частями
										{/if}
									</td>
								</tr>
							</tbody>
							{if !$account.block && !$service_promised_payment}
							<tfoot>
								<tr>
                                	<td colspan="2" style="padding-top:15px"><b>Выберите метод смены тарифного плана</b>
                          				<div style="margin-top:30px">
	                                    	<label><input name="tariff_change_mode" type="radio" style="margin-right:8px" value="change_later" checked>Автоматически перейти на тариф &laquo;{$tariff.name}&raquo; в начале следующего расчетного периода.</label>
                                            <label><input name="tariff_change_mode" type="radio" style="margin-right:8px" value="change_now">Перейти на тариф &laquo;{$tariff.name}&raquo; немедленно. При этом текущий расчетный период будет закрыт и выполнен платеж по новому тарифу.</label>
											
                                        </div>
                                    </td>
                                </tr>
							</tfoot>
							{else if $service_promised_payment}
							<tfoot>
								<tr>
                                	<td colspan="2" style="padding-top: 30px;">
										<input name="tariff_change_mode" type="hidden" value="change_later" >
										<i class="fa fa-exclamation-triangle" style="margin-right: 8px;color: #ffa200;"></i> Подключена услуга &laquo;Обещанный платеж&raquo;. Смена тарифа недоступна.
                                    </td>
                                </tr>
							</tfoot>
							{/if}
						</table>
						<br>
						<br>
					</div>
				</div>

				<div class="row">
					<div class="cell col-lg-12">
						<button name="btn_do_tariff_change" type="button" class="btn btn-wide btn-primary" {if $service_promised_payment}disabled{/if} >Подключить</button>
						<button name="btn_cancel" type="button" class="btn btn-secondary btn-wide" >Отмена</button>
					</div>
				</div>

			</div>
		</div>
	</div>
</form>

{/block}

{block name=script}
		<script src="/templates/bl_customer_portal/tariff_change.js"></script>
{/block}
