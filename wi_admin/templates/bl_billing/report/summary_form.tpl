{include file="common/i18n/i18n.tpl"}

{function name=customer_summary_delta}
	{if isset($customer_summary[$delta_type][$summary_type])}
		{$e=$customer_summary.now[$summary_type]}
		{$b=$customer_summary[$delta_type][$summary_type]}
		{$delta=$e-$b}
		{if $b > 0}{$percent=($e-$b)*100/$b}{else}{$percent= '-'}{/if}
		{if $delta > 0}{$sign='+'}{else}{$sign=''}{/if}
		{$sign}{$delta} {if $percent != '-'}({$sign}{$percent|floatval|round:0}%){/if}<i style="margin-left:8px;margin-bottom: 2px;float:right" class="fa fa-lg fa-caret-{if $delta > 0}up{else if $delta < 0}down{/if} {if $invert}invert{/if}"></i>
	{/if}
{/function}

{function name=payment_summary_delta}
	{if isset($payment_summary[$currency][$oper][$delta_type][$summary_type])}
		{$e=$payment_summary[$currency][$oper].month[$summary_type]|intval}
		{$b=$payment_summary[$currency][$oper][$delta_type][$summary_type]|intval}
		{$delta= $e-$b}
		{if $b > 0}{$percent=($e-$b)*100/$b}{else}{$percent= '-'}{/if}
		{if $delta > 0}{$sign='+'}{else}{$sign=''}{/if}
		{$sign}{$delta|intval|number_format:0:",":" "} {if $percent != '-'}({$sign}{$percent|floatval|round:0}%){/if}<i style="margin-left:8px;margin-bottom: 2px;float:right" class="fa fa-lg fa-caret-{if $delta > 0}up{else if $delta < 0}down{/if} {if $invert}invert{/if}"></i>
	{/if}
{/function}

{$cd_previous_year_by_month= []}
{$cd_current_year_by_month= []}

{if $customer_dynamics.previous_year_by_month}{$cd_previous_year_by_month= $customer_dynamics.previous_year_by_month}{/if}
{if $customer_dynamics.current_year_by_month}{$cd_current_year_by_month= $customer_dynamics.current_year_by_month}{/if}

{$pd_previous_year_by_month= []}
{$pd_current_year_by_month= []}

{if $payment_dynamics.previous_year_by_month}{$pd_previous_year_by_month= $payment_dynamics.previous_year_by_month}{/if}
{if $payment_dynamics.current_year_by_month}{$pd_current_year_by_month= $payment_dynamics.current_year_by_month}{/if}

<div id="{$win_id}" class="window modal-fullscreen" ctl="summary_form">


<script>
	{literal}
		Highcharts.theme = {
			
			colors: ['#7cb5ec', '#f44e50'],
			
			chart: {
				
			},
			title: {
				style: {
					color: '#000',
					font: 'bold 16px "Trebuchet MS", Verdana, sans-serif'
				}
			},
			subtitle: {
				style: {
					color: '#666666',
					font: 'bold 12px "Trebuchet MS", Verdana, sans-serif'
				}
			},
		
			legend: {
				itemStyle: {
					font: '9pt Trebuchet MS, Verdana, sans-serif',
					color: 'black'
				},
				itemHoverStyle:{
					color: 'gray'
				},
				backgroundColor: '#FFFFFF'  
			},
			yAxis: {
				stackLabels: {
					enabled: true,
					style: {
						fontWeight: 'bold',
						color: '#777777'
					}
				}
			},

		};
		
		Highcharts.setOptions(Highcharts.theme);
	{/literal}
