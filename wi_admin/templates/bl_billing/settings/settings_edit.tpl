{extends file='bl_admin/settings/settings_edit_template.tpl'}

{block name=settings_edit_title}
	{if $settings.name == 'currency'}
		{if $settings.id == 0}
		Добавление типа валюты
		{else}
		Редактирование типа валюты
		{/if}
	{else if $settings.name == 'customer_type'}
		{if $settings.id == 0}
		Добавление типа абонента
		{else}
		Редактирование типа абонента
		{/if}
	{else if $settings.name == 'account_type'}
		{if $settings.id == 0}
		Добавление типа учетной записи
		{else}
		Редактирование типа учетной записи
		{/if}
	{else if $settings.name == 'customer_contact_type'}
		{if $settings.id == 0}
		Добавление типа контактных данных абонента
		{else}
		Редактирование типа контактных данных абонента
		{/if}
	{else if $settings.name == 'customer_document_type'}
		{if $settings.id == 0}
		Добавление типа документов абонента
		{else}
		Редактирование типа документов абонента
		{/if}
	{else if $settings.name == 'personal_account_type'}	
		{if $settings.id == 0}
		Добавление типа лицевых счетов
		{else}
		Редактирование типа лицевых счетов
		{/if}
	{else if $settings.name == 'invoice_type'}	
		{if $settings.id == 0}
		Добавление типа платежных документов
		{else}
		Редактирование типа платежных документов
		{/if}
	{else if $settings.name == 'pay_in_type'}	
		{if $settings.id == 0}
		Добавление типа платежей (пополнения лицевого счета)
		{else}
		Редактирование типа платежей (пополнения лицевого счета)
		{/if}
	{else if $settings.name == 'pay_out_type'}	
		{if $settings.id == 0}
		Добавление типа платежей (списания с лицевого счета)
		{else}
		Редактирование типа платежей (списания с лицевого счета)
		{/if}
	{else if $settings.name == 'contract_template'}	
		{if $settings.id == 0}
		Добавление шаблона договора
		{else}
		Редактирование шаблона договора
		{/if}
	{else if $settings.name == 'autofill'}	
		{if $settings.id == 0}
		Добавление параметров автозаполнения
		{else}
		Редактирование параметров автозаполнения
		{/if}
	{else if $settings.name == 'autocheck'}	
		{if $settings.id == 0}
		Добавление параметров автоматической проверки
		{else}
		Редактирование параметров автоматической проверки
		{/if}
	{/if}
{/block}

