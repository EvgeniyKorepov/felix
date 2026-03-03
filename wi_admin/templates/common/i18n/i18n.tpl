{append var=i18n index='date_format'
value=[
	'year' => '%Y',
	'month_year' => '%m.%Y',
	'date' => '%d.%m.%Y',
	'time' => '%H:%M',
	'time_sec' => '%H:%M:%S',
	'datetime' => '%d.%m.%Y %H:%M',
	'datetime_sec' => '%d.%m.%Y %H:%M:%S'
] scope='global'}{*

*}{function name=print_period_unit} {* 1, 4, 5 *}
{if $unit == 1}
	{$tools->get_number_ending({$duration},array('секунда','секунды','секунд'))}
{else if $unit == 2}
	{$tools->get_number_ending({$duration},array('минута','минуты','минут'))}
{else if $unit == 3}
	{$tools->get_number_ending({$duration},array('час','часа','часов'))}
{else if $unit == 4}
	{$tools->get_number_ending({$duration},array('день','дня','дней'))}
{else if $unit == 5}
	{$tools->get_number_ending({$duration},array('неделя','недели','недель'))}
{else if $unit == 6}
	{$tools->get_number_ending({$duration},array('месяц','месяца','месяцев'))}
{else if $unit == 7}
	{$tools->get_number_ending({$duration},array('квартал','квартала','кварталов'))}
{else if $unit == 8}
	{$tools->get_number_ending({$duration},array('год','года','лет'))}
{else if $unit == 0}
	бесконечность
{/if}
{/function}{*

*}{function name=date_literal_month}{$month= $date|date_format:'%m'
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
	}{/if}{$month_name}{/function}{*

*}{function name=date_literal}{$date|date_format:'%d'} {call name=date_literal_month date=$date} {$date|date_format:'%Y'}{/function}{*

*}{function name=date_month}{if !$month}{$month= $date|date_format:'%m'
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
	}{/if}{$month_name}{/function}{*

*}{function name=date_wday}{if $wday === ''}{$wday= $date|date_format:'%w'
	}{/if}{if $wday == 0}{$wday_name= 'воскресенье'
	}{else if $wday == 1}{$wday_name= 'понедельник'
	}{else if $wday == 2}{$wday_name= 'вторник'
	}{else if $wday == 3}{$wday_name= 'среда'
	}{else if $wday == 4}{$wday_name= 'четверг'
	}{else if $wday == 5}{$wday_name= 'пятница'
	}{else if $wday == 6}{$wday_name= 'суббота'
	}{/if}{$wday_name}{/function}