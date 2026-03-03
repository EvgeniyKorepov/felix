{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb(NULL, {$service.name}, 2, true)}
{/block}



{block name=page}
{include file='bl_customer_portal/i18n.tpl'}

{assign var=service_menu value=$session->get_menu()}

{if $service.billing_scheme_id} {assign var=billing_scheme value=$service.billing_scheme}
{else} {assign var=billing_scheme value=$tariff.billing_scheme}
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
				<div class="row">
					<div class="cell col-lg-12">
						<h1>Подключить услугу &laquo;{$service.name}&raquo; ?</h1>
						<br>
						<table class="table">
							<tbody>

								<tr>
									<td>
										Стоимость подключения услуги
									</td>
									<td style="font-size:1.5rem; line-height:1.5rem">
										{$service.price_attach|round:2} {$currency[$service.currency].sign}
									</td>
								</tr>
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
								
								{block name=service_options}{/block}

							</tbody>
							<tfoot>
								<tr></tr>
							</tfoot>
						</table>
                        {block name=bottom_service_info}{/block}
						<br>
						<br>
					</div>
				</div>
				<div class="row">
					<div class="cell col-lg-12">
						{block name=buttons}
						<button name="btn_do_service_attach" type="button" class="btn btn-wide btn-primary" >Подключить</button>
						<button name="btn_cancel" type="button" class="btn btn-secondary btn-wide" >Отмена</button>
						{/block}
					</div>
				</div>
			</div>
		</div>
	</div>
</form>

{/block}



{block name=script}
		<script src="/templates/bl_customer_portal/service_attach.js"></script>
{/block}

