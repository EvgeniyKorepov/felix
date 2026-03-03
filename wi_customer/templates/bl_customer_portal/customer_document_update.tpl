{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb()}
{/block}

{if !$cd}{$cd=['customer_document_type' => '1']}{/if}
{$dt= $cd.customer_document_type}
{$m= $menu_settings[$dt]}

{capture name='fields'}
	
<div class="form">
				

				{if $m && ($m['input_mode'] == '1' || $m['input_mode'] == '3' || $m['input_mode'] == '4')}
				<div class="row">
					
					<div class="form-group col-md-2">					
						<label class="form-label">Серия<i class="required">*</i></label>
						<input name="cd[seriya]" class="form-control" value="{$cd.seriya}" 
							{if $dt == '1'}maskedinput="9999" placeholder="0000"{/if}>
					</div>
					<div class="form-group col-md-4">					
						<label class="form-label">Номер<i class="required">*</i></label>
						<input name="cd[nomer]" class="form-control" value="{$cd.nomer}" 
							{if $dt == '1'}maskedinput="999999" placeholder="000000"{/if}>
					</div>					
					<div class="form-group col-md-2"></div>
					<div class="form-group col-md-4">					
						<label class="form-label">Дата рождения<i class="required">*</i></label>
						<input name="cd[data_rogdeniya]" class="form-control" maskedinput="99.99.9999"
							   value="{$cd.data_rogdeniya}" placeholder="ДД.ММ.ГГГГ">
					</div>
				</div>
				
				<div class="row">
					<div class="form-group col-md-4">					
						<label class="form-label">Фамилия<i class="required">*</i></label>
						<input name="cd[familiya]" class="form-control" value="{$cd.familiya}">
					</div>
					<div class="form-group col-md-4">					
						<label class="form-label">Имя<i class="required">*</i></label>
						<input name="cd[imya]" class="form-control" value="{$cd.imya}">
					</div>
					<div class="form-group col-md-4">					
						<label class="form-label">Отчество</label>
						<input name="cd[otchestvo]" class="form-control" value="{$cd.otchestvo}">
					</div>
				</div>
				
				
				<div class="row">
					{if $dt == '1' || $dt == '2'}
					<div class="form-group col-md-8">					
						<label class="form-label">Кем выдан<i class="required">*</i></label>
						<input name="cd[kem_vidan]" class="form-control"
							   value="{$cd.kem_vidan}">
					</div>
					<div class="form-group col-md-2">					
						<label class="form-label">Дата выдачи<i class="required">*</i></label>
						<input name="cd[data_vidachi]" class="form-control" maskedinput="99.99.9999"
							   value="{$cd.data_vidachi}" placeholder="ДД.ММ.ГГГГ">
					</div>
					<div class="form-group col-md-2">					
						<label class="form-label">Код подразделения{if $dt == '1'}<i class="required">*</i>{/if}</label>
						<input name="cd[kod_podrazdeleniya]" class="form-control" value="{$cd.kod_podrazdeleniya}" 
							   {if $dt == '1'}maskedinput="999-999" placeholder="000-000"{/if}>
					</div>
					{else if $dt == '4'}
					<div class="form-group col-md-3">					
						<label class="form-label">Номер решения<i class="required">*</i></label>
						<input name="cd[nomer_resheniya]" class="form-control"
							   value="{$cd.nomer_resheniya}">
					</div>
					<div class="form-group col-md-3">					
						<label class="form-label">Дата решения<i class="required">*</i></label>
						<input name="cd[data_resheniya]" class="form-control" maskedinput="99.99.9999"
							   value="{$cd.data_resheniya}" placeholder="ДД.ММ.ГГГГ">
					</div>
					<div class="form-group col-md-3">					
						<label class="form-label">Дата выдачи документа<i class="required">*</i></label>
						<input name="cd[data_vidachi]" class="form-control" maskedinput="99.99.9999"
							   value="{$cd.data_vidachi}" placeholder="ДД.ММ.ГГГГ">
					</div>
					<div class="form-group col-md-3">					
						<label class="form-label">Действителен по</label>
						<input name="cd[deistvitelen_po]" class="form-control" maskedinput="99.99.9999"
							   value="{$cd.deistvitelen_po}" placeholder="ДД.ММ.ГГГГ">
					</div>
					{/if}
				</div>
				
				{if $dt == '4'}
				<div class="row">
					<div class="form-group col-md-8">					
						<label class="form-label">Кем выдан<i class="required">*</i></label>
						<input name="cd[kem_vidan]" class="form-control"
							   value="{$cd.kem_vidan}">
					</div>
					<div class="form-group col-md-4">					
						<label class="form-label">Место рождения</label>
						<input name="cd[mesto_rogdeniya]" class="form-control"
							   value="{$cd.mesto_rogdeniya}">
					</div>
				</div>
				{/if}
				
				<div class="row">
					<div class="form-group col-md-12" style="border-bottom:1px dashed #aaa;font-size:1.4rem;color:#777;margin-top:5px;">
						Адрес регистрации
					</div>
				</div>
				
				<div class="row">
					<div class="form-group col-md-4">					
						<label class="form-label">Страна<i class="required">*</i></label>
						<input name="cd[propiska_strana]" class="form-control"
							   value="{$cd.propiska_strana}">
					</div>
					<div class="form-group col-md-4">					
						<label class="form-label">Область</label>
						<input name="cd[propiska_oblast]" class="form-control"
							   value="{$cd.propiska_oblast}">
					</div>
					<div class="form-group col-md-4">					
						<label class="form-label">Район, Муниципальный округ</label>
						<input name="cd[propiska_okrug]" class="form-control"
							   value="{$cd.propiska_okrug}">
					</div>
				</div>

				<div class="row">
					<div class="form-group col-md-3">					
						<label class="form-label">Город, поселок, деревня<i class="required">*</i></label>
						<input name="cd[propiska_gorod]" class="form-control"
							   value="{$cd.propiska_gorod}">
					</div>
					<div class="form-group col-md-4">					
						<label class="form-label">Улица<i class="required">*</i></label>
						<input name="cd[propiska_ulitsa]" class="form-control"
							   value="{$cd.propiska_ulitsa}">
					</div>
					<div class="form-group col-md-2">					
						<label class="form-label">Дом, строение<i class="required">*</i></label>
						<input name="cd[propiska_dom]" class="form-control" 
							   value="{$cd.propiska_dom}">
					</div>
					<div class="form-group col-md-1">					
						<label class="form-label">Корпус</label>
						<input name="cd[propiska_korpus]" class="form-control"
							   value="{$cd.propiska_korpus}">
					</div>
					<div class="form-group col-md-2">					
						<label class="form-label">Квартира</label>
						<input name="cd[propiska_kvartira]" class="form-control"
							   value="{$cd.propiska_kvartira}">
					</div>
				</div>
				{/if}
				
				
				{if $m && ($m['input_mode'] == '2' || $m['input_mode'] == '3' || $m['input_mode'] == '4')}
				<div class="row">
					<div class="form-group col-md-12" style="border-bottom:1px dashed #aaa;font-size:1.4rem;color:#777;margin-top:5px;">
						Фото страниц документа
					</div>
				</div>
				<div class="row">
					{$files=['1' => 'Первая страница документа', '2' => 'Страница с адресом регистрации']}
					{foreach $files as $id => $name}
					<div class="col-md-6">						
						<input name="customer_document_file_{$id}" customer_document_file="{$id}" style="display: none;" type="file"/>
						<div class="attach-file-frame not-attached"  attach_file="{$id}">
							<div class="attach-file-label" >{$name}{if $m['input_mode'] != '4'}<i class="required">*</i>{/if}</div>
							<div class="attach-file-icon not-attached"><i class="fa fa-plus"></i></div>
							<div class="attach-file-icon attached"><i class="fa fa-check"></i></div>
							<div class="attach-file-link not-attached"><a>Прикрепить файл</a></div>
							<div class="cancel-file-link attached"><div filename></div><div cancel_button><a><i class="fa fa-times"></i></a></div></div>
						</div>
					</div>
					{/foreach}
				</div>
				{/if}
	
				
				{if $customer_document_error == '1'}
					<div class="row">
						<div class="cell col-lg-12">
							<div style="font-size: 1.1rem; padding: 15px;  background-color: #FFA61C4A;margin-top: 15px;">
								<i class="fa fa-exclamation-triangle" style="color:#ff0000;margin-right:10px"></i> {if $customer_document_errstr}{$customer_document_errstr}{else}Ошибка ввода данных{/if}
							</div>
						</div>

					</div>
				{/if}
				
				<div class="row" style="margin-top:30px">
					<div class="cell col-md-6 hidden-md-up">
						<div style="text-align:right;padding:13px;padding-bottom:30px;"><i class="required">*</i>&nbsp;&nbsp;-&nbsp;&nbsp;Поля обязательные к заполнению</div>
					</div>
					<div class="cell col-md-6">
						<button name="btn_back" type="button" class="btn btn-wide btn-secondary"
								document_update_action="{$document_update_action}"
								>Назад</button>
						<button name="btn_new_document" type="button" class="btn btn-wide btn-primary">
							<span class="hidden-sm-down">Отправить на проверку</span>
							<span class="hidden-md-up">Отправить</span>
						</button>
					</div>
					<div class="cell col-md-6 hidden-sm-down">
						<div style="text-align:right;padding:13px"><i class="required">*</i>&nbsp;&nbsp;-&nbsp;&nbsp;Поля обязательные к заполнению</div>
					</div>
				</div>

					
			</div>

