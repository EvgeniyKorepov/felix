
{include file="common/i18n/i18n.tpl"}

<script>
	{literal}
		Highcharts.theme = {
			{/literal}

			{if $report.type == 'customer_dynamics'}
			colors: ['#aed581', '#505A6B'],
			{else if $report.type == 'new_customer_dynamics'}
			colors: ['#aed581', '#434348'],
			{else if $report.type == 'account_dynamics'}
			colors: ['#aed581', '#f44e50', '#E8BAFC', '#ff0000', '#505A6B'],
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



{if $report.type == 'customer_dynamics'}
<!--div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>{$report.name}
</div-->

<div class="row">
	<div class="col-lg-3 col-md-4 col-sm-12">
		<table name="chart_table" class="table table-bordered table-striped table-sortable" style="margin-bottom:0; margin-top:30px;">
			<thead>
			<tr>
				<td width="25%">Дата</td>
				<td width="25%">Активные</td>
				<td width="25%">Неактивные</td>
			</tr>
			</thead>
			<tbody>
			{if $report.delta_mode}
				{foreach $customer_dynamics as $d}
				{$active_count_start= 0}
				{$blocked_count_start= 0}
					{foreach $d.block as $block => $count}
						{if $block == 0}
							{$active_count_start= $active_count_start + $count}
						{else}
							{$blocked_count_start= $blocked_count_start + $count}
						{/if}
					{/foreach}
					{break}
				{/foreach}
			{/if}
			{foreach $customer_dynamics as $d}
			{$active_count= 0}
			{$blocked_count= 0}
				{foreach $d.block as $block => $count}
					{if $block == 0}
						{$active_count= $active_count + $count}
					{else}
						{$blocked_count= $blocked_count + $count}
					{/if}
				{/foreach}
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
					{if $report.delta_mode}
						{$active_count-$active_count_start}
					{else}
						{$active_count-0}
					{/if}
				</td>
				<td>
					{if $report.delta_mode}
						{$blocked_count-$blocked_count_start}
					{else}
						{$blocked_count-0}
					{/if}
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
				type: 'areaspline'
			},
			title: {
				text: "",
				y: 20
			},
			/*legend: {
				layout: 'vertical',
				align: 'left',
				verticalAlign: 'top',
				x: 100,
				y: 10,
				floating: true,
				borderWidth: 1
				
			},*/
			xAxis: {
				crosshair: {}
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
				series: {
						{/literal}{if !$report.delta_mode}stacking: 'normal',{else}dataLabels: {ldelim}enabled: true{rdelim},{/if}{literal}
						fillOpacity: 0.2, 
					},
			},
			series: [
				{
					name: 'Активные',
					data: []
				},
				{
					name: 'Неактивные',
					
					data: []
				}
			]			
		};
	{/literal}
	</script>

</div>



{else if $report.type == 'new_customer_dynamics'}


<!--div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>{$report.name}
</div-->

<div class="row">
	<div class="col-lg-3 col-md-4 col-sm-12">
		<table name="chart_table" class="table table-bordered table-striped table-sortable" style="margin-bottom:0; margin-top:30px;">
			<thead>
			<tr>
				<td width="25%">Дата</td>
				<td width="25%">Подключено</td>
			</tr>
			</thead>
			<tbody>
			{foreach $customer_dynamics as $d}
			{$connected_count= 0}
			{$disconnected_count= 0}
				{foreach $d.block as $block => $count}
					{if $block == 9}
						{$disconnected_count= $disconnected_count + $count}
					{else}
						{$connected_count= $connected_count + $count}
					{/if}
				{/foreach}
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
					{if $connected_count>=0}{$connected_count}{else}0{/if}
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
			/*legend: {
				layout: 'vertical',
				align: 'left',
				verticalAlign: 'top',
				x: 100,
				y: 10,
				floating: true,
				borderWidth: 1,
			},*/
			xAxis: {
				crosshair: {}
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
				series: {fillOpacity: 0.2}
			},
			series: [
				{
					name: 'Подключено',
					type: 'areaspline',
					data: []
				}
			]			
		};
	{/literal}
	</script>

</div>


{else if $report.type == 'account_dynamics'}


<!--div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>{$report.name}
</div-->

<div class="row">
	<div class="col-lg-3 col-md-4 col-sm-12">
	
	<!--
	
		('bl_billing', 'account_block_type', '0', '', 'Активна'),
		('bl_billing', 'account_block_type', '1', '', 'Финансовая блокировка'),
		('bl_billing', 'account_block_type', '2', '', 'Добровольная блокировка'),
		('bl_billing', 'account_block_type', '3', '', 'Административная блокировка'),
		('bl_billing', 'account_block_type', '9', '', 'Отключена');
	
	-->
	
	
		<table name="chart_table" class="table table-bordered table-striped table-sortable" style="margin-bottom:0; margin-top:30px;">
			<thead>
			<tr>
				<td width="25%">Дата</td>
				<td width="20%">Активные</td>
				<td width="20%">Ф.б.</td>
				<td width="20%">Д.б.</td>
				<td width="20%">А.б.</td>
				<td width="20%">Откл.</td>
			</tr>
			</thead>
			<tbody>
			{foreach $account_dynamics as $d}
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
					{$d.block[0]-0}
				</td>
				<td>
					{$d.block[1]-0}
				</td>
				<td>
					{$d.block[2]-0}
				</td>
				<td>
					{$d.block[3]-0}
				</td>
				<td>
					{$d.block[9]-0}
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
				type: 'areaspline'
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
					text: 'Число учетных записей'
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
				series: {stacking: 'normal',fillOpacity: 0.2}
			},
			series: [
				{
					name: 'Активные',
					visible: true,
					data: []
				},
				{
					name: 'Финансовая блокировка',
					visible: true,
					data: []
				},
				{
					name: 'Добровольная блокировка',
					visible: true,
					data: []
				},
				{
					name: 'Административная блокировка',
					visible: true,
					data: []
				},
				{
					name: 'Отключенные',
					visible: true,
					data: []
				}
			]			
		};
	{/literal}
	</script>



</div>
{/if}