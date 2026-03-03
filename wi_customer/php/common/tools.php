<?php

class c_tools
{

// Функция возвращает окончание для множественного числа слова на основании числа и массива окончаний
// $number - Число на основе которого нужно сформировать окончание
// $ending_array  - Массив слов или окончаний для чисел (1, 4, 5),
// например array('яблоко', 'яблока', 'яблок')

	function get_number_ending($number, $ending_array)
	{
		$number = $number % 100;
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
}

?>

