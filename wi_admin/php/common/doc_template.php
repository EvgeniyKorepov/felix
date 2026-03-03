<?php

namespace common {

require 'docx_merge.php';

class doc_template
{
	public $smarty;
	//
	//
	//
	function __construct($smarty)
	{
		$this->smarty= $smarty;
	}

	//
	//
	//
	function print_file($template, $print_data)
	{
		switch ($template['extension'])
		{
			case 'docx':
				$this->print_docx_file($template, $print_data);
				break;
			case 'csv':
				$this->print_csv_file($template, $print_data);
				break;
			default:
				ob_clean();
				header('Content-Type: text/plain');
				header('Content-Disposition: inline');
				//
				print "Unsupported file template extension: '" . $template['extension'] . "'";
				break;
		}
	}

	//
	//
	//
	function print_docx_file($template, $print_data)
	{
		if (array_key_exists(0, $print_data) && count($print_data) > 500)
		{
			ob_clean();
			header('Content-Type: text/plain');
			header('Content-Disposition: inline');
			//
			print "Too much documents: ".count($print_data);
			//
			return;
		}
		//
		try
		{
			$tmp_dir= '/tmp';
			if (version_compare(PHP_VERSION, '5.2.1', '>=')) { $tmp_dir= sys_get_temp_dir(); }
			$tmp_filename= $tmp_dir.'/'.uniqid();
			// копируем шаблон
			copy ($template['filename'], $tmp_filename);
			//
			$zip= new \ZipArchive;
			$doc_file= 'word/document.xml';
			$file_data= '';
			//
			if ($zip->open($tmp_filename) === TRUE)
			{// формируем документ по шаблону word/document.xml
				//
				$file_data= preg_replace_callback('/{[^}]*}/', function ($matches){
					return str_replace(
						array('”','“','’','‘','&gt;', '&lt;', '&amp;'),
						array('"','"',"'","'",   '>',    '<',     '&'),
						preg_replace('/<[^>]*>/', '', $matches[0]));
				}, $zip->getFromName($doc_file));
				//
				if (array_key_exists(0, $print_data)) {
					$this->smarty->assign($print_data[0]);
				}
				else $this->smarty->assign($print_data);
				//
				$file_data= preg_replace('/uri="{[^}]*}"/', 'uri=""', $file_data);
				//
//				error_log('==========================================');
//				error_log(print_r($file_data,true));
//				error_log('==========================================');
				$file_data_new= $this->smarty->fetch('string:'.$file_data);
				//
				if (!array_key_exists(0, $print_data))
				{// убираем разрыв страницы
					$file_data_new= str_replace('<w:br w:type="page"/>', '', $file_data_new);
				}
				//
				$zip->deleteName($doc_file);
				$zip->addFromString($doc_file, $file_data_new);
				$zip->close();
			}
			//
			if (array_key_exists(0, $print_data))
			{// добавляем остальные документы
				$zip= new \ZipArchive;
				//
				$tmp_filename_= $tmp_filename.'_';

			    $docx = new \docx_merge\Docx( $tmp_filename );
			    for( $i= 1; $i < count($print_data); $i++ )
			    {
					copy ($template['filename'], $tmp_filename_);
					if ($zip->open($tmp_filename_) === TRUE)
					{// формируем документ по шаблону word/document.xml
						//
						$this->smarty->clearAllAssign();
						$this->smarty->assign($print_data[$i]);
						$file_data_new= $this->smarty->fetch('string:'.$file_data);
						//
						if ($i+1 == count($print_data))
						{// убираем разрыв страницы для последнего документа
							$file_data_new= str_replace('<w:br w:type="page"/>', '', $file_data_new);
						}
						//
						$zip->deleteName($doc_file);
						$zip->addFromString($doc_file, $file_data_new);
						$zip->close();
					}
			        $docx->addFile( $tmp_filename_, "part".$i.".docx", "rId10".$i );
			        unlink($tmp_filename_);
			    }
			    $docx->flush();
			}
			//
			ob_clean();
			header('Content-Type: '.$template['type']);
//			header('Content-Disposition: attachment; filename="'.$contract['num'].'.'.$file['extension'].'"');
			header('Content-Disposition: inline; filename="'.$template['name'].'.'.$template['extension'].'"');
			//
			print file_get_contents($tmp_filename);
		}
		catch (\Exception $e)
		{
			ob_clean();
			header('Content-Type: text/plain');
			header('Content-Disposition: inline');
			//
			print "Document template parsing error:\r\n\r\n". $e->getMessage();
		}
		// удаляем временный файл
		unlink($tmp_filename);
		//
	}


	function print_csv_file($template, $print_data)
	{
		//
		$text= $this->smarty->fetch($template['filename']);
		$export= iconv('UTF-8//IGNORE', 'windows-1251//IGNORE', $text);
		//
		ob_clean();
		header('Content-Type: text/csv');
		header('Content-Disposition: inline; filename="'.$template['name'].'.'.$template['extension'].'"');
		print $export;
		//
	}

}}

?>