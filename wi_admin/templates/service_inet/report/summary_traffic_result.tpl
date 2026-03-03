
{include file="common/i18n/i18n.tpl"}

<script>
	{literal}
		Highcharts.theme = {
			{/literal}

			{if $report.type == 'summary_traffic'}
			colors: ['#7cb5ec', '#f44e50', '#cccccc', '#ff0000', '#434348'],
			{/if}
			
			{literal}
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



{if $report.type == 'summary_traffic'}


<!--div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>{$report.name}
</div-->

<div class="row">
	<div class="col-lg-3 col-md-4 col-sm-12">
	
		<table name="chart_table" class="table table-bordered table-striped table-sortable" style="margin-bottom:0; margin-top:30px;">
			<thead>
			<tr>
				<td width="30%">Дата</td>
				{foreach $report.traffic_class as $tc_id}
				<td>{$service_inet_traffic_class[$tc_id].name}</td>
				{/foreach}
			</tr>
			</thead>
			<tbody>
			{foreach $summary_traffic as $d}
			<tr name="data_row">
				<td class="capitalize_first_letter">
					{if $report.interval == 'day'}
						{$d.date|date_format:$i18n.date_format.date}
					{else}
						{call name=date_month date=$d.date}
						{$d.date|date_format:$i18n.date_format.year}
					{/if}
				</td>
				{foreach $report.traffic_class as $tc_id}
				<td value="{$d.traffic_bytes[$tc_id]-0}">
					
				</td>
				{/foreach}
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
		//
		var chart_options= {
			chart: {
			},
			title: {
				text: "",
				y: 20
			},
			xAxis: {
				crosshair: {}
			},
			yAxis: {
				title: {
					text: 'Объем трафика'
				}
			},

			tooltip: {
				shared: true,
				borderColor: '#7cb5ec'
			},
			credits: {
				enabled: false
			},
			plotOptions: {
				/*series: {stacking: 'normal'}*/
			},
			series: [
				{/literal}{foreach $report.traffic_class as $tc_id}{literal}
				{
					name: '{/literal}{$service_inet_traffic_class[$tc_id].name}{literal}',
					type: 'areaspline',
				 	fillOpacity: 0.2,
					visible: true,
				 	{/literal}{if $tc_id==1}color: '#9CD770',
				 	{else if $tc_id==2}color: '#5494F5',
					{/if}{literal}
					data: []
				},
				{/literal}{/foreach}{literal}
			]			
		};
	{/literal}
	</script>



</div>
{/if}