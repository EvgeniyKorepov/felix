{function name=print_period_unit} {* 1, 4, 5 *}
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
{/function}


{* в течение N дня/дней *}
{function name=print_period_unit2} {* 1, 4, 5 *}
{if $unit == 1}
	{$tools->get_number_ending({$duration},array('секунды','секунд','секунд'))}
{else if $unit == 2}
	{$tools->get_number_ending({$duration},array('минуты','минут','минут'))}
{else if $unit == 3}
	{$tools->get_number_ending({$duration},array('часа','часов','часов'))}
{else if $unit == 4}
	{$tools->get_number_ending({$duration},array('дня','дней','дней'))}
{else if $unit == 5}
	{$tools->get_number_ending({$duration},array('недели','недель','недель'))}
{else if $unit == 6}
	{$tools->get_number_ending({$duration},array('месяца','месяцев','месяцев'))}
{else if $unit == 7}
	{$tools->get_number_ending({$duration},array('квартала','кварталов','кварталов'))}
{else if $unit == 8}
	{$tools->get_number_ending({$duration},array('года','лет','лет'))}
{else if $unit == 0}
	бесконечности
{/if}
{/function}