</script>


	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Сводный отчет</h4>
			</div>

			<div class="modal-body">
				<form name="fm_summary" class="form-horizontal" >

					<div class="row">
						<div class="col-lg-6 col-md-12 form-section">
							<div class="form-section-name2">Абонентская база</div>
							<table class="table table-bordered table-striped table-report">
								<thead>
									<tr>
										<td width="34%"></td>
										<td width="22%">Кол-во</td>
										<td width="22%">&Delta; Месяц</td>
										<td width="22%">&Delta; Год</td>
									</tr>
								</thead>
								<tbody>
									<tr>
										<td>Всего абонентов в базе</td>
										<td>{$customer_summary.now.total}</td>
										<td>{call name=customer_summary_delta delta_type='month_before' summary_type='total'}</td>
										<td>{call name=customer_summary_delta delta_type='year_before' summary_type='total'}</td>
									</tr>
									<tr>
										<td style="padding-left:50px">Активных абонентов</td>
										<td>{$customer_summary.now.active}</td>
										<td>{call name=customer_summary_delta delta_type='month_before' summary_type='active'}</td>
										<td>{call name=customer_summary_delta delta_type='year_before' summary_type='active'}</td>
									</tr>
									<tr>
										<td style="padding-left:50px">Неактивных абонентов</td>
										<td>{$customer_summary.now.inactive}</td>
										<td>{call name=customer_summary_delta delta_type='month_before' summary_type='inactive' invert=1}</td>
										<td>{call name=customer_summary_delta delta_type='year_before' summary_type='inactive' invert=1}</td>
									</tr>
								</tbody>
							</table>
						</div>
						<div class="col-lg-6 col-md-12 form-section">
							<div class="form-section-name2">Динамика абонентской базы за год</div>
							<div name="chart0_container" style="min-width: 310px; min-height: 300px; margin: 0 auto"></div>
							<script>
							{literal}
								var chart_options= [];
								chart_options[0]= {
									chart: {
									},
									title: {
										text: "",
										y: 20
									},
									legend: {
										layout: 'vertical',
										align: 'left',
										verticalAlign: 'top',
										x: 100,
										y: 10,
										floating: true,
										borderWidth: 1,
									},
									xAxis: {
										crosshair: {},
										categories: [
											{/literal}
											 	{if $cd_previous_year_by_month|@count <= $cd_current_year_by_month|@count}
													{foreach $cd_current_year_by_month as $d}
														"{call name=date_month month=$d.day_number|substr:4:2|intval}",
													{/foreach}
												{else}
													{foreach $cd_previous_year_by_month as $d}
														"{call name=date_month month=$d.day_number|substr:4:2|intval}",
													{/foreach}
												{/if}
											{literal}
											 ]
									},
									yAxis: {
										title: {
											text: 'Число абонентов'
										}
									},
									tooltip: {
										shared: true,
										valueSuffix: '' // абонентов
									},
									credits: {
										enabled: false
									},
									plotOptions: {

									},
									series: [
										{
											name: 'Активные {/literal}{$b=$cd_current_year_by_month[0].day_number|substr:0:4}{$e=$cd_current_year_by_month[$cd_current_year_by_month|@count-1].day_number|substr:0:4}{if $b != $e}{$b}-{$e}{else}{$b}{/if}{literal}',
											type: 'spline',
											data: [
												{/literal}
													{foreach $cd_current_year_by_month as $d}
														{$d.block[0]},
													{/foreach}
												 {literal}
											]
										}{/literal}{if $cd_previous_year_by_month|@count}{literal}
										,{
											name: 'Активные {/literal}{$b=$cd_previous_year_by_month[0].day_number|substr:0:4}{$e=$cd_previous_year_by_month[$cd_previous_year_by_month|@count-1].day_number|substr:0:4}{if $b != $e}{$b}-{$e}{else}{$b}{/if}{literal}',
											type: 'spline',
											data: [
												{/literal}
												 	{$a=$cd_current_year_by_month|@count}
													{$b=$cd_previous_year_by_month|@count}
												 	{$delta=$a-$b}
												 	{if $delta > 0}
														{for $i=1 to $delta}
														'',
														{/for}
													{/if}
													{foreach $cd_previous_year_by_month as $d}
														{$d.block[0]},
													{/foreach}
												 {literal}
											]
										}{/literal}{/if}{literal}										
									]			
								};
							{/literal}
							</script>

						</div>

					</div>

					<div class="row">
						<div class="col-lg-6 col-md-12 form-section">
							<div class="form-section-name2">Платежи за 30 дней</div>
							{foreach $payment_summary as $currency_id => $summary}
							<table class="table table-bordered table-striped table-report">
								<thead>
									<tr>
										<td width="34%">{$currency[$currency_id].sign}</td>
										<td width="22%">Значение</td>
										<td width="22%">&Delta; 30 дней</td>
										<td width="22%">&Delta; Год</td>
									</tr>
								</thead>
								<tbody>
									<tr>
										<td>Сумма пополнений за 30 дней</td>
										<td>{$summary[1].month.sum|intval|number_format:0:",":" "}</td>
										<td>{call name=payment_summary_delta delta_type='month_before' summary_type='sum' currency=$currency_id oper=1}</td>
										<td>{call name=payment_summary_delta delta_type='year_before' summary_type='sum' currency=$currency_id oper=1}</td>
									</tr>
									<tr>
										<td>Среднее пополнение</td>
										<td>{$summary[1].month.average|intval|number_format:0:",":" "}</td>
										<td>{call name=payment_summary_delta delta_type='month_before' summary_type='average' currency=$currency_id oper=1}</td>
										<td>{call name=payment_summary_delta delta_type='year_before' summary_type='average' currency=$currency_id oper=1}</td>
									</tr>
									<tr>
										<td>Количество пополнений</td>
										<td>{$summary[1].month.count}</td>
										<td>{call name=payment_summary_delta delta_type='month_before' summary_type='count' currency=$currency_id oper=1}</td>
										<td>{call name=payment_summary_delta delta_type='year_before' summary_type='count' currency=$currency_id oper=1}</td>
									</tr>
									
									<tr style="border-top:2px solid #ddd">
										<td>Сумма списаний за 30 дней</td>
										<td>{$summary[-1].month.sum|intval|number_format:0:",":" "}</td>
										<td>{call name=payment_summary_delta delta_type='month_before' summary_type='sum' currency=$currency_id oper=-1}</td>
										<td>{call name=payment_summary_delta delta_type='year_before' summary_type='sum' currency=$currency_id oper=-1}</td>
									</tr>
									<tr>
										<td>Среднее списание</td>
										<td>{$summary[-1].month.average|intval|number_format:0:",":" "}</td>
										<td>{call name=payment_summary_delta delta_type='month_before' summary_type='average' currency=$currency_id oper=-1}</td>
										<td>{call name=payment_summary_delta delta_type='year_before' summary_type='average' currency=$currency_id oper=-1}</td>
									</tr>
									<tr>
										<td>Количество списаний</td>
										<td>{$summary[-1].month.count}</td>
										<td>{call name=payment_summary_delta delta_type='month_before' summary_type='count' currency=$currency_id oper=-1}</td>
										<td>{call name=payment_summary_delta delta_type='year_before' summary_type='count' currency=$currency_id oper=-1}</td>
									</tr>

								</tbody>
							</table>
							{/foreach}
						</div>
						<div class="col-lg-6 col-md-12 form-section">
							<div class="form-section-name2">Динамика платежей за год</div>
							<div name="chart1_container" style="min-width: 310px; min-height: 300px; margin: 0 auto"></div>
							<script>
							{literal}
								chart_options[1]= {
									chart: {
									},
									title: {
										text: "",
										y: 20
									},
									legend: {
										layout: 'vertical',
										align: 'left',
										verticalAlign: 'top',
										x: 100,
										y: 10,
										floating: true,
										borderWidth: 1,
									},
									xAxis: {
										crosshair: {},
										categories: [
											{/literal}
											 	{if $pd_previous_year_by_month|@count <= $pd_current_year_by_month|@count}
													{foreach $pd_current_year_by_month as $d}
														"{call name=date_month date=$d.date}",
													{/foreach}
												{else}
													{foreach $pd_previous_year_by_month as $d}
														"{call name=date_month date=$d.date}",
													{/foreach}
												{/if}
											{literal}
										]
									},
									yAxis: {
										title: {
											text: 'Сумма пополнений'
										}
									},
									tooltip: {
										shared: true,
										valueSuffix: ' {/literal}{$currency[$currency_id].sign}{literal}'
									},
									credits: {
										enabled: false
									},
									plotOptions: {

									},
									series: [
										{
											name: 'Пополнения {/literal}{$b=$pd_current_year_by_month[0].date|date_format:'%Y'}{$e=$pd_current_year_by_month[$pd_current_year_by_month|@count-1].date|date_format:'%Y'}{if $b != $e}{$b}-{$e}{else}{$b}{/if}{literal}',
											type: 'spline',
											data: [
												{/literal}
													{for $i=0 to ($pd_current_year_by_month|@count-2)}
														{$pd_current_year_by_month[$i].sum|floatval|round:0},
													{/for}
													 	{literal}{
															dataLabels: {
																			enabled: true,
																			align: 'left',
																			style: {
																				fontWeight: 'normal'
																			},
																			x: -40,
																			y: -25,
																			verticalAlign: 'top',
																			overflow: true,
																			crop: false,
																			format: '∑ за 30 дней'
																		}, 
															y: {/literal}{$summary[1].month.sum|floatval|round:0}{literal} }{/literal}
													 {literal}
											],
											zoneAxis: 'x',
											zones: [{
												value: {/literal}{$pd_current_year_by_month|@count-2}{literal}
											}, {
												dashStyle: 'dot'
											}]													 
										}{/literal}{if $pd_previous_year_by_month|@count}{literal}
										,{
											name: 'Пополнения {/literal}{$b=$pd_previous_year_by_month[0].date|date_format:'%Y'}{$e=$pd_previous_year_by_month[$pd_previous_year_by_month|@count-1].date|date_format:'%Y'}{if $b != $e}{$b}-{$e}{else}{$b}{/if}{literal}',
											type: 'spline',
											data: [
												{/literal}
												 	{$a=$pd_current_year_by_month|@count}
													{$b=$pd_previous_year_by_month|@count}
												 	{$delta=$a-$b}
												 	{if $delta > 0}
														{for $i=1 to $delta}
														'',
														{/for}
													{/if}

													{foreach $pd_previous_year_by_month as $d}
														{$d.sum|floatval|round:0},
													{/foreach}
												 {literal}
											]
										}{/literal}{/if}{literal}

									]			
								};
							{/literal}
							</script>

						</div>

					</div>
				
				</form>
			</div>
		</div>
	</div>
</div>
