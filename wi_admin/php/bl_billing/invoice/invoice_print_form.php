<?php

namespace bl_billing\invoice{
class invoice_print_form
{
	public static function debug_print($var) {
		return str_replace("\n", "<w:br/>", print_r($var, true));
	}

	public static function date_str($var) {// unix_timestamp -> строка в виде: DD января YYYY
		$d= date('d', $var);
		$m= date('n', $var);
		$y= date('Y', $var);
		$m_str= '';
		switch ($m) {
			case 1: $m_str= 'января'; break;
			case 2: $m_str= 'февраля'; break;
			case 3: $m_str= 'марта'; break;
			case 4: $m_str= 'апреля'; break;
			case 5: $m_str= 'мая'; break;
			case 6: $m_str= 'июня'; break;
			case 7: $m_str= 'июля'; break;
			case 8: $m_str= 'августа'; break;
			case 9: $m_str= 'сентября'; break;
			case 10: $m_str= 'октября'; break;
			case 11: $m_str= 'ноября'; break;
			case 12: $m_str= 'декабря'; break;
		};
		return $d.' '.$m_str.' '.$y;
	}

	public static function num2str($num) {
		$nul='ноль';
			$ten=array(
				array('','один','два','три','четыре','пять','шесть','семь', 'восемь','девять'),
				array('','одна','две','три','четыре','пять','шесть','семь', 'восемь','девять'),
			);
			$a20=array('десять','одиннадцать','двенадцать','тринадцать','четырнадцать' ,'пятнадцать','шестнадцать','семнадцать','восемнадцать','девятнадцать');
			$tens=array(2=>'двадцать','тридцать','сорок','пятьдесят','шестьдесят','семьдесят' ,'восемьдесят','девяносто');
			$hundred=array('','сто','двести','триста','четыреста','пятьсот','шестьсот', 'семьсот','восемьсот','девятьсот');
			$unit=array( // Units
				array('копейка' ,'копейки' ,'копеек',	 1),
				array('рубль'   ,'рубля'   ,'рублей'    ,0),
				array('тысяча'  ,'тысячи'  ,'тысяч'     ,1),
				array('миллион' ,'миллиона','миллионов' ,0),
				array('миллиард','милиарда','миллиардов',0),
			);
			//
			list($rub,$kop) = explode('.',sprintf("%015.2f", floatval($num)));
			$out = array();
			if (intval($rub)>0) {
				foreach(str_split($rub,3) as $uk=>$v) { // by 3 symbols
					if (!intval($v)) continue;
					$uk = sizeof($unit)-$uk-1; // unit key
					$gender = $unit[$uk][3];
					list($i1,$i2,$i3) = array_map('intval',str_split($v,1));
					// mega-logic
					$out[] = $hundred[$i1]; # 1xx-9xx
					if ($i2>1) $out[]= $tens[$i2].' '.$ten[$gender][$i3]; # 20-99
					else $out[]= $i2>0 ? $a20[$i3] : $ten[$gender][$i3]; # 10-19 | 1-9
					// units without rub & kop
					if ($uk>1) $out[]= self::morph($v,$unit[$uk][0],$unit[$uk][1],$unit[$uk][2]);
				} //foreach
			}
			else $out[] = $nul;
			$out[] = self::morph(intval($rub), $unit[1][0],$unit[1][1],$unit[1][2]); // rub
			$out[] = $kop.' '.self::morph($kop,$unit[0][0],$unit[0][1],$unit[0][2]); // kop
			return trim(preg_replace('/ {2,}/', ' ', join(' ',$out)));
		}

	/**
	 * Склоняем словоформу
	 * @ author runcore
	 */
	public static function morph($n, $f1, $f2, $f5) {
		$n = abs(intval($n)) % 100;
		if ($n>10 && $n<20) return $f5;
		$n = $n % 10;
		if ($n>1 && $n<5) return $f2;
		if ($n==1) return $f1;
		return $f5;
	}


	public static function mb_ucfirst($string) {
		return mb_strtoupper(mb_substr($string, 0, 1)).mb_substr($string, 1);
	}


	//
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.INVOICE.GET');
		//
		// регистрируем модификаторы для Smarty
		$api->smarty->registerPlugin('modifier', 'debug_print', array('bl_billing\invoice\invoice_print_form', 'debug_print'));
		$api->smarty->registerPlugin('modifier', 'date_str', array('bl_billing\invoice\invoice_print_form', 'date_str'));
		$api->smarty->registerPlugin('modifier', 'num2str', array('bl_billing\invoice\invoice_print_form', 'num2str'));
		$api->smarty->registerPlugin('modifier', 'mb_ucfirst', array('bl_billing\invoice\invoice_print_form', 'mb_ucfirst'));
		//
		$get_params= $_POST['invoice_history'];
		if (!$get_params) $get_params= $_POST['invoice'];
		if (!$get_params) $get_params= $_POST['invoice_select'];
		if ($get_params)
		{
			$get_params['get_data']= '1';
			$result= $api->exec('bl_billing.invoice.get', $get_params);
			if (!$result['invoice'] || empty($result['invoice'])) return;
			//
			if (array_key_exists(0, $result['invoice'])) $invoice_type_id= $result['invoice'][0]['invoice_type_id'];
			else $invoice_type_id= $result['invoice']['invoice_type_id'];
			$invoice_type= $api->exec('bl_billing.invoice_type.get', array('id' => $invoice_type_id))['invoice_type'];
			$template= $invoice_type['template_details'];
			if (!$template) return;
			//
			$template['filename']= '/var/lib/felix/bl_billing/invoice_templates/'.$invoice_type_id; //.'.docx';
			//
			$doc_template= new \common\doc_template($api->smarty);
			//
			if (array_key_exists(0, $result['invoice']))
			{
				$template['name']= 'result';
				$doc_template->print_file($template, $result['invoice']);
			}
			else
			{
				$template['name']= $result['invoice']['id'];
				$doc_template->print_file($template, $result['invoice']);
			}
			//
		}
		return;
	}


}}

?>
