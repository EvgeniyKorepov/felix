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
	
{function name=print_duration}

	{$hour= $duration/3600}
	{if $hour >= 1}
		{$hour|floor} ч&nbsp;&nbsp; 
	{/if}

	{$min= ($duration%3600)/60}
	{if $min >= 1}
		{$min|floor} мин&nbsp;&nbsp; 
	{/if}

	{$sec= $duration%60}
	{if $sec >= 1}
		{$sec} сек
	{/if}

{/function}

