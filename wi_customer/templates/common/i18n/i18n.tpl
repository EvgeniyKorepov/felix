

{function name=date_literal}{$month= $date|date_format:'%m'
	}{if $month == 1}{$month_name='января'
	}{else if $month == 2}{$month_name= 'февраля'
	}{else if $month == 3}{$month_name= 'марта'
	}{else if $month == 4}{$month_name= 'апреля'
	}{else if $month == 5}{$month_name= 'мая'
	}{else if $month == 6}{$month_name= 'июня'
	}{else if $month == 7}{$month_name= 'июля'
	}{else if $month == 8}{$month_name= 'августа'
	}{else if $month == 9}{$month_name= 'сентября'
	}{else if $month == 10}{$month_name= 'октября'
	}{else if $month == 11}{$month_name= 'ноября'
	}{else if $month == 12}{$month_name= 'декабря'
	}{/if}{$date|date_format:'%d'} {$month_name} {$date|date_format:'%Y'}{/function}

{function name=date_month}{if $date}{$month= $date|date_format:'%m'
	}{/if}{if $month == 1}{$month_name= 'январь'
	}{else if $month == 2}{$month_name= 'февраль'
	}{else if $month == 3}{$month_name= 'март'
	}{else if $month == 4}{$month_name= 'апрель'
	}{else if $month == 5}{$month_name= 'май'
	}{else if $month == 6}{$month_name= 'июнь'
	}{else if $month == 7}{$month_name= 'июль'
	}{else if $month == 8}{$month_name= 'август'
	}{else if $month == 9}{$month_name= 'сентябрь'
	}{else if $month == 10}{$month_name= 'октябрь'
	}{else if $month == 11}{$month_name= 'ноябрь'
	}{else if $month == 12}{$month_name= 'декабрь'
	}{/if}{$month_name}{/function}

{function name=date_wday}{if $date}{$wday= $date|date_format:'%w'
	}{/if}{if $wday == 0}{$wd_name= 'воскресенье'
	}{else if $wday == 1}{$wd_name= 'понедельник'
	}{else if $wday == 2}{$wd_name= 'вторник'
	}{else if $wday == 3}{$wd_name= 'среда'
	}{else if $wday == 4}{$wd_name= 'четверг'
	}{else if $wday == 5}{$wd_name= 'пятница'
	}{else if $wday == 6}{$wd_name= 'суббота'
	}{/if}{$wd_name}{/function}

{function name=date_wday2}{if $date}{$wday= $date|date_format:'%w'
	}{/if}{if $wday == 0}{$wd_name= 'каждое воскресенье'
	}{else if $wday == 1}{$wd_name= 'каждый понедельник'
	}{else if $wday == 2}{$wd_name= 'каждый вторник'
	}{else if $wday == 3}{$wd_name= 'каждую среду'
	}{else if $wday == 4}{$wd_name= 'каждый четверг'
	}{else if $wday == 5}{$wd_name= 'каждую пятницу'
	}{else if $wday == 6}{$wd_name= 'каждую субботу'
	}{/if}{$wd_name}{/function}

{append var=i18n index='date_format'
value=[
	'year' => '%Y',
	'month_year' => '%m.%Y',
	'date' => '%d.%m.%Y',
	'month' => '%m',
	'day' => '%d',
	'time' => '%H:%M',
	'time_sec' => '%H:%M:%S',
	'datetime' => '%d.%m.%Y %H:%M',
	'datetime_sec' => '%d.%m.%Y %H:%M:%S'
] scope='global'}

