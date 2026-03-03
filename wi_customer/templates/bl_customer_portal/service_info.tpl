{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{if $account_service}
		{$service= $account_service.service}
	{/if}

	{$breadcrumb= $session->get_breadcrumb(NULL, {$service.name}, 2)}
	{*assign var=breadcrumb value=$session->get_breadcrumb(NULL, {$service.name}, 2, true)*}
{/block}



{block name=page}
{include file="common/i18n/i18n.tpl"}
{include file='bl_customer_portal/i18n.tpl'}

{$service_menu= $session->get_menu()}

{if $account_service}
	{$service= $account_service.service}
{/if}

{if $service.billing_scheme_id} {$billing_scheme= $service.billing_scheme}
{else} {$billing_scheme= $tariff.billing_scheme}
{/if}

{if $billing_scheme.billing_period_type}
	{call 	name=print_period_unit 
			unit=$billing_scheme.billing_period_unit 
			duration=$billing_scheme.billing_period_duration
			assign=billing_period}
{/if}

{if $billing_scheme.charge_period_type}
	{call 	name=print_period_unit 
			unit=$billing_scheme.charge_period_unit 
			duration=$billing_scheme.charge_period_duration
			assign=charge_period}
{/if}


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
            {if $service_attach || $service_detach}
                <div class="success_message">
                    <h2>Операция успешно завершена</h2>
					<p>
                    {if $service_attach}
                    Услуга &laquo;{$attached_service.name}&raquo; была успешно подключена.
                    {/if}
                    {if $service_detach}
                    Услуга &laquo;{$detached_service.name}&raquo; была успешно отключена.
                    {/if}
					</p>
                </div>
            {/if}
			<div class="form">
				<div class="row">
					<div class="cell col-lg-12">
						{block name=service_info}
						<h1>{$service.name}</h1>
						<br>
						<table class="table">
							<tbody>

								<tr>
									<td>
										Статус подключения
									</td>
									<td>
										{if $account_service}
											<div style="font-size:1.5rem; line-height:1.5rem; display:inline;">
											Услуга подключена
											</div>
											<div style="color:#888;padding-left: 20px; display:inline;">
											{$account_service.date_attach|date_format:$i18n.date_format.date}
											&nbsp;в&nbsp;
											{$account_service.date_attach|date_format:$i18n.date_format.time}
											</div>
										{else}
											<div style="font-size:1.5rem; line-height:1.5rem">
											Услуга не подключена
											</div>
										{/if}
									</td>
								</tr>
								{if !$account_service}
								<tr>
									<td>
										Стоимость подключения услуги
									</td>
									<td style="font-size:1.5rem; line-height:1.5rem">
										{$service.price_attach|round:2} {$currency[$service.currency].sign}
									</td>
								</tr>
								{/if}
								<tr>
									<td style="width:50%;">
									Абонентская плата
									</td>
									<td style="font-size:1.5rem; line-height:1.5rem">
										{$service.price_periodic|round:2} {$currency[$service.currency].sign}
									</td>
								</tr>

								<tr>
									<td>Расчетный период услуги</td>
									{if $service.billing_scheme.billing_period_type}
									<td style="font-size:1.5rem; line-height:1.5rem; white-space:nowrap">
										{if $service.billing_scheme.billing_period_duration > 1}
											{$service.billing_scheme.billing_period_duration}
										{/if}
										{$billing_period}
									</td>
									{else}
									<td>
										Расчетный период услуги равен расчетному периоду подключенного тарифного плана
									</td>
									{/if}
								</tr>

								{if $service.price_periodic}
								{if $billing_scheme.charge_period_type}
								<tr>
									<td>Период списаний</td>
									<td style="font-size:1.5rem; line-height:1.5rem; white-space:nowrap">																
										{$billing_scheme.charge_period_duration}
										{$charge_period}										
									</td>
								</tr>
								{/if}
								{/if}

								{if $service.price_periodic}
								<tr>
									<td>Порядок списания абонентской платы</td>
									<td style="">
										{if $billing_scheme.charge_period_type == 0}
											{if $billing_scheme.charge_method == 0}
											Списание абонентской платы выполняется в начале расчетного периода услуги
											{else if $billing_scheme.charge_method == 1}
											Списание абонентской платы выполняется в конце расчетного периода услуги
											{else if $billing_scheme.charge_method == 2}
											Резервирование суммы равной абонентской плате выполняется в начале расчетного периода, списание абонентской платы выполняется в конце расчетного периода
											{/if}
										{else}
											Списание абонентской платы выполняется в течение всего расчетного периода равными частями
										{/if}
									</td>
								</tr>
								{/if}

								{if $service.info}
								<tr>
									<td>Описание</td>
									<td>
										{assign var="br" value=$service.info|strpos:"\n"}
										{if $br}
											{$service.info|substr:0:$br}
											<span class="object-info-min">
												...
											</span>
											<span class="object-info-more">
												ещё
											</span>
											<span class="object-info-extra">
												{$service.info|substr:($br+1)|nl2br}
											</span>
											<span class="object-info-less">
												свернуть
											</span>
										{else}
											{$service.info}
										{/if}											
									</td>
								</tr>
                                {/if}
								
								{block name=extended_service_info}{/block}

							</tbody>
							<tfoot>
								<tr></tr>
							</tfoot>
						</table>
                        {block name=bottom_service_info}{/block}
						<br>
						<br>
						{/block}
					</div>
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

