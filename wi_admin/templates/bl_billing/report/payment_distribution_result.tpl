
{include file="common/i18n/i18n.tpl"}

{$payment_type_hash=[]}
{foreach $payment_type as $pt}
	{$payment_type_hash[$pt.id]=$pt}
{/foreach}

<script>
	{literal}
		Highcharts.theme = {

			colors: ['#6194D8', '#01b4bc', '#f6d51f', '#fa8925', '#fa5457', '#8cacd0', '#d7b5a1', '#4D9AA3','#666666'],
/*colors: ['#5F4690','#1D6996','#38A6A5','#0F8554','#73AF48','#EDAD08','#E17C05','#CC503E','#94346E','#6F4070','#994E95','#666666'],*/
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
			tooltip: {
				hideDelay: 100,
				shared: true,
				borderColor: '#7cb5ec'
			},

		};
		
		Highcharts.setOptions(Highcharts.theme);
	{/literal}
</script>




<!--div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;">{$report.name}
</div-->

<div class="row">

	{if $payment_distribution}
	<div class="col-sm-12">
		<div name="chart_container" style="min-width: 310px; height: 530px; margin: 0 auto"></div>
	</div>

	<div class="col-sm-12">
		<table name="chart_table" class="table table-bordered table-striped table-sortable table-hover" style="margin-bottom:0; margin-top:30px;">
			<thead>
			<tr>
				<td>Дата</td>
				{$payment_type_=[]}
				{foreach $payment_distribution as $d}
					{foreach $d.payment_type as $id => $sum}
						{$v=$payment_type_[$id]}
						{if $sum}{$payment_type_[$id]=$v+$sum}{/if}
					{/foreach}
				{/foreach}

				
				{$payment_type_temp=[]}
				{foreach $payment_type_ as $id => $sum}
					{append var='payment_type_temp' value=['sum' => $sum, 'id' => $id]}
				{/foreach}
				{$payment_type_sorted=$payment_type_temp|@sortby:"#sum"|@array_reverse:true}

				{foreach $payment_type_sorted as $pt name=payment_type_sorted}
					{if $smarty.foreach.payment_type_sorted.first}{$min_sum_visible=$pt.sum/100}{/if}
					<td>{$payment_type_hash[$pt.id].name}</td>
				{/foreach}
			</tr>
			</thead>
			<tbody>
			{foreach $payment_distribution as $d}
				<tr name="data_row">
					<td class="capitalize_first_letter" >
						{if $report.interval == 'day'}
							{$d.date|date_format:$i18n.date_format.date}
						{else}
							{call name=date_month date=$d.date}&nbsp;{$d.date|date_format:$i18n.date_format.year}
						{/if}
					</td>
					{foreach $payment_type_sorted as $pt}
						{$sum=$d.payment_type[$pt.id]}
					<td value="{$sum|round:2}">
						
					</td>
					{/foreach}
				</tr>
			{/foreach}
				<tr name="total_row" style="border-top: 2px solid #ddd;">
					<td><b>&sum;</b></td>
					{foreach $payment_type_sorted as $pt}
						{$sum=$payment_type_[$pt.id]}
					<td value="{$sum|round:2}" style="font-weight: bold">
						 
					</td>
					{/foreach}
				</tr>
			</tbody>
		</table>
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
			xAxis: {
				crosshair: {}
			},
			yAxis: [
				{
					title: {
						text: 'Сумма платежей ( {/literal}{$currency[$report.currency].short_name}{literal} )'
					}
				}
			],
			credits: {
				enabled: false
			},
			plotOptions: {
				series: {
							dataLabels: {enabled: true, style: {fontWeight: 'normal'}}
						}
			},
			series: [
				{/literal}{foreach $payment_type_sorted as $pt}{literal}
				{
					name: '{/literal}{$payment_type_hash[$pt.id].name}{literal}',
					type: 'spline',
				 	{/literal}
				 		{if $payment_type_hash[$pt.id].virtual_money}dashStyle: 'dash',{/if}
						{if $pt.sum < $min_sum_visible}visible: false,{/if}
					{literal}
					data: []
				},
				{/literal}{/foreach}{literal}
			]			
		};
	{/literal}
	</script>

	{else}
		<div style="text-align: center;padding: 50px;font-weight: bold;">Нет данных</div>
	{/if}

	
</div>

