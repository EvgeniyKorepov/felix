{function name=print_rounded_traffic}{$rounding=$rounding-0}{if $traffic == 0}0{else if 
	$traffic>=1073741824}{($traffic/1073741824)|number_format:$rounding:".":""}{if !$no_suffix} Гбайт{/if}{else if 
	$traffic>=1048576}{($traffic/1048576)|number_format:$rounding:".":""}{if !$no_suffix} Мбайт{/if}{else if 
	$traffic>=1024}{($traffic/1024)|number_format:$rounding:".":""}{if !$no_suffix} Кбайт{/if}{else
	}{$traffic}{if !$no_suffix} байт{/if}{/if}{/function}
