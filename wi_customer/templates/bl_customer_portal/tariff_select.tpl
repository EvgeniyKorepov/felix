{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb()}
{/block}



{block name=page}
{include file='bl_customer_portal/i18n.tpl'}
{$menu= $session->get_menu()}
<form name="fm_tariff_select" action="" method="post">
	<input type="hidden" name="action_id" value=".account.tariff_select.tariff_info" >
	<input type="hidden" name="tariff_id" value="" >

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>{$menu.name}</h1>
			</div>
			<div class="form">
				<div class="row">
					<div class="cell col-lg-12">
						<h2 style="color:#4689fe;">Текущий тарифный план</h2>
						<table class="table table-hover">
							<thead>
								<tr>
									<th style="width:60%;">Тариф</th>
									<th style="width:35%;text-align:right;" class="hidden-xs-down">Абонентская плата</th>
									<th style="width:5%;"></th>
								</tr>
							</thead>
							<tbody>
							{$t= $tariff}
							{if $t}
								{call 	name=print_period_unit 
										unit=$t.billing_scheme.billing_period_unit 
										duration=$t.billing_scheme.billing_period_duration
										assign=billing_period}
								<tr style="cursor:pointer;" tariff_id="{$t.id}">
									<td style="padding:0;">
										<div class="tariff-row">
											<div class="tariff-icon">
												<i class="fa fa-calculator fa-3x" style="color:#4aa0ff;margin-top:-5px;"></i>
											</div>
											<div class="tariff-name-container">
												<div class="tariff-name">{$t.name}</div>
												<div class="tariff-comment">
													{if $t.info}
														{$t.info|nl2br}											
													{else}По данному тарифному плану детальная информация отсутствует{/if}
												</div>
												<div class="select-tariff-price-xs hidden-sm-up">
													<div>Абонентская плата:</div>
													<span>
														<nobr>{$t.price_periodic|round:2} {$currency[$t.currency].sign}
														<span style="padding:0 0">/</span>
														<span style="font-size:1rem;color:#4c4c4c;">
															{if $t.billing_scheme.billing_period_duration > 1}
																{$t.billing_scheme.billing_period_duration}
															{/if}
															{$billing_period}
														</nobr>
														</span>
													</span>
												</div>
											</div>
										</div>
									</td>
									<td class="select-tariff-price hidden-xs-down">
										<nobr>{$t.price_periodic|round:2} {$currency[$t.currency].sign}</nobr>
										<span style="padding:0 0">/</span>
										<span style="font-size:1rem;color:#4c4c4c;">
										<nobr>
											{if $t.billing_scheme.billing_period_duration > 1}
												{$t.billing_scheme.billing_period_duration}
											{/if}
											{$billing_period}
										</nobr>
										</span>
									</td>
									<td class="select-tariff-arrow">
										<i class="fa fa-angle-right"></i>
									</td>
								</tr>
							{/if}
							</tbody>
						</table>

						<br><br>

						<h2 style="color:#4689fe;">Доступные тарифные планы</h2>
						<table class="table table-hover">
							<thead>
								<tr>
									<th style="width:45%;">Тариф</th>
									<th style="width:25%;text-align:right;" class="hidden-xs-down">Стоимость перехода</th>
									<th style="width:25%;text-align:right;" class="hidden-xs-down">Абонентская плата</th>
									<th style="width:5%;"></th>
								</tr>
							</thead>
							<tbody>
							{foreach $pricelist_tariff as $pt}
							{$t= $pt.tariff}
							{if $session->account.account_tariff.tariff.id != $t.id}
								{call 	name=print_period_unit 
										unit=$t.billing_scheme.billing_period_unit 
										duration=$t.billing_scheme.billing_period_duration
										assign=billing_period}
								{$tariff_transition_cost= 0}
								{foreach $tariff_transition as $tt}
									{if $tt.to_tariff_id == $t.id}
										{$tariff_transition_cost= $tt.price_transition}
									{/if}
								{/foreach}
								<tr style="cursor:pointer;" tariff_id="{$t.id}">
									<td style="padding:0;">
										<div class="tariff-row">
											<!--div class="tariff-icon">
												<i class="fa fa-calculator fa-3x" style="color:#4aa0ff;margin-top:-5px;"></i>
											</div-->
											<div style="display:inline-block; padding-left:0.75rem">
												<div class="tariff-name">{$t.name}</div>
												<div class="tariff-comment">
													{if $t.info}
														{$t.info|nl2br}
													{else}По данному тарифному плану детальная информация отсутствует{/if}
												</div>
												<div class="select-tariff-price-xs hidden-sm-up">
													<div>Абонентская плата:</div>
													<span>
														<nobr>{$t.price_periodic|round:2} {$currency[$t.currency].sign}
														<span style="padding:0 0">/</span>
														<span style="font-size:1rem;color:#4c4c4c;">
															{if $t.billing_scheme.billing_period_duration > 1}
																{$t.billing_scheme.billing_period_duration}
															{/if}
															{$billing_period}
														</nobr>
														</span>
													</span>
												</div>
												<div class="select-tariff-change-xs hidden-sm-up">
													<div>Стоимость перехода:</div>
													<span>{$tariff_transition_cost} {$currency[$t.currency].sign}</span>
													<br>
												</div>
											</div>
										</div>
									</td>
									<td class="select-tariff-price hidden-xs-down"><nobr>{$tariff_transition_cost} {$currency[$t.currency].sign}</nobr></td>
									<td class="select-tariff-price hidden-xs-down">
										<nobr>{$t.price_periodic|round:2} {$currency[$t.currency].sign}</nobr>
										<span style="padding:0 0">/</span>
										<span style="font-size:1rem;color:#4c4c4c;">
										<nobr>
											{if $t.billing_scheme.billing_period_duration > 1}
												{$t.billing_scheme.billing_period_duration}
											{/if}
											{$billing_period}
										</nobr>
										</span>
									</td>
									<td class="select-tariff-arrow">
										<i class="fa fa-angle-right"></i>
									</td>
								</tr>
							{/if}
							{/foreach}
							</tbody>
						</table>

					</div>
				</div>
			</div>
		</div>
	</div>
</form>

{/block}



{block name=script}
		<script src="/templates/bl_customer_portal/tariff_select.js"></script>
{/block}

