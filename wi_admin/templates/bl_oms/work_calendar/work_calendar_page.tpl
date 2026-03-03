{include file="common/i18n/i18n.tpl"}

{$wcw=$admin_settings.work_calendar_worker}

<div style="font-size: 18px;text-align: center;padding-right: 300px;{if $work_order.id != ''}margin-top:-45px;pointer-events: none;{/if}">
	Календарь работ на <a style="font-size: 24px;padding:0 5px">{$calendar_date|date_format:"%e"}</a> {call name=date_literal_month date=$calendar_date} 
	<a name="refresh_calendar" class="btn btn-link" style="pointer-events:all;"><i class="fa fa-refresh fa-green"></i></a>
	{foreach $work_calendar_params as $wcp}
		{if $wcp.worker_id == '0' && $wcp.params.comment != ''}<i class="comment" style="margin-left:-8px" {*style="position: absolute;display: block;width: 100%;padding-right: 300px;font-size:16px;font-weight: bold;"*}>{$wcp.params.comment}</i>{/if}
	{/foreach}
	{if !$work_order.id}
	<a calendar_settings worker_id="0" class="btn btn-link pull-right" style="margin-top: 8px; padding: 0; margin-right: -265px;">
		<i class="fa fa-gear" style="margin-right: 6px;"></i>Настройки
	</a>
	{/if}
	<input type="hidden" name="day_number" value='{$calendar_date|date_format:"%Y%m%d"}'>
	<input type="hidden" name="calendar_date" value="{$calendar_date}">
</div>


