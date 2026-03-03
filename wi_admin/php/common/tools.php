<?php

class c_tools
{
	//
	//
	//
	function __construct($smarty)
	{
		$smarty->registerPlugin('function', 'get_page_numbers', array($this, 'get_page_numbers'), false);
		$smarty->registerPlugin('modifier', 'sortby', array($this, 'smarty_modifier_sortby'), false);
	}

	//
	// ф-я рассчитывает номера страниц для элемента управления "pagination"
	//
	// IN:
	//	limit_rows - число строк на странице
	//	limit_offset - смещение первой строки
	//	rows_count - общее число строк
	//	pg_buttons_count - число кнопок для выбор страниц
	//
	// OUT:
	//	pages_count - общее число страниц
	//	active_page - номер текущей страницы (для "pagination")
	//	first_page - номер первой страницы (для "pagination")
	//	last_page - номер последней страницы (для "pagination")
	//	prev_page - номер предыдущей страницы (для "pagination")
	//	next_page - номер следующей страницы (для "pagination")
	//
	static function get_page_numbers($params, $smarty)
	{
		// IN
		$limit_rows= intval($params['limit_rows']); if (!$limit_rows) return;
		$limit_offset= intval($params['limit_offset']);
		$rows_count= intval($params['rows_count']);
		$pg_buttons_count= intval($params['pg_buttons_count']); if (!$pg_buttons_count) $pg_buttons_count= 10; // по умолчанию - 10 кнопок

		// OUT
		$result= array();
		$pages_count= $result['pages_count']= ceil($rows_count/$limit_rows);
		$active_page= $result['active_page']= ceil($limit_offset/$limit_rows) + 1;
		$result['prev_page']= ($active_page > 1)?($active_page - 1):0;
		$result['next_page']= ($active_page < $pages_count)?($active_page + 1):0;

		//
		if ($pages_count <= $pg_buttons_count)
		{
			$result['first_page']= 1;
			$result['last_page']= $pages_count;
		}
		else
		{
			$half= floor($pg_buttons_count/2);
			if ($active_page - $half < 1)
			{
				$result['first_page']= 1;
				$result['last_page']= $pg_buttons_count;
			}
			else if ($active_page + $half > $pages_count)
			{
				$result['first_page']= $pages_count - $pg_buttons_count + 1;
				$result['last_page']= $pages_count;
			}
			else
			{
				$first_page= $result['first_page']= $active_page - $half;
				$result['last_page']= $first_page + $pg_buttons_count - 1;
			}
		}
		//
		if (isset($params['assign'])) $smarty->assign($params['assign'], $result);
		//
		return;
	}


	// Функция возвращает окончание для множественного числа слова на основании числа и массива окончаний
	// $number - Число на основе которого нужно сформировать окончание
	// $ending_array  - Массив слов или окончаний для чисел (1, 4, 5),
	// например array('яблоко', 'яблока', 'яблок')

	function get_number_ending($number, $ending_array)
	{
		//
		$number = abs($number) % 100;
		if ($number>=11 && $number<=19)
		{
			$ending= $ending_array[2];
		}
		else
		{
			$i= $number % 10;
			switch ($i)
			{
				case (1): $ending= $ending_array[0]; break;
				case (2):
				case (3):
				case (4): $ending= $ending_array[1]; break;
				default : $ending= $ending_array[2];
			}
		}
		return $ending;
	}


	//
	//	Рекурсивная сортировка ассоциативного массива по заданным ключам
	//
	function array_sort_by_fields(&$data, $sortby)
	{
		static $sort_funcs= array();
	    if (empty($sort_funcs[$sortby]))
	    {
            $k= '';
            $m= 0;
            foreach (preg_split('/,/', $sortby) as $key)
            {
                $d= '1';
                $m= 0;
                $k= $key;
                if (substr($k, 0, 1) == '-')
                {
                    $d= '-1';
                    $k= substr($k, 1);
                }
                if (substr($k, 0, 1) == '#')
                {
                    $k= substr($k, 1);
                    $m= 1;
                }
                break;
            }
            $sort_func= $sort_funcs[$sortby]= function ($a, $b) use ($k, $m) {
                $d= '1';
                if ($m == 0)
                    {if (($c= strcmp(mb_strtoupper($a[$k]),mb_strtoupper($b[$k]))) != 0 ) return $d * $c;}
                else
                    {if (($c= ($a[$k] - $b[$k])) != 0 ) return $d * $c;}
                return $c;
            };
	    }
        else
        {
            $sort_func= $sort_funcs[$sortby];
        }
        if ($data) uasort($data, $sort_func);
	}


	function smarty_modifier_sortby($arr_data,$sort_fields)
	{
		$this->array_sort_by_fields($arr_data,$sort_fields);
		return $arr_data;
	}



}

?>