{/capture}

{block name=page}
{include file='common/i18n/i18n.tpl'}

{$menu=$session->get_menu()}

<form name="fm_customer_document_update" method="post" enctype="multipart/form-data">
	<input type="hidden" name="action_id" value="{$menu.id}" >
	<input type="hidden" name="method" value="" >

	<div class="row">
		<div class="cell col-lg-12" style="overflow: hidden; padding: 0;  margin: 0 15px;">
			<div class="page-header">
				<h1>{$menu.name}</h1>
			</div>			
				
			{if $m.autocheck}
			<div name="progress" style="position: absolute;  background-color: #ffffff87;  width: 100%;  height: 100%;  z-index: 100;display:none">
				<div style="position: absolute;top: 50%;left: 50%;transform: translate(-50%, -50%);"><i class="fa fa-spinner fa-3x fa-spin"></i></div>
			</div>
			{/if}
			
			{if $customer_document && $customer_document.customer_document_status == '2'}
				<div class="form">
					<div class="row">
						<div class="form-group col-md-12">					
							<div class="customer-document-check-image" style="margin:auto"></div>
						</div>
						<div class="form-group col-md-12">
							<div style="width: 300px; margin: auto; font-size: 2rem; text-align: center;">Данные на проверке</div>
						</div>
					</div>
					
					<div class="row" style="margin-top:30px">						
						<div class="cell col-md-6">
							<button name="btn_back" type="button" class="btn btn-wide btn-secondary">К списку документов</button>
						</div>
					</div>					
				</div>
			{else}
				{if !$cd}{$cd=[]}{/if}
			<div class="form" style="background-color: aliceblue;  display: block;  min-height: 120px;">
				<div class="row">
					<div class="form-group col-md-6">					
						<label class="form-label">Документ удостоверяющий личность</label>
						<select name="cd[customer_document_type]" class="form-control" >
							{foreach $customer_document_type as $id => $cdt}
							{if $menu_settings[$id] && $menu_settings[$id]['enabled'] == '1'}
							<option value="{$id}" {if $cd.customer_document_type == $id}selected{/if}>{$cdt.name|escape}</option>
							{/if}
							{/foreach}
						</select>
					</div>
					<div class="form-group col-md-6" style="padding-top: 22px;">
						<i class="fa fa-exclamation-circle	fa-2x" 
						   style="color: #4aa0ff; float: left; margin: 10px 20px 0 0;"></i><p>Предоставление заведомо неверных данных может привести к расторжению договора с абонентом</p>
					</div>
				</div>
			</div>
			
			{$smarty.capture.fields}
			
			{/if}
		</div>
	</div>



</form>

{/block}



{block name=script}
		<script src="/templates/common/lib/jquery.maskedinput/jquery.maskedinput.js"></script>
		<script src="/templates/bl_customer_portal/customer_document_update.js"></script>
{/block}