{block name=settings_edit_fields}	
	{if $settings.name == 'currency'}
		<div class="row">
			<div class="col-xs-12">
				<div class="form-group">
					<label class="col-xs-4 control-label">ID</label>
					<div class="col-xs-3">
						<input class="form-control" name="settings[id]" value="{if $settings.id}{$settings.id}{/if}" disabled >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Название</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][name]" value="{$settings.data.name}" >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Сокращенное название</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][short_name]" value="{$settings.data.short_name}" >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Знак (символ) валюты</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][sign]" value="{$settings.data.sign}" >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Позиция символа</label>
					<div class="col-xs-6">
						<select name="settings[data][sign_position]" class="form-control">
							<option {if $settings.data.sign_position == 0}selected{/if} value="0">После суммы</option>
							<option {if $settings.data.sign_position == 1}selected{/if} value="1">Перед суммой</option>
						</select>
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-5 pull-left"><b>Код валюты (стандарт ISO 4217)</b></label>
				</div>						
				<div class="form-group">
					<label class="col-xs-4 control-label">Трёхбуквенный алфавитный</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][code_a3]" value="{$settings.data.code_a3}" >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Трёхзначный цифровой</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][code_n3]" value="{$settings.data.code_n3}" >
					</div>
				</div>
			</div>
		</div>


	{else if $settings.name == 'customer_type'}
		<div class="row">
			<div class="col-xs-12">
				<div class="form-group">
					<label class="col-xs-4 control-label">ID</label>
					<div class="col-xs-3">
						<input class="form-control" name="settings[id]" value="{if $settings.id}{$settings.id}{/if}" disabled >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Название</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][name]" value="{$settings.data.name}" >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Формат</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][format]" value="{$settings.data.format|escape}" >
					</div>
				</div>
				{if $settings.id == 2 || $settings.id == 3} {* ЮЛ и ИП*}

					<div class="form-section-name2">Дополнительные поля ввода</div>
				
					<div class="form-group">
						<label class="col-xs-4 control-label"></label>
						<div class="col-xs-6">
							<div class="checkbox">
								<label>
									<input name="settings[data][xf_invoice_address]" type="hidden" value="0">
									<input name="settings[data][xf_invoice_address]" 
									type="checkbox" value="1" {if $settings.data.xf_invoice_address}checked="checked"{/if}>
									Адрес доставки счета
								</label>
							</div>
						</div>
					</div>
					<div class="form-group">
						<label class="col-xs-4 control-label"></label>
						<div class="col-xs-6">
							<div class="checkbox">
								<label>
									<input name="settings[data][xf_ur_address_structed]" type="hidden" value="0">
									<input name="settings[data][xf_ur_address_structed]" 
									type="checkbox" value="1" {if $settings.data.xf_ur_address_structed}checked="checked"{/if}>
									Структрированнный юр. адрес
								</label>
							</div>
						</div>
					</div>
				<div class="form-section-name2">&nbsp;</div>
				
				

				{/if}
			</div>
		</div>


	{else if $settings.name == 'account_type'}
		<div class="row">
			<div class="col-xs-12">
				<div class="form-group">
					<label class="col-xs-4 control-label">ID</label>
					<div class="col-xs-3">
						<input class="form-control" name="settings[id]" value="{if $settings.id}{$settings.id}{/if}" disabled >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Название</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][name]" value="{$settings.data.name}" >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Разрешить добавление параметров подключения учетной записи к услугам</label>
					<div class="col-xs-6">
						<div class="panel panel-default form-control" style="height:auto;">
							<div class="panel-body">
								{foreach $service_class as $sc}
								<div class="checkbox">
									<label>
										<input name="settings[data][service_class][{$sc.module_name}]" 
										type="checkbox" value="1" {if $settings.data.service_class[$sc.module_name]}checked="checked"{/if}>{$sc.name}
									</label>
								</div>
								{/foreach}
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>




	{else if $settings.name == 'customer_contact_type'}
		<div class="row">
			<div class="col-xs-12">
				<div class="form-group">
					<label class="col-xs-4 control-label">ID</label>
					<div class="col-xs-3">
						<input class="form-control" name="settings[id]" value="{if $settings.id}{$settings.id}{/if}" disabled >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Название</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][name]" value="{$settings.data.name}" >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Тип контактных данных</label>
					<div class="col-xs-6">
						<select class="form-control" name="settings[data][type]">
							<option value="" {if $settings.data.type == ''}selected{/if}>Номер</option>
							<option value="worker" {if $settings.data.type == 'worker'}selected{/if}>Сотрудник</option>
						</select>
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Разрешенные типы абонентов</label>
					<div class="col-xs-6">
						<select name="settings[data][customer_type]" multiple="multiple" class="form-control multiselect">
						<option value="-1" {if $settings.data.customer_type[-1]}selected{/if}>любые</option>
						{foreach $customer_type as $id => $ct}
							{if $ct.active || $settings.data.customer_type[$id]}
							<option value="{$id}" {if $settings.data.customer_type[$id]}selected{/if}>{$ct.name}</option>
							{/if}
						{/foreach}
						</select>
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Формат</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][format]" value="{$settings.data.format|escape}" >
					</div>
				</div>
				<div name="data_type_number" {if $settings.data.type != ''}style="display: none"{/if}>
					<div class="form-group">
						<label class="col-xs-4 control-label">Использовать для уведомлений</label>
						<div class="col-xs-6">
							<select name="settings[data][notify_delivery]" class="form-control">
							<option value="">не использовать</option>
							{foreach $notify_delivery as $id => $nd}
								{$selected= $settings.data.notify_delivery == $id}
								{if $nd.customer_contact}
								<option value="{$id}" {if $selected}selected{/if}>{$nd.name}</option>
								{/if}
							{/foreach}
							</select>
						</div>
					</div>
					<div class="form-group" name="notify_default" style="display:none">
						<label class="col-xs-4 control-label"></label>
						<div class="col-xs-6" class="checkbox">
							<input name="settings[data][notify_default]" type="hidden" value="0" >
							<div class="checkbox">
								<label><input name="settings[data][notify_default]" type="checkbox" value="1"
								{if $settings.data.notify_default}checked{/if}
								>Выбирать &quot;Использовать для уведомлений&quot; при добавлении данного типа контактных данных</label>
							</div>
						</div>
					</div>
				</div>

				<div style="height:30px">
				</div>
			</div>
		</div>




	{else if $settings.name == 'customer_document_type'}
		<div class="row">
			<div class="col-xs-12">
				<div class="form-group">
					<label class="col-xs-4 control-label">ID</label>
					<div class="col-xs-3">
						<input class="form-control" name="settings[id]" value="{if $settings.id}{$settings.id}{/if}" disabled >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Название</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][name]" value="{$settings.data.name}" >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Форма ввода</label>
					<div class="col-xs-6">
						<select class="form-control" name="settings[data][document_form]">
							{foreach $customer_document_form as $id => $df}
							<option value="{$id}" {if $settings.data.document_form == $id}selected{/if}>{$df.name|escape}</option>
							{/foreach}
						</select>
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Типы абонентов</label>
					<div class="col-xs-6">
						<select name="settings[data][customer_type]" multiple="multiple" class="form-control multiselect">
						{foreach $customer_type as $id => $ct}
							<option value="{$id}" {if $settings.data.customer_type[$id]}selected{/if}>{$ct.name}</option>
						{/foreach}
						</select>
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Формат номера документа</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][format]" value="{$settings.data.format|escape}" >
					</div>
				</div>
			</div>
		</div>



	{else if $settings.name == 'personal_account_type'}	
		<div class="row">
			<div class="col-xs-12">
				<div class="form-group">
					<label class="col-xs-4 control-label">ID</label>
					<div class="col-xs-3">
						<input class="form-control" name="settings[id]" value="{if $settings.id}{$settings.id}{/if}" disabled >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Название</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][name]" value="{$settings.data.name}" >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Формат номера ЛС</label>
					<div class="col-xs-6">
						<div class="input-group">
							<input name="settings[data][num_format]" type="text" 
							class="form-control" value="{$settings.data.num_format|escape}">
							<div class="input-group-btn dropdown">
								<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown">
								<i class="fa fa-code"></i> <span class="caret"></span>
								</button>	
								<ul class="dropdown-menu dropdown-menu-right">
									{literal}
									<li name="num_format" value="{index:5}"><a><b>{index:5}</b> - порядковый номер (5 цифр)</a></li>
									<li name="num_format" value="{rnd:8:n}"><a><b>{rnd:8:n}</b> - случайное число (8 цифр)</a></li>
									<li name="num_format" value="{rnd:8:ncC}"><a><b>{rnd:8:ncC}</b> - случайная строка, (8 символов)</a></li>
									<li name="num_format" value="{date:%Y}"><a><b>{date:%Y}</b> - текущий год (4 цифры)</a></li>
									<li name="num_format" value="{date:%y}"><a><b>{date:%y}</b> - текущий год (2 цифры)</a></li>
									<li name="num_format" value="{date:%d.%m.%Y}"><a><b>{date:%d.%m.%Y}</b> - текущая дата</a></li>
									<li name="num_format" value="{$contract|substr:3}"><a><b>{$contract|substr:3}</b> - номер договора без первых 3х символов</a></li>
									{/literal}
								</ul>
							</div>
						</div>
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Валюта счета</label>
					<div class="col-xs-6">
						<input name="settings[data][currency]" type="hidden" value="{$settings.data.currency}" >
						<select name="settings[data][currency]" class="form-control" {if $settings.id}disabled{/if}>
						{foreach $currency as $id => $c}
							{$selected= $settings.data.currency == $id || ($settings.id == 0 && $c.default)}
							{if $c.active || $selected}
							<option value="{$id}" {if $selected}selected{/if}>{$c.name}</option>
							{/if}
						{/foreach}
						</select>
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Разрешенные типы абонентов</label>
					<div class="col-xs-6">
						<select name="settings[data][customer_type]" multiple="multiple" class="form-control multiselect">
						<option value="-1" {if $settings.data.customer_type[-1]}selected{/if}>любые</option>
						{foreach $customer_type as $id => $ct}
							{if $ct.active || $settings.data.customer_type[$id]}
							<option value="{$id}" {if $settings.data.customer_type[$id]}selected{/if}>{$ct.name}</option>
							{/if}
						{/foreach}
						</select>
					</div>
				</div>

			</div>
		</div>

	{else if $settings.name == 'invoice_type'}
		<div class="row">
			<div class="col-xs-12">
				
				<ul name="settings_tablist" class="nav nav-tabs">
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_common]">Общие настройки</a></li>
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_batch]">Настройки формирования документов</a></li>
				</ul>				

				<div class="tab-content tab-content-frame" style="overflow: visible;">		
					<div class="tab-pane" name="tab_common">
						<div class="row">
							<div class="col-xs-12">
								<div class="form-group">
									<label class="col-xs-4 control-label">ID</label>
									<div class="col-xs-3">
										<input class="form-control" name="settings[id]" value="{if $settings.id}{$settings.id}{/if}" disabled >
										<input type="hidden" name="settings[data][id]" value="{$settings.data.id}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-xs-4 control-label">Название</label>
									<div class="col-xs-6">
										<input class="form-control" name="settings[data][name]" value="{$settings.data.name|escape}" validate="non-empty" >
									</div>
								</div>
								<div class="form-group">
									<label class="col-xs-4 control-label">Комментарий</label>
									<div class="col-xs-6">
										<input class="form-control" name="settings[data][comment]" value="{$settings.data.comment|escape}" >
									</div>
								</div>
								<div class="form-group">
									<label class="col-xs-4 control-label"></label>
									<div class="col-xs-6">
										<div class="input-group">
										<label class="input-group-btn" name="file_btn"  >
											<span class="btn btn-primary">
												Файл шаблона &hellip;<input name="invoice_template" style="display: none;" type="file" accept=".docx">
											</span>
										</label>
										<input class="form-control" readonly type="text" name="filename">
										</div>
									</div>
								</div>										
							</div>
							<div class="col-xs-12">
								<div class="form-group">
									<label class="col-xs-4 control-label"></label>
									<div class="col-xs-6">

									<input type="button" name="download_invoice_template" invoice_type_id="{$settings.id}" class="btn btn-link" style="padding-left:0" value="Скачать файл шаблона платежного документа" {if !$settings.id || !$settings.data.template_details}disabled{/if}>
									</div>
								</div>
							</div>
							<div class="col-xs-12">
								{if $priv_2.options.active}
								<div class="form-group">
									<label class="col-xs-4 control-label"></label>
									<div class="col-xs-6">
										<div class="checkbox">
											<label>
												<input name="settings[data][active]" 
												type="checkbox" value="1" {if $settings.data.active || !$settings.id}checked="checked"{/if}>Используется
											</label>
										</div>
									</div>
								</div>
								{else}
								<input name="settings[data][active]" type="hidden" value="{$settings.data.active}" >
								{/if}
							</div>
						</div>
					</div>
					<div class="tab-pane" name="tab_batch">
						<div class="row">
							<div class="col-xs-12">
								<div class="form-group">
									<label class="col-xs-6 control-label">Расчетный период документа</label>
									<div class="col-xs-5">
										<select class="form-control" name="settings[data][invoice_algo_id]">
											{foreach $invoice_algo as $id => $ia}
											<option value="{$id}" {if $settings.data.invoice_algo_id == $id}selected{/if}>{$ia.name}</option>
											{/foreach}
										</select>
									</div>
								</div>
								<div class="form-group" invoice_algo_id="2" {if $settings.data.invoice_algo_id != 2}style="display:none"{/if}>
									<label class="col-xs-6 control-label">Детализация списаний по услуге</label>
									<div class="col-xs-5">
										<select class="form-control" name="settings[data][service_details][service_class_id]">
											<option value="0">не добавлять</option>
											{foreach $service_class as $sc}
											<option value="{$sc.id}" {if $settings.data.service_details.service_class_id == $sc.id}selected{/if}>{$sc.name}</option>
											{/foreach}
										</select>
									</div>
								</div>
								<div class="form-group">
									<label class="col-xs-6 control-label"></label>
									<div class="col-xs-5">
										<div class="checkbox">
											<label>
												<input name="settings[data][f_autogen]" value="0" type="hidden" >
												<input name="settings[data][f_autogen]" 
												type="checkbox" value="1" {if $settings.data.f_autogen}checked="checked"{/if}>Формировать автоматически
											</label>
										</div>
									</div>
								</div>
								
								<div name="autogen_settings" {if !$settings.data.f_autogen}style="display:none"{/if}>
									<div class="form-group" >
										<label class="col-xs-6 control-label">Порядок формирования</label>
										<div class="col-xs-5">
											<select class="form-control" name="settings[data][autogen_data][logic]">
												{foreach $invoice_autogen_logic as $id => $ia}
												<option value="{$id}" {if $settings.data.autogen_data.logic == $id}selected{/if}>{$ia.name}</option>
												{/foreach}
											</select>
										</div>
									</div>

									<div class="form-group" autogen_logic="1" {if $settings.data.autogen_data.logic != 1}style="display:none"{/if}>
										<label class="col-xs-6 control-label">Дата(день) формирования документа</label>
										<div class="col-xs-5">
											<input name="settings[data][autogen_data][date]" class="form-control" validate="integer,non-empty,min:1,max:32" value="{if $settings.data.autogen_data.date != ''}{$settings.data.autogen_data.date}{else}1{/if}">
										</div>
									</div>
									
									<div class="form-group" autogen_logic="2" {if $settings.data.autogen_data.logic != 2}style="display:none"{/if}>
										<label class="col-xs-6 control-label">Через N дней после закрытия РП</label>
										<div class="col-xs-5">
											<input name="settings[data][autogen_data][days_after]" class="form-control" validate="integer,non-negative,non-empty" value="{if $settings.data.autogen_data.days_after != ''}{$settings.data.autogen_data.days_after}{else}0{/if}">
										</div>
									</div>
									
									<div class="form-group" autogen_logic="3" {if $settings.data.autogen_data.logic != 3}style="display:none"{/if}>
										<label class="col-xs-6 control-label">За N дней до закрытия РП</label>
										<div class="col-xs-5">
											<input name="settings[data][autogen_data][days_before]" class="form-control" validate="integer,non-negative,non-empty" value="{if $settings.data.autogen_data.days_before != ''}{$settings.data.autogen_data.days_before}{else}7{/if}">
										</div>
									</div>

									<div class="form-group">
										<label class="col-xs-6 control-label">Время формирования документа</label>
										<div class="col-xs-5">
											<input name="settings[data][autogen_data][time]" type="hidden" value="{$settings.data.autogen_data.time}">
											<div class="input-group">
												<input name="autogen_time" type="text" class="form-control" value="" validate="non-empty">
												<span class="input-group-addon" >
													<i name="autogen_time_btn" class="fa fa-clock-o"></i>
												</span>
											</div>
										</div>
									</div>																		
									
								</div>
								
								<div class="form-group">
									<label class="col-xs-6 control-label"></label>
									<div class="col-xs-5">
										<div class="checkbox">
											<label>
												<input name="settings[data][filter_data][ignore_no_payment]" value="0" type="hidden" >
												<input name="settings[data][filter_data][ignore_no_payment]" 
												type="checkbox" value="1" {if $settings.data.filter_data.ignore_no_payment}checked="checked"{/if}>Не формировать, если оплаты не требуется
											</label>
										</div>
									</div>
								</div>

								
							</div>
						</div>
					</div>
				</div>
								
			</div>
		</div>


	{else if $settings.name == 'pay_in_type'}	

		<div class="row">
			<div class="col-xs-12">
				<div class="form-group">
					<label class="col-xs-4 control-label">ID</label>
					<div class="col-xs-3">
						<input class="form-control" name="settings[id]" value="{if $settings.id}{$settings.id}{/if}" disabled >
						<input type="hidden" name="settings[data][id]" value="{$settings.data.id}">
					</div>
				</div>				
				<div class="form-group">
					<label class="col-xs-4 control-label">Название</label>
					<div class="col-xs-7">
						<input class="form-control" name="settings[data][name]" value="{$settings.data.name|escape}" >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label"></label>
					<div class="col-xs-6">
						<div class="checkbox">
							<label>
								<input name="settings[data][virtual_money]" type="hidden" value="0">
								<input name="settings[data][virtual_money]" 
								type="checkbox" value="1" {if $settings.data.virtual_money}checked="checked"{/if}>
								Виртуальный платеж
							</label>
						</div>
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Комиссия платежной системы</label>
					<div class="col-xs-3">
						<div class="input-group">
							<input class="form-control" name="settings[data][fee_percent]" value="{$settings.data.fee_percent}"
								   validate="number,non-negative"
								   placeholder="0">
							<span class="input-group-addon">
								<i class="fa fa-percent"></i>
							</span>
						</div>
						
					</div>
					<label class="col-xs-4 control-label"><i class="comment pull-left">(для отчетов)</i></label>
				</div>
				
				

				<div class="form-group">
					<label class="col-xs-4 control-label"></label>
					<div class="col-xs-6">
						<div class="checkbox">
							<label>
								<input name="settings[data][receipt]" type="hidden" value="0">
								<input name="settings[data][receipt]" 
								type="checkbox" value="1" {if $settings.data.receipt}checked="checked"{/if}>
								Формировать фискальный чек
							</label>
						</div>
					</div>
				</div>
				<div name="receipt_settings" {if !$settings.data.receipt}style="display:none"{/if}>
					<div class="form-group">
						<label class="col-xs-5 control-label"></label>
						<div class="col-xs-5">
							<div class="checkbox">
								<label>
									<input name="settings[data][data][receipt_by_default]" type="hidden" value="0">
									<input name="settings[data][data][receipt_by_default]" 
									type="checkbox" value="1" {if $settings.data.data.receipt_by_default}checked="checked"{/if}>
									Автоматически выбирать чекбокс <b>"Формировать фискальный чек"</b> при добавлении платежа вручную
								</label>
							</div>
						</div>
					</div>
					<div class="form-group">
						<label class="col-xs-5 control-label"></label>
						<div class="col-xs-5">
							<div class="checkbox">
								<label>
									<input name="settings[data][data][receipt_item_name]" type="hidden" value="0">
									<input name="settings[data][data][receipt_item_name]" 
									type="checkbox" value="1" {if $settings.data.data.receipt_item_name}checked="checked"{/if}>
									Отображать поле <b>"Назначение платежа"</b> (для чека) при добавлении платежа вручную
								</label>
							</div>
						</div>
					</div>
					<div class="form-group">
						<label class="col-xs-5 control-label"></label>
						<label class="col-xs-3 control-label" style="padding-left: 0;">Признак предмета расчета</label>
						<div class="col-xs-3">
							<select name="settings[data][data][receipt_payment_object]" class="form-control">
								<option></option>
								<option value="1" {if $settings.data.data.receipt_payment_object == 1}selected{/if}>ТОВАР</option>
								<option value="3" {if $settings.data.data.receipt_payment_object == 3}selected{/if}>РАБОТА</option>
								<option value="4" {if $settings.data.data.receipt_payment_object == 4}selected{/if}>УСЛУГА</option>
							</select>
						</div>
					</div>
				</div>
				
				
				<div class="form-group">
				</div>
			</div>
		</div>



	{else if $settings.name == 'pay_out_type'}	

		<div class="row">
			<div class="col-xs-12">
				<div class="form-group">
					<label class="col-xs-4 control-label">ID</label>
					<div class="col-xs-3">
						<input class="form-control" name="settings[id]" value="{if $settings.id}{$settings.id}{/if}" disabled >
						<input type="hidden" name="settings[data][id]" value="{$settings.data.id}">
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Название</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][name]" value="{$settings.data.name|escape}" >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label"></label>
					<div class="col-xs-6">
						<div class="checkbox">
							<label>
								<input name="settings[data][virtual_money]" type="hidden" value="0">
								<input name="settings[data][virtual_money]" 
								type="checkbox" value="1" {if $settings.data.virtual_money}checked="checked"{/if}>
								Виртуальный платеж
							</label>
						</div>
					</div>
				</div>

			</div>
		</div>



	{else if $settings.name == 'contract_template'}	
		<div class="row">
			<div class="col-xs-12">
				<div class="form-group">
					<label class="col-xs-4 control-label">ID</label>
					<div class="col-xs-3">
						<input class="form-control" name="settings[id]" value="{if $settings.id}{$settings.id}{/if}" disabled >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Название</label>
					<div class="col-xs-6">
						<input class="form-control" name="settings[data][name]" value="{$settings.data.name}" >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label"></label>
					<div class="col-xs-6">
						<div class="input-group">
						<label class="input-group-btn" name="file_btn"  >
							<span class="btn btn-primary">
								Файл шаблона &hellip;<input name="contract_template" style="display: none;" type="file" accept=".docx">
							</span>
						</label>
						<input class="form-control" readonly type="text" name="filename">
						</div>
					</div>
				</div>
			</div>
		</div>


	{else if $settings.name == 'autofill'}
		<div class="row">
			<div class="col-xs-12">
				<div class="form-group">
					<label class="col-xs-3 control-label">ID</label>
					<div class="col-xs-4">
						<input class="form-control" name="settings[id]" value="{if $settings.id}{$settings.id}{/if}" disabled >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-3 control-label">Название</label>
					<div class="col-xs-8">
						<input class="form-control" name="settings[data][name]" value="{$settings.data.name}" readonly >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-3 control-label">Сервис автозаполнения</label>
					<div class="col-xs-4">
						{$as=$settings.data.autofill_service}
						<select name="settings[data][autofill_service]" class="form-control">
							<option value="dadata" {if $as == 'dadata' || $as == ''}selected{/if}>DaData</option>
						</select>
					</div>
				</div>
				<div autofill_service="dadata">
					<div class="form-group">
						<label class="col-xs-3 control-label">API-ключ</label>
						<div class="col-xs-8">
							<input class="form-control" name="settings[data][api_key]" value="{$settings.data.api_key}" >
						</div>
					</div>
					<div class="form-group">
						<label class="col-xs-3 control-label">Секретный ключ</label>
						<div class="col-xs-8">
							<input class="form-control" name="settings[data][secret_key]" value="{$settings.data.secret_key}" >
						</div>
					</div>
				</div>
			</div>
		</div>
	{else if $settings.name == 'autocheck'}
		<div class="row">
			<div class="col-xs-12">
				<div class="form-group">
					<label class="col-xs-3 control-label">ID</label>
					<div class="col-xs-4">
						<input class="form-control" name="settings[id]" value="{if $settings.id}{$settings.id}{/if}" disabled >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-3 control-label">Название</label>
					<div class="col-xs-8">
						<input class="form-control" name="settings[data][name]" value="{$settings.data.name}" readonly >
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-3 control-label">Сервис проверки</label>
					<div class="col-xs-4">
						{$as=$settings.data.autocheck_service}
						<select name="settings[data][autocheck_service]" class="form-control">
							<option value="parser-api" {if $as == 'parser-api' || $as == ''}selected{/if}>parser-api.com</option>
						</select>
					</div>
				</div>
				<div autofill_service="dadata">
					<div class="form-group">
						<label class="col-xs-3 control-label">API-ключ</label>
						<div class="col-xs-8">
							<input class="form-control" name="settings[data][api_key]" value="{$settings.data.api_key}" >
						</div>
					</div>
				</div>
			</div>
		</div>

	{/if}

{/block}


{block name=ext_buttons}
	{if $settings.name == 'contract_template'}	
	<div class="pull-left panel-std-btn">
		<input type="button" name="download_contract_template" contract_template_id="{$settings.id}" class="btn btn-link" value="Скачать файл шаблона договора" {if !$settings.id}disabled{/if}>
	</div>
	{/if}
{/block}

{if $settings.name == 'invoice_type'}
{block name=settings_edit_cb}{/block}
{/if}

{block name=settings_edit_ctl}settings_edit,bl_billing_settings_edit{/block}
