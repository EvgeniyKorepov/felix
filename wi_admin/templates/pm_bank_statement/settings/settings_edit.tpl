{extends file='bl_admin/settings/settings_edit_template.tpl'}
{if !$settings}{$settings=[]}{/if}
{if $settings.id == ''}
	{block name=settings_list}
	<form name="fm_settings" class="form-horizontal" >
		<input name="id" type="hidden" value="{$id}" />
		<input name="settings[name]" type="hidden" value="{$settings.name}" />
	
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				{$caption|escape}
			</div>
		</div>
	
	
		<div class="form-group">
			<table class="table table-frame" >
				<thead>
				<tr>
					{if $settings.name == 'recipient'}
					<td style="width: 150px;">ИНН</td>
					<td style="width: 150px;">Расчетный&nbsp;счет</td>
					{/if}
					<td>Название</td>
					<td width="1px"></td>
				</tr>
				</thead>
				<tbody name="settings_table_container">
					{foreach $settings.data as $id => $s}
					<tr>
						{if $settings.name == 'recipient'}
						<td>{$s.inn}</td>
						<td>{if $s.payment_account}{$s.payment_account}{else}любой{/if}</td>
						{/if}
						<td>{$s.name}</td>
						<td><a name="edit_settings" settings_id="{$id}" class="btn-link"><i class="fa fa-pencil"></i></a></td>
					</tr>
					{/foreach}
				</tbody>
			</table>
			{if $priv_2.options.add}
			<a name="add_settings" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить</a>
			{/if}
			
		</div>
	
	</form>
	{/block}

{else}

{if $settings.name == 'format'}
{block name=settings_edit_ctl}settings_edit,pm_bank_statement_settings_edit{/block}
{/if}


{block name=settings_edit_title}
	{if $settings.name == 'recipient'}
		{if $settings.id == 0}
		Добавление реквизитов получателя платежей
		{else}
		Редактирование реквизитов получателя платежей
		{/if}
	{else if $settings.name == 'format'}		
		{if $settings.id == 0}
		Добавление формата банковских выписок
		{else}
		Редактирование формата банковских выписок
		{/if}
	{/if}
{/block}