{function name=do_worker}
	{if $wcw != '' && in_array($worker.id, $wcw)}

	{$wcp=''}
	{foreach $work_calendar_params as $p}
		{if $p.worker_id == $worker.id}{$wcp= $p}{/if}	
	{/foreach}
	

	{$h_start= 9}
	{$h_finish= 21}
	{$holiday= 0}
	{* если есть график работ, используем его *}
	{$wday= $calendar_date|date_format:"%w"}
	{$schedule= $worker.params.schedule}
	{if $schedule && $schedule[$wday]}
		{$holiday= $schedule[$wday].holiday-0 || $wcp.params.schedule.holiday-0}
		{if !$holiday}
			{$h_start= ($schedule[$wday].work_day_start/3600)|intval}
			{$h_finish= ($schedule[$wday].work_day_finish/3600)|intval}
			{* добавляем нерабочее время *}
			{if $schedule[$wday].free_time && !$wcp.params.schedule.free_time && !$wcp.params.schedule}
				{foreach $schedule[$wday].free_time as $ft}
					{$free_time=["worker_id" => $worker.id, "date_start" => $calendar_date+$ft.start, "duration" => $ft.finish - $ft.start, "comment" => $ft.comment, "id" => 0 ]}
					{append var="calendar_work_order" value=$free_time}
				{/foreach}
			{/if}
		{/if}
	{/if}
	{* если есть нестандартный график работ для данной даты, используем его *}
	{if $wcp && $wcp.params && $wcp.params.schedule}
		{$holiday= $wcp.params.schedule.holiday-0}
		{if !$holiday}
			{$h_start= ($wcp.params.schedule.work_day_start/3600)|intval}
			{$h_finish= ($wcp.params.schedule.work_day_finish/3600)|intval}
			{* добавляем нерабочее время *}
			{if $wcp.params.schedule}
				{foreach $wcp.params.schedule.free_time as $ft}
					{$free_time=["worker_id" => $worker.id, "date_start" => $calendar_date+$ft.start, "duration" => $ft.finish - $ft.start, "comment" => $ft.comment, "id" => 0 ]}
					{append var="calendar_work_order" value=$free_time}
				{/foreach}
			{/if}
		{/if}
	{/if}
	{***}


	{$cell_height= 29}
	{$h_mp= []}
	{* если длительность заказ-наряда меньше часа, увеличиваем высоту ячейки в 2 раза, если меньше 30мин - в 4 раза *}
	{foreach $calendar_work_order as $wo}
		{if $wo.worker_id == $worker.id}
			{$h1=$wo.date_start|date_format:"%H"-0}
			{$h2=($wo.date_start+$wo.duration-1)|date_format:"%H"-0}
			{if $h1 < $h_start}{$h_start= $h1}{/if}
			{if $h2 > $h_finish}{$h_start> $h_finish}{$h_finish= $h2}{/if}

			{if $wo.duration < 1800}
				{if $h_mp[$h1] < 4}{$h_mp[$h1]= 4}{/if}
				{if $h_mp[$h2] < 4}{$h_mp[$h2]= 4}{/if}
			{else if $wo.duration < 3600}
				{if $h_mp[$h1] < 2}{$h_mp[$h1]= 2}{/if}
				{if $h_mp[$h2] < 2}{$h_mp[$h2]= 2}{/if}
			{/if}
		{/if}
	{/foreach}

	{for $h=$h_start to $h_finish}
		{if $h_mp[$h] < 1}{$h_mp[$h]= 1}{/if}
	{/for}
	
	
	
	<div style="width: 480px; display:inline-block;margin:10px;border:1px solid #ccc;padding:10px;vertical-align: top;">
		<div style="padding:4px 4px 10px 4px;font-weight: bold;text-align: center;">{$worker.name}
		{if $wcp && $wcp.params && $wcp.params.schedule}<span style="color: red;">*</span>{/if}
		
		
		{if $wcp && $wcp.params && $wcp.params.comment != ''}<i class="comment" >{$wcp.params.comment}</i>{/if}
		<a calendar_settings worker_name="{$worker.name}" worker_id="{$worker.id}" class="btn-link" style="float: right;"><i class="fa fa-gear"></i></a>
		</div>
		<div style="position:relative">
		
		{if !$holiday}
			{for $h=$h_start to $h_finish}
			<div style="height:{$h_mp[$h]*29}px"
				calendar_cell
				worker_id="{$worker.id}"
				date_start="{($calendar_date-0)|date_format:'%d.%m.%Y'} {if $h < 10}0{/if}{$h}:00"
			>
				<div calendar_cell_time>{$h}:00</div>
				<div calendar_cell_text></div>
			</div>
			{/for}
		{else}
			<div style="height:{($h_finish-$h_start)*30+17}px">
				<div style="position: absolute;left: 50%;top: 50%;transform: translate(-50%, -50%);color: #ccc;font-size: 16px;">
				Нерабочий день
				</div>
			</div>
		{/if}
		
		
		{foreach $calendar_work_order as $wo}
			{if $wo.worker_id == $worker.id}
				{$h=$wo.date_start|date_format:"%H"-0}
				{$m=$wo.date_start|date_format:"%M"-0}
				{$mp= $h_mp[$h]}
				
				{* рассчитываем смещение ячейки з-н *}
				{$top_offset= 0}				
				{for $i=$h_start to $h-1}
					{$top_offset= $top_offset + $h_mp[$i]*$cell_height}
				{/for}
				{$top_offset= $top_offset + $m/60*$cell_height*$mp}

				{* рассчитываем высоту ячейки з-н *}
				{$height= 0}
				{$h2=($wo.date_start+$wo.duration)|date_format:"%H"-0}
				{$h2_=($wo.date_start+$wo.duration-1)|date_format:"%H"-0}
				{$m2=($wo.date_start+$wo.duration)|date_format:"%M"-0}
				
				{* считаем высоту для целых часов *}
				{$h1= $h}
				{if $m}{$h1= $h+1}{/if}
				{for $i=$h1 to $h2-1}				
					{$height= $height + $h_mp[$i]*$cell_height}
				{/for}

				{* считаем высоту "хвостов" *}
				{if $h1 > $h2 }{$h2= $h1}{/if}
				{$height= $height + ($wo.duration- (($h2-$h1)*3600) - $m2*60)/3600*$h_mp[$h]*$cell_height }
				{$height= $height + $m2/60*$h_mp[$h2_]*$cell_height}

				{$height=$height + 1}

				{* определяем пересечения временных границ з-н *}
				{$cross_bottom= 0}
				{$cross_top= 0}
				{foreach $calendar_work_order as $wo2}
					{if $wo2.worker_id == $wo.worker_id}
						{if $wo2.id != $wo.id}
							{if $wo.date_start < $wo2.date_start && $wo.date_start+$wo.duration > $wo2.date_start && $wo.date_start+$wo.duration < $wo2.date_start+$wo2.duration}
								{if $wo.id > $wo2.id}
									{$cross_bottom= 1}
								{/if}
							{/if}
							{if $wo2.date_start < $wo.date_start && $wo2.date_start+$wo2.duration > $wo.date_start && $wo2.date_start+$wo2.duration < $wo.date_start+$wo.duration}
								{if $wo.id > $wo2.id}
									{$cross_top= 1}
								{/if}
							{/if}
							{if $wo.date_start >= $wo2.date_start && $wo.date_start+$wo.duration <= $wo2.date_start+$wo2.duration}		
								{$cross_bottom= 1}
								{$cross_top= 1}
							{/if}
							{if $wo2.date_start >= $wo.date_start && $wo2.date_start+$wo2.duration <= $wo.date_start+$wo.duration}
								{$cross_bottom= 1}
								{$cross_top= 1}
							{/if}
						{/if}
					{/if}
				{/foreach}
			
				{if $top_offset >= 0}
					<div calendar_cell_content style="height: {$height}px; top:{$top_offset}px;
						{if $wo.id}
							{if $wo.id == $work_order.id}background-color: rgba(32,92,224,0.101);{else}background-color: rgba(198,215,255,0.101);{/if} 
						{else}
							background-color: rgba(255,255,255,0.564);
							border: 1px solid #ccc;
							margin-left: -50px;
							padding-left: 55px;
							width: 458px;
							cursor:default;
						{/if}
						{if $cross_bottom}border-bottom:2px solid #ff0000;{/if}
						{if $cross_top}border-top:2px solid #ff0000;{/if}
						" {if $wo.id}work_order_id="{$wo.id}"{/if}>
						{if $wo.id}
							<i class="fa fa-circle work_order-status-{$wo.work_order_status_id}"></i>{if $wo.address.name != ''}{$wo.address.name}{else}{$wo.task_list}{/if}
						{else}
							<i class="fa fa-circle-o" style="color: #ddd"></i>
							<span style="margin-left:4px;color: #888">{if $wo.comment != ''}{$wo.comment|escape}{else}Нерабочее время{/if}</span>
						{/if}
					</div>
					{if $cross_top}<i class="fa fa-warning work_order_warning" style="top:{$top_offset}px;z-index:1" {if $wo.id}work_order_id="{$wo.id}"{/if}></i>{/if}
					{if $cross_bottom}<i class="fa fa-warning work_order_warning" style="top:{$top_offset+$height}px;z-index:1" {if $wo.id}work_order_id="{$wo.id}"{/if}></i>{/if}
				{/if}
			{/if}
		{/foreach}
		</div>
	</div>
	{/if}
{/function}

{function name=do_worker_group}
	
		<!--div style="font-size: 18px">{$worker_group.name}</div-->
		{foreach $worker_group.worker as $w}
			{call name=do_worker worker=$w}
		{/foreach}
	
{/function}


<div class="tab-content tab-content-frame">
{foreach $worker_group as $wg}
	{if $wg.worker}
		
		{call name=do_worker_group worker_group=$wg}
		
	{/if}
{/foreach}
{if $worker}
	{foreach $worker as $w}	
		{call name=do_worker worker=$w}
	{/foreach}
	
{/if}
</div>
