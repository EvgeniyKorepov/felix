{function name=print_transfer_rate}{if $rate == 0}0{else if 
	$rate%1000000000 == 0}{$rate/1000000000}{if !$no_suffix} Гбит/с{/if}{else if 
	$rate%1000000 == 0}{$rate/1000000}{if !$no_suffix} Мбит/с{/if}{else if 
	$rate%1000 == 0}{$rate/1000}{if !$no_suffix} Кбит/с{/if}{else
	}{$rate}{if !$no_suffix} бит/с{/if}{/if}{/function}

{function name=print_rate_multiplier}{if $rate == 0}0{else if 
	$rate%1000000000 == 0}1000000000{else if 
	$rate%1000000 == 0}1000000{else if 
	$rate%1000 == 0}1000{else
	}1{/if}{/function}
	
{function name=print_traffic}{if $traffic == 0}0{else if 
	$traffic%1073741824 == 0}{$traffic/1073741824}{if !$no_suffix} Гбайт{/if}{else if 
	$traffic%1048576 == 0}{$traffic/1048576}{if !$no_suffix} Мбайт{/if}{else if 
	$traffic%1024 == 0}{$traffic/1024}{if !$no_suffix} Кбайт{/if}{else
	}{$traffic}{if !$no_suffix} байт{/if}{/if}{/function}

{function name=print_rounded_traffic}{$rounding=$rounding-0}{if $traffic == 0}0{else if 
	$traffic>=1073741824}{($traffic/1073741824)|number_format:$rounding:".":""}{if !$no_suffix} Гбайт{/if}{else if 
	$traffic>=1048576}{($traffic/1048576)|number_format:$rounding:".":""}{if !$no_suffix} Мбайт{/if}{else if 
	$traffic>=1024}{($traffic/1024)|number_format:$rounding:".":""}{if !$no_suffix} Кбайт{/if}{else
	}{$traffic}{if !$no_suffix} байт{/if}{/if}{/function}


{function name=print_traffic_multiplier}{if $traffic == 0}0{else if 
	$traffic%1073741824 == 0}1073741824{else if 
	$traffic%1048576 == 0}1048576{else if 
	$traffic%1024 == 0}1024{else
	}1{/if}{/function}
	
{function name=print_time}{if $time == 0}0{else if 
	$time%86400 == 0}{$time/86400}{if !$no_suffix} д{/if}{else if 
	$time%3600 == 0}{$time/3600}{if !$no_suffix} ч{/if}{else if 
	$time%60 == 0}{$time/60}{if !$no_suffix} мин{/if}{else
	}{$time}{if !$no_suffix} сек{/if}{/if}{/function}

{function name=print_time_multiplier}{if $time == 0}0{else if 
	$time%86400 == 0}86400{else if 
	$time%3600 == 0}3600{else if 
	$time%60 == 0}60{else
	}1{/if}{/function}

{function name=print_limit_value}{if $limit_type_id == 1}{call name=print_transfer_rate rate=$value}{else if
	$limit_type_id == 2}{call name=print_rounded_traffic traffic=$value}{else if
	$limit_type_id == 3}{call name=print_time time=$value}{else if
	$limit_type_id == 4}{call name=print_time time=$value}{/if}{/function}

{function name=print_duration}
	{$hour= $duration/3600}
	{if $hour >= 1}
		{$hour|floor} ч&nbsp;&nbsp; 
	{/if}
	{$min= ($duration%3600)/60}
	{if $min >= 1}
		{$min|floor} мин&nbsp;&nbsp; 
	{/if}
	{if $hour < 1 && $min < 1}
		{$duration} сек
	{/if}
{/function}
