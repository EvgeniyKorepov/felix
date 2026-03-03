
{include file="common/i18n/i18n.tpl"}

<script>
	{literal}
		Highcharts.theme = {

			colors: ['#7cb5ec', '#434348'],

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
			tooltip: {
				hideDelay: 100
			},

		};
		
		Highcharts.setOptions(Highcharts.theme);
	{/literal}
</script>




<!--div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>{$report.name}
</div-->

<div class="row">
	<div class="col-lg-3 col-md-4 col-sm-12">
		<table name="chart_table" class="table table-bordered table-striped table-sortable" style="margin-bottom:0; margin-top:30px;">
			<thead>
			<tr>
				<td width="33%">Дата</td>
				<td width="33%">Сумма ({$currency[$report.currency].short_name})</td>
				<td width="33%">Количество</td>
			</tr>
			</thead>
			<tbody>
			{foreach $payment_dynamics as $d}
			<tr name="data_row">
				<td class="capitalize_first_letter">
					{if $report.interval == 'day'}
						{$d.date|date_format:$i18n.date_format.date}
					{else}
						{call name=date_month date=$d.date}
						{$d.date|date_format:$i18n.date_format.year}
					{/if}
				</td>
				<td>
					{$d.sum|round:2}
				</td>
				<td>
					{$d.count}
				</td>
			</tr>
			{/foreach}
			</tbody>
		</table>
	</div>

	<div class="col-lg-9 col-md-8 col-sm-12">
		<div name="chart_container" style="min-width: 310px; height: 530px; margin: 0 auto"></div>
	</div>
	
	<script>
	{literal}
		var chart_options= {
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
				borderWidth: 1
				
			},
			xAxis: {
				crosshair: {}
			},
			yAxis: [
				{
					title: {
						text: 'Сумма платежей'
					}
				},
				{
					title: {
						text: 'Количество платежей'
					},
					opposite: true
				}
			],
			tooltip: {
				shared: true,
			},
			credits: {
				enabled: false
			},
			plotOptions: {
				series: {stacking: 'normal'}
			},
			series: [
				{
					yAxis: 0,
					name: 'Сумма',
					type: 'spline',
					data: [],
					tooltip: {
						valueSuffix: '{/literal} {$currency[$report.currency].sign}{literal}' // символ валюты
					}
				},
				{
					yAxis: 1,
					name: 'Количество',
					type: 'spline',
					data: [],
					dashStyle: 'dot',
					visible: false
				}
			]			
		};
	{/literal}
	</script>

</div>