{block name=settings_edit_fields}
	{if $settings.name == 'format'}
	<div class="row">
		<div class="col-xs-12">
			<div class="form-group">
				<label class="col-xs-4 control-label">Название</label>
				<div class="col-xs-7">
					<input class="form-control" name="settings[data][name]" value="{$settings.data.name|escape}">
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Формат файла банковской выписки</label>
				<div class="col-xs-7">
					<select name="settings[data][file_type]" class="form-control">
						<option {if $settings.data.file_type == '1c'}selected{/if} value="1c">Формат 1С</option>
						<option {if $settings.data.file_type == 'dbf'}selected{/if} value="dbf">DBF</option>
						<option {if $settings.data.file_type == 'csv'}selected{/if} value="csv">CSV</option>
					</select>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Кодировка данных</label>
				<div class="col-xs-7">
					{if $settings.data.file_type == '1c' && $settings.data.file_encoding == ''}
						{$settings.data.file_encoding = 'CP1251'}
					{/if}
					<select name="settings[data][file_encoding]" class="form-control">
						<option {if $settings.data.file_encoding == 'UTF-8'}selected{/if} value="UTF-8">UTF-8</option>
						<option {if $settings.data.file_encoding == 'CP1251'}selected{/if} value="CP1251">CP1251</option>
						<option {if $settings.data.file_encoding == 'CP866'}selected{/if} value="CP866">CP866</option>
						<option {if $settings.data.file_encoding == 'KOI8-R'}selected{/if} value="KOI8-R">KOI8-R</option>
					</select>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Метод сопоставления платежей</label>
				<div class="col-xs-7">
					<select name="settings[data][match_type]" class="form-control">
						<option {if $settings.data.match_type == 'acc'}selected{/if} value="acc">по номеру лицевого счета</option>
						<option {if $settings.data.match_type == 'inn'}selected{/if} value="inn">по ИНН</option>
					</select>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Тип платежа</label>
				<div class="col-xs-7">
					<select name="settings[data][payment_type_id]" class="form-control">
						{foreach $payment_type as $p}
							{$selected= $settings.data.payment_type_id == $p.id || ($settings.data.payment_type_id == '' && $p.id == 2)}
							<option value="{$p.id}" {if $selected}selected{/if}
							>{$p.name}</option>
						{/foreach}
					</select>
				</div>
			</div>
			
			
			<div file_type="1c" style="display:none" >
				<div class="form-group">
					<label class="col-xs-8 pull-left"><b>Реквизиты получателей платежей</b></label>
				</div>						

				<div class="form-group" style="margin-bottom: 20px;">
					<label class="col-xs-1 control-label"></label>
					<div class="col-xs-10">
					<table class="table table-frame table-hover" name="recipient_table" >
						<thead>
						<tr>
							<td style="width:30%">ИНН</td>
							<td style="width:30%">Расчетный счет</td>
							<td>Название</td>
							<td width="1px"></td>
						</tr>
						</thead>
						<tbody>
							{foreach $settings.data.recipient as $r}
							<tr>
								<td>{$r.inn|escape}</td>
								<td>{$r.payment_account|escape}</td>
								<td>{$r.name|escape}</td>
								<td><a name="edit_recipient" class="btn-link" 
									   recipient_inn="{$r.inn|escape}" 
									   recipient_payment_account="{$r.payment_account|escape}" 
									   recipient_name="{$r.name|escape}" 
									   ><i class="fa fa-pencil"></i></a></td>
							</tr>
							{/foreach}
						</tbody>
					</table>

					<a name="add_recipient" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить реквизиты</a>
					</div>
				</div>			
				
			</div>

			<div file_type="dbf" file_type1="csv" style="display:none" >
				<div class="form-group" match_type="any">
					<label class="col-xs-8 pull-left"><b>Номера столбцов исходной таблицы (начиная с 1)</b></label>
				</div>						

				<div class="form-group" match_type="inn" style="display:none">
					<label class="col-xs-4 control-label">ИНН</label>
					<div class="col-xs-7">
						<input class="form-control" name="settings[data][column_inn_number]" value="{$settings.data.column_inn_number}"
							validate="non-empty,positive,integer"
						>
					</div>
				</div>
				<div class="form-group" match_type="acc" style="display:none">
					<label class="col-xs-4 control-label">Лицевой счет</label>
					<div class="col-xs-7">
						<input class="form-control" name="settings[data][column_acc_number]" value="{$settings.data.column_acc_number}"
							validate="non-empty,positive,integer"
						>
					</div>
				</div>
				<div class="form-group" match_type="any" style="display:none">
					<label class="col-xs-4 control-label">Сумма платежа</label>
					<div class="col-xs-7">
						<input class="form-control" name="settings[data][column_sum_number]" value="{$settings.data.column_sum_number}"
							validate="non-empty,positive,integer"
						>
					</div>
				</div>
								
				<div class="form-group" match_type="any" style="display:none">
					<label class="col-xs-4 control-label">Уникальный ID платежа</label>
					<div class="col-xs-7">
						<select name="settings[data][column_uid_number]" class="form-control">
							<option value="-2" {if $settings.data.column_uid_number == -2 || $settings.data.column_uid_number == ''}selected{/if}>Вычислять по данным платежа</option>
							<option value="-1" {if $settings.data.column_uid_number == -1}selected{/if}>Не использовать</option>
							<option value="0" {if $settings.data.column_uid_number > 0}selected{/if}>Указан в столбце</option>
						</select>
					</div>
				</div>

				<div class="form-group" column_uid_number style="display:none">
					<label class="col-xs-4 control-label">№ столбца ID платежа</label>
					<div class="col-xs-7">
						<input class="form-control" name="settings[data][column_uid_number]" value="{$settings.data.column_uid_number}"
							validate="non-empty,positive,integer"
						>
					</div>
				</div>
				
				
				<div class="form-group" match_type="any" style="display:none" style="margin-bottom: 20px;">
					<label class="col-xs-4 control-label">Дополнительная информация</label>
					<div class="col-xs-7">
					<table class="table table-frame table-hover" name="info_table" >
						<thead>
						<tr>
							<td>Название</td>
							<td style="width:20%"><nobr>Имя параметра</nobr></td>
							<td style="width:15%">Номер</td>
							<td width="1px"></td>
						</tr>
						</thead>
						<tbody>
							{foreach $settings.data.info as $i}
							<tr>
								<td>{$i.label|escape}</td>
								<td>{$i.name|escape}</td>
								<td>{$i.column|escape}</td>
								<td><a name="edit_info" class="btn-link" 
									   info_column="{$i.column|escape}" 
									   info_label="{$i.label|escape}" 
									   info_name="{$i.name|escape}" 
									   ><i class="fa fa-pencil"></i></a></td>
							</tr>
							{/foreach}
						</tbody>
					</table>

					<a name="add_info" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить доп. информацию</a>
					</div>
				</div>			
				
			</div>

			<div file_type="csv" style="display:none" >
				<div class="form-group">
					<label class="col-xs-8 pull-left"><b>Дополнительно</b></label>
				</div>						
			
				<div class="form-group">
					<label class="col-xs-4 control-label">Пропустить первые N строк</label>
					<div class="col-xs-7">
						<input class="form-control" name="settings[data][skip_lines]" value="{$settings.data.skip_lines}"
							validate="non-negative,integer"
							placeholder="0"
						>
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Разделитель полей</label>
					<div class="col-xs-7">
						<select class="form-control" name="settings[data][delimeter]">
							<option value=";" {if $settings.data.delimeter == ';'}selected{/if}>Точка с зяпятой ( ; )</option>
							<option value="," {if $settings.data.delimeter == ','}selected{/if}>Запятая ( , )</option>
						</select>
					</div>
				</div>
			</div>
			
		</div>
	</div>
	{/if}
{/block}

{block name=settings_edit_cb}{/block}

{/if}
