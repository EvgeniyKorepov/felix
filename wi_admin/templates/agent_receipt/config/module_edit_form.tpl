{if !$gateway}{$gateway=[]}{/if}
{capture assign=resend_receipt_on_error}
	<div class="form-group">
		<label class="col-xs-4 control-label"></label>
		<div class="checkbox col-xs-8">
			<label>        
				<input name="gateway[resend_receipt_on_error]" type="hidden" value="">
				<input name="gateway[resend_receipt_on_error]" type="checkbox" value="1" {if $gateway.resend_receipt_on_error || !$index}checked{/if}>
				Выполнять повторную отправку чека в случае ошибки
			</label>
		</div>
	</div>

	<div class="form-group" name="resend_receipt_on_error" {if !$gateway.resend_receipt_on_error && $index}style="display:none"{/if}>
		<label class="col-xs-4 control-label">Повторять попытки</label>
		<div class="col-xs-4">
			<input name="gateway[resend_period_duration]" type="text" class="form-control" value="{$gateway.resend_period_duration}" 
				placeholder="5"
			>
		</div>
		<div class="col-xs-4">
			{$u=$gateway.resend_period_unit}
			<select name="gateway[resend_period_unit]" class="form-control">
				<option value="2" {if $u=="2"}selected{/if}>минут</option>
				<option value="3" {if $u=="3"}selected{/if}>часов</option>
				<option value="4" {if $u=="4" || $u==""}selected{/if}>дней</option>
			</select>
		</div>
	</div>
{/capture}


{* АТОЛ Онлайн *}
{if $gateway.type == 'atol-online' || $gateway.type == '' }
	{capture assign=gateway_params}
	<div class="col-sm-12 col-md-6">
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px; padding-top:15px">
				Настройки подключения к АТОЛ Онлайн
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Версия API</label>
			<div class="col-xs-8">
				<select name="gateway[api_version]" class="form-control">
					<option value="v4" {if $gateway.api_version == 'v4' || $gateway.api_version == ''}selected{/if}>v4 (ФФД 1.05)</option>
					<option value="v5" {if $gateway.api_version == 'v5'}selected{/if}>v5 (ФФД 1.2)</option>
				</select>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Адрес (URL) API</label>
			<div class="col-xs-8">
				<input name="gateway[api_url]" type="text" class="form-control" value="{$gateway.api_url|escape}" 
					   api_url_root="https://online.atol.ru/possystem/"
					   placeholder="">
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Идентификатор группы ККТ</label>
			<div class="col-xs-8">
				<input name="gateway[group_code]" type="text" class="form-control" value="{$gateway.group_code|escape}">
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Логин</label>
			<div class="col-xs-8">
				<input name="gateway[login]" type="text" class="form-control" value="{$gateway.login|escape}">
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Пароль</label>
			<div class="col-xs-8">
				<input name="gateway[password]" type="password" class="form-control" value="{$gateway.password|escape}">
			</div>
		</div>
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px; padding-top:15px">
				Настройки приема результатов обработки чеков
			</div>
		</div>
		<div class="form-group">
			{assign var="listen" value=":"|explode:$gateway.receipt_server.listen}
			<label class="col-xs-4 control-label">IP-адрес сервера</label>
			<div class="col-xs-4">
				<input name="gateway_receipt_server_ip" type="text" class="form-control" value="{if $listen[0]}{$listen[0]}{else}0.0.0.0{/if}"
				validate="non-empty,ip-address"
				>
			</div>
			<label class="col-xs-1 control-label">порт</label>
			<div class="col-xs-3">
				<input name="gateway_receipt_server_port" type="text" class="form-control" value="{$listen[1]}"
				placeholder="9900"
				validate="min:1,max:65535"
				>
			</div>
		</div>
		
		<div class="form-group">
			<label class="col-xs-4 control-label">Протокол</label>
			<div class="col-xs-8">
				<select name="gateway[receipt_server][protocol]" class="form-control">
					<option value="http" {if $gateway.receipt_server.protocol == 'http'}selected{/if}>HTTP</option>
					<option value="https" {if $gateway.receipt_server.protocol == 'https'}selected{/if}>HTTPS</option>
				</select>
			</div>
		</div>
		{if $gateway.receipt_server.protocol != 'https'}{$https_disabled= 1}{/if}
		<div name="https_security_settings" style="{if $https_disabled}display:none{/if}">
			<div class="form-group">
				<label class="col-xs-4 control-label">Протокол шифрования</label>
				<div class="col-xs-8">
					<select name="gateway[receipt_server][security_protocol]" class="form-control">
						{$sp=$gateway.receipt_server.security_protocol}
						<option value="" {if $sp == '' || $sp == 'TLS'}selected{/if}>Автоопределение (TLS 1.0-1.3)</option>
						<option value="TLS 1.2" {if $sp == 'TLS 1.2'}selected{/if}>TLS 1.2</option>
						<option value="TLS 1.1" {if $sp == 'TLS 1.1'}selected{/if}>TLS 1.1</option>
						<option value="TLS 1.0" {if $sp == 'TLS 1.0' || $sp == 'TLS 1'}selected{/if}>TLS 1.0</option>
					</select>
				</div>
			</div>
			{if $gateway.receipt_server.public_key == '' || $gateway.receipt_server.private_key == ''}{$use_default_keys= 1}{/if}
			<div class="form-group">
				<label class="col-xs-4 control-label"></label>
				<div class="checkbox col-xs-8">
					<label>                    	
						<input name="use_default_keys" type="checkbox" value="1" {if $use_default_keys}checked{/if}>
						Использовать встроенные ключи шифрования
					</label>
				</div>
			</div>
			<div name="custom_key_paths" style="{if $use_default_keys}display:none{/if}">
				<div class="form-group">
					<label class="col-xs-4 control-label">Публичный ключ</label>
					<div class="col-xs-8">
						<input name="gateway[receipt_server][public_key]" type="text" class="form-control" value="{$gateway.receipt_server.public_key}"
						placeholder="Путь к файлу публичного ключа/цепочки (в формате PEM)"
						>
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Секретный ключ</label>
					<div class="col-xs-8">
						<input name="gateway[receipt_server][private_key]" type="text" class="form-control" value="{$gateway.receipt_server.private_key}"
						placeholder="Путь к файлу секретного ключа (в формате PEM)"
						>
					</div>
				</div>
			</div>
		</div>
		
		<div class="form-group">
			<label class="col-xs-4 control-label">Разрешенные IP-адреса</label>
			<div class="col-xs-8">
				<input name="gateway[receipt_server][allow_from]" type="text" class="form-control" value="{$gateway.receipt_server.allow_from}"
				placeholder="любые"
				validate="ip-ranges"
				>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Callback URL для результатов</label>
			<div class="col-xs-8">
				<input name="gateway[callback_url]" type="text" class="form-control" value="{$gateway.callback_url|escape}" placeholder="https://0.0.0.0:9900">
			</div>
		</div>
		
		{$resend_receipt_on_error}
		
	</div>
	<div class="col-sm-12 col-md-6">
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px; padding-top:15px">
				Настройки формирования чеков
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">ИНН организации</label>
			<div class="col-xs-8">
				<input name="gateway[company][inn]" type="text" class="form-control" value="{$gateway.company.inn|escape}" \>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Место расчетов</label>
			<div class="col-xs-8">
				<input name="gateway[company][payment_address]" type="text" class="form-control" value="{$gateway.company.payment_address|escape}" \>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">EMail отправителя чека</label>
			<div class="col-xs-8">
				<input name="gateway[company][email]" type="text" class="form-control" value="{$gateway.company.email|escape}" \>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Система налогообложения</label>
			<div class="col-xs-8">
				<select name="gateway[company][sno]" class="form-control">
					<option></option>
					<option value="osn" {if $gateway.company.sno == 'osn'}selected{/if}>общая СН</option>
					<option value="usn_income" {if $gateway.company.sno == 'usn_income'}selected{/if}>упрощенная СН (доходы)</option>
					<option value="usn_income_outcome" {if $gateway.company.sno == 'usn_income_outcome'}selected{/if}>упрощенная СН (доходы минус расходы)</option>
					<option value="envd" {if $gateway.company.sno == 'envd'}selected{/if}>единый налог на вмененный доход</option>
					<option value="esn" {if $gateway.company.sno == 'esn'}selected{/if}>единый сельскохозяйственный налог</option>
					<option value="patent" {if $gateway.company.sno == 'patent'}selected{/if}>патентная СН</option>
				</select>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">НДС</label>
			<div class="col-xs-8">
				<select name="gateway[company][vat]" class="form-control">
					<option></option>
					<option value="none" {if $gateway.company.vat == 'none'}selected{/if}>НДС не облагается</option>
					<option value="vat0" {if $gateway.company.vat == 'vat0'}selected{/if}>НДС 0%</option>
					<option value="vat5" {if $gateway.company.vat == 'vat5'}selected{/if}>НДС 5%</option>
					<option value="vat7" {if $gateway.company.vat == 'vat7'}selected{/if}>НДС 7%</option>					
					<option value="vat10" {if $gateway.company.vat == 'vat10'}selected{/if}>НДС 10%</option>
					<option value="vat20" {if $gateway.company.vat == 'vat20'}selected{/if}>НДС 20%</option>					
					<option value="vat105" {if $gateway.company.vat == 'vat105'}selected{/if}>вычисленный НДС 5% от 105% суммы</option>
					<option value="vat107" {if $gateway.company.vat == 'vat107'}selected{/if}>вычисленный НДС 7% от 107% суммы</option>		
					<option value="vat110" {if $gateway.company.vat == 'vat110'}selected{/if}>вычисленный НДС 10% от 110% суммы</option>
					<option value="vat120" {if $gateway.company.vat == 'vat120'}selected{/if}>вычисленный НДС 20% от 120% суммы</option>
				</select>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Описание товарной позиции</label>
			<div class="col-xs-8">
				{$default_item_name="Услуги связи"}
				<input name="gateway[item_name]" type="text" class="form-control" 
				value="{if $gateway.item_name != $default_item_name}{$gateway.item_name}{/if}" 
				placeholder="{$default_item_name}"
				>
			</div>
		</div>
		
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px; padding-top:15px">
				Отправлять чеки для платежей
			</div>
		</div>

		<div name="payment_type_table">
			{include file="agent_receipt/config/payment_type_table.tpl"}
		</div>
	</div>




	{/capture}
{else if $gateway.type == 'ferma'}
	{* Ferma ============================================================================================================= *}
	{capture assign=gateway_params}
	<div class="col-sm-12 col-md-6">
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px; padding-top:15px">
				Настройки подключения к Ferma
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Адрес (URL) API</label>
			<div class="col-xs-8">
				<input name="gateway[api_url]" type="text" class="form-control" value="{$gateway.api_url|escape}" 
					   placeholder="https://ferma.ofd.ru/api/">
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Логин</label>
			<div class="col-xs-8">
				<input name="gateway[login]" type="text" class="form-control" value="{$gateway.login|escape}">
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Пароль</label>
			<div class="col-xs-8">
				<input name="gateway[password]" type="password" class="form-control" value="{$gateway.password|escape}">
			</div>
		</div>
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px; padding-top:15px">
				Настройки приема результатов обработки чеков
			</div>
		</div>
		<div class="form-group">
			{assign var="listen" value=":"|explode:$gateway.receipt_server.listen}
			<label class="col-xs-4 control-label">IP-адрес сервера</label>
			<div class="col-xs-4">
				<input name="gateway_receipt_server_ip" type="text" class="form-control" value="{if $listen[0]}{$listen[0]}{else}0.0.0.0{/if}"
				validate="non-empty,ip-address"
				>
			</div>
			<label class="col-xs-1 control-label">порт</label>
			<div class="col-xs-3">
				<input name="gateway_receipt_server_port" type="text" class="form-control" value="{$listen[1]}"
				placeholder="9910"
				validate="min:1,max:65535"
				>
			</div>
		</div>
		
		<div class="form-group">
			<label class="col-xs-4 control-label">Протокол</label>
			<div class="col-xs-8">
				<select name="gateway[receipt_server][protocol]" class="form-control">
					<option value="http" {if $gateway.receipt_server.protocol == 'http'}selected{/if}>HTTP</option>
					<option value="https" {if $gateway.receipt_server.protocol == 'https'}selected{/if}>HTTPS</option>
				</select>
			</div>
		</div>
		{if $gateway.receipt_server.protocol != 'https'}{$https_disabled= 1}{/if}
		<div name="https_security_settings" style="{if $https_disabled}display:none{/if}">
			<div class="form-group">
				<label class="col-xs-4 control-label">Протокол шифрования</label>
				<div class="col-xs-8">
					<select name="gateway[receipt_server][security_protocol]" class="form-control">
						{$sp=$gateway.receipt_server.security_protocol}
						<option value="" {if $sp == '' || $sp == 'TLS'}selected{/if}>Автоопределение (TLS 1.0-1.3)</option>
						<option value="TLS 1.2" {if $sp == 'TLS 1.2'}selected{/if}>TLS 1.2</option>
						<option value="TLS 1.1" {if $sp == 'TLS 1.1'}selected{/if}>TLS 1.1</option>
						<option value="TLS 1.0" {if $sp == 'TLS 1.0' || $sp == 'TLS 1'}selected{/if}>TLS 1.0</option>
					</select>
				</div>
			</div>
			{if $gateway.receipt_server.public_key == '' || $gateway.receipt_server.private_key == ''}{$use_default_keys= 1}{/if}
			<div class="form-group">
				<label class="col-xs-4 control-label"></label>
				<div class="checkbox col-xs-8">
					<label>                    	
						<input name="use_default_keys" type="checkbox" value="1" {if $use_default_keys}checked{/if}>
						Использовать встроенные ключи шифрования
					</label>
				</div>
			</div>
			<div name="custom_key_paths" style="{if $use_default_keys}display:none{/if}">
				<div class="form-group">
					<label class="col-xs-4 control-label">Публичный ключ</label>
					<div class="col-xs-8">
						<input name="gateway[receipt_server][public_key]" type="text" class="form-control" value="{$gateway.receipt_server.public_key}"
						placeholder="Путь к файлу публичного ключа/цепочки (в формате PEM)"
						>
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Секретный ключ</label>
					<div class="col-xs-8">
						<input name="gateway[receipt_server][private_key]" type="text" class="form-control" value="{$gateway.receipt_server.private_key}"
						placeholder="Путь к файлу секретного ключа (в формате PEM)"
						>
					</div>
				</div>
			</div>
		</div>
		
		<div class="form-group">
			<label class="col-xs-4 control-label">Разрешенные IP-адреса</label>
			<div class="col-xs-8">
				<input name="gateway[receipt_server][allow_from]" type="text" class="form-control" value="{$gateway.receipt_server.allow_from}"
				placeholder="любые"
				validate="ip-ranges"
				>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Callback URL для результатов</label>
			<div class="col-xs-8">
				<input name="gateway[callback_url]" type="text" class="form-control" value="{$gateway.callback_url|escape}" placeholder="https://0.0.0.0:9910">
			</div>
		</div>
		
		{$resend_receipt_on_error}
	
		
	</div>
	<div class="col-sm-12 col-md-6">
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px; padding-top:15px">
				Настройки формирования чеков
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">ИНН организации</label>
			<div class="col-xs-8">
				<input name="gateway[company][inn]" type="text" class="form-control" value="{$gateway.company.inn|escape}" \>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Место расчетов</label>
			<div class="col-xs-8">
				<input name="gateway[company][payment_address]" type="text" class="form-control" value="{$gateway.company.payment_address|escape}" \>
			</div>
		</div>
		<!--div class="form-group">
			<label class="col-xs-4 control-label">EMail отправителя чека</label>
			<div class="col-xs-8">
				<input name="gateway[company][email]" type="text" class="form-control" value="{$gateway.company.email|escape}" \>
			</div>
		</div-->
		<div class="form-group">
			<label class="col-xs-4 control-label">Система налогообложения</label>
			<div class="col-xs-8">
				<select name="gateway[company][sno]" class="form-control">
					<option></option>
					<option value="Common" {if $gateway.company.sno == 'Common'}selected{/if}>общая СН</option>
					<option value="SimpleIn" {if $gateway.company.sno == 'SimpleIn'}selected{/if}>упрощенная СН (доходы)</option>
					<option value="SimpleInOut" {if $gateway.company.sno == 'SimpleInOut'}selected{/if}>упрощенная СН (доходы минус расходы)</option>
					<option value="Unified" {if $gateway.company.sno == 'Unified'}selected{/if}>единый налог на вмененный доход</option>
					<option value="UnifiedAgricultural" {if $gateway.company.sno == 'UnifiedAgricultural'}selected{/if}>единый сельскохозяйственный налог</option>
					<option value="Patent" {if $gateway.company.sno == 'Patent'}selected{/if}>патентная СН</option>
				</select>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">НДС</label>
			<div class="col-xs-8">
				<select name="gateway[company][vat]" class="form-control">
					<option></option>
					<option value="VatNo" {if $gateway.company.vat == 'VatNo'}selected{/if}>НДС не облагается</option>
					<option value="Vat5" {if $gateway.company.vat == 'Vat5'}selected{/if}>НДС 5%</option>
					<option value="Vat7" {if $gateway.company.vat == 'Vat7'}selected{/if}>НДС 7%</option>					
					<option value="Vat10" {if $gateway.company.vat == 'Vat10'}selected{/if}>НДС 10%</option>
					<option value="Vat20" {if $gateway.company.vat == 'Vat20'}selected{/if}>НДС 20%</option>					
					<option value="Vat0" {if $gateway.company.vat == 'Vat0'}selected{/if}>НДС 0%</option>
					<option value="CalculatedVat5105" {if $gateway.company.vat == 'CalculatedVat5105'}selected{/if}>вычисленный НДС 5% от 105% суммы</option>
					<option value="CalculatedVat7107" {if $gateway.company.vat == 'CalculatedVat7107'}selected{/if}>вычисленный НДС 7% от 107% суммы</option>					
					<option value="CalculatedVat10110" {if $gateway.company.vat == 'CalculatedVat10110'}selected{/if}>вычисленный НДС 10% от 110% суммы</option>
					<option value="CalculatedVat20120" {if $gateway.company.vat == 'CalculatedVat20120'}selected{/if}> вычисленный НДС 20% от 120% суммы</option>
				</select>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Описание товарной позиции</label>
			<div class="col-xs-8">
				{$default_item_name="Услуги связи"}
				<input name="gateway[item_name]" type="text" class="form-control" 
				value="{if $gateway.item_name != $default_item_name}{$gateway.item_name}{/if}" 
				placeholder="{$default_item_name}"
				>
			</div>
		</div>
		
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px; padding-top:15px">
				Отправлять чеки для платежей
			</div>
		</div>

		<div name="payment_type_table">
			{include file="agent_receipt/config/payment_type_table.tpl"}
		</div>

	{/capture}
{else if $gateway.type == 'kkm_server'}
	{* KkmServer ============================================================================================================= *}
	{capture assign=gateway_params}
		
	<div class="col-sm-12 col-md-6">
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px; padding-top:15px">
				Настройки подключения к KkmServer
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Адрес (URL) API</label>
			<div class="col-xs-8">
				<input name="gateway[api_url]" type="text" class="form-control" value="{$gateway.api_url|escape}" 
					   placeholder="http://localhost:5893">
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Логин</label>
			<div class="col-xs-8">
				<input name="gateway[login]" type="text" class="form-control" value="{$gateway.login|escape}" 
					   placeholder="User">
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Пароль</label>
			<div class="col-xs-8">
				<input name="gateway[password]" type="password" class="form-control" value="{$gateway.password|escape}">
			</div>
		</div>
		
		{$resend_receipt_on_error}
	
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px; padding-top:15px">
				Отправлять чеки для платежей
			</div>
		</div>
		
		<div name="payment_type_table">
			{include file="agent_receipt/config/payment_type_table.tpl"}
		</div>
		
	</div>
	<div class="col-sm-12 col-md-6">
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px; padding-top:15px">
				Настройки формирования чеков
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">ИНН организации</label>
			<div class="col-xs-8">
				<input name="gateway[company][inn]" type="text" class="form-control" value="{$gateway.company.inn|escape}" \>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Место расчетов</label>
			<div class="col-xs-8">
				<input name="gateway[company][payment_address]" type="text" class="form-control" value="{$gateway.company.payment_address|escape}" \>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">ФИО кассира</label>
			<div class="col-xs-8">
				<input name="gateway[company][cashier_name]" type="text" class="form-control" value="{$gateway.company.cashier_name|escape}"
				placeholder="Administrator"\>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">EMail отправителя чека</label>
			<div class="col-xs-8">
				<input name="gateway[company][email]" type="text" class="form-control" value="{$gateway.company.email|escape}" \>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Система налогообложения</label>
			<div class="col-xs-8">
				<select name="gateway[company][sno]" class="form-control">
					<option></option>
					<option value="0" {if $gateway.company.sno == '0'}selected{/if}>общая СН</option>
					<option value="1" {if $gateway.company.sno == '1'}selected{/if}>упрощенная СН (доходы)</option>
					<option value="2" {if $gateway.company.sno == '2'}selected{/if}>упрощенная СН (доходы минус расходы)</option>
					<option value="3" {if $gateway.company.sno == '3'}selected{/if}>единый налог на вмененный доход</option>
					<option value="4" {if $gateway.company.sno == '4'}selected{/if}>единый сельскохозяйственный налог</option>
					<option value="5" {if $gateway.company.sno == '5'}selected{/if}>патентная СН</option>
				</select>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">НДС</label>
			<div class="col-xs-8">
				<select name="gateway[company][vat]" class="form-control">
					<option></option>
					<option value="5" {if $gateway.company.vat == '5'}selected{/if}>НДС 5%</option>
					<option value="7" {if $gateway.company.vat == '7'}selected{/if}>НДС 7%</option>
					<option value="10" {if $gateway.company.vat == '10'}selected{/if}>НДС 10%</option>
					<option value="20" {if $gateway.company.vat == '20'}selected{/if}>НДС 20%</option>
					<option value="0" {if $gateway.company.vat == '0'}selected{/if}>НДС 0%</option>
					<option value="-1" {if $gateway.company.vat == '-1'}selected{/if}>НДС не облагается</option>
					<option value="105" {if $gateway.company.vat == '105'}selected{/if}>вычисленный НДС 5% от 105% суммы</option>
					<option value="107" {if $gateway.company.vat == '107'}selected{/if}>вычисленный НДС 7% от 107% суммы</option>
					<option value="110" {if $gateway.company.vat == '110'}selected{/if}>вычисленный НДС 10% от 110% суммы</option>
					<option value="120" {if $gateway.company.vat == '120'}selected{/if}>вычисленный НДС 20% от 120% суммы</option>
				</select>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Тип оплаты</label>
			<div class="col-xs-8">
				<select name="gateway[payment_method]" class="form-control">
					<option value="0" {if $gateway.payment_method == '0' || $gateway.payment_method == ''}selected{/if}>Безналичная оплата</option>
					<option value="1" {if $gateway.payment_method == '1'}selected{/if}>Оплата наличными</option>
				</select>
			</div>
		</div>

		<div class="form-group">
			<label class="col-xs-4 control-label">Описание товарной позиции</label>
			<div class="col-xs-8">
				{$default_item_name="Услуги связи"}
				<input name="gateway[item_name]" type="text" class="form-control" 
				value="{if $gateway.item_name != $default_item_name}{$gateway.item_name}{/if}" 
				placeholder="{$default_item_name}"
				>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Шаблон URL чека</label>
			<div class="col-xs-8">
				<div class="input-group">
					<input name="gateway[receipt_url_template]" type="text" 
					class="form-control" value="{$gateway.receipt_url_template|escape}">
					<div class="input-group-btn dropdown">
						<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown">
						<i class="fa fa-code"></i> <span class="caret"></span>
						</button>	
						<ul class="dropdown-menu dropdown-menu-right">
							{literal}
							<li name="num_format" value="{$t}"><a><b>{$t}</b> - Дата/время чека (в виде YYYYMMDD<b>T</b>HHmm)</a></li>
							<li name="num_format" value="{$s}"><a><b>{$s}</b> - Итог (сумма чека)</a></li>
							<li name="num_format" value="{$fn}"><a><b>{$fn}</b> - ФН (номер фискального накопителя)</a></li>
							<li name="num_format" value="{$i}"><a><b>{$i}</b> - ФД (номер фискального документа)</a></li>
							<li name="num_format" value="{$fp}"><a><b>{$fp}</b> - ФП (фискальный признак документа)</a></li>
							<li name="num_format" value="{$n}"><a><b>{$n}</b> - Тип чека (числовой код)</a></li>
							{/literal}
						</ul>
					</div>
				</div>
				
				
			</div>
		</div>
		
		
		{if $gateway.send_receipt_to_client == ''}{$gateway.send_receipt_to_client= 1}{/if}
		<div class="form-group">
			<label class="col-xs-4 control-label"></label>
			<div class="checkbox col-xs-8">
				<label>        
					<input name="gateway[send_receipt_to_client]" type="hidden" value="0">
					<input name="gateway[send_receipt_to_client]" type="checkbox" value="1" {if $gateway.send_receipt_to_client}checked{/if}>
					Отправлять чек клиенту
				</label>
			</div>
		</div>
		
		<div class="form-group" name="send_receipt_to_client" {if $gateway.send_receipt_to_client == 0}style="display:none"{/if}>
			<label class="col-xs-4 control-label">Адрес покупателя</label>
			<div class="col-xs-8">
				<select name="gateway[client_address]" class="form-control">
					<option value="1" {if $gateway.client_address == '1'}selected{/if}>Email</option>
					<option value="2" {if $gateway.client_address == '2'}selected{/if}>Мобильный телефон</option>
					<option value="3" {if $gateway.client_address == '3'}selected{/if}>Телефон или Email (приоритет - телефон)</option>
					<option value="4" {if $gateway.client_address == '4'}selected{/if}>Email или Телефон (приоритет - Email)</option>
				</select>
			</div>
		</div>
		<div class="form-group" name="send_receipt_to_client" {if $gateway.send_receipt_to_client == 0}style="display:none"{/if}>
			<label class="col-xs-4 control-label">Адрес покупателя &quot;по&nbsp;умолчанию&quot;</label>
			<div class="col-xs-8">
				<input name="gateway[default_client_address]" class="form-control" value="{$gateway.default_client_address|escape}" placeholder="не задан"
				>
			</div>
		</div>

		<div class="form-group">
			<label class="col-xs-4 control-label"></label>
			<div class="checkbox col-xs-8">
				<label>        
					<input name="gateway[print_to_paper]" type="hidden" value="">
					<input name="gateway[print_to_paper]" type="checkbox" value="1" {if $gateway.print_to_paper}checked{/if}>
					Печать бумажного чека
				</label>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label"></label>
			<div class="checkbox col-xs-8">
				<label>        
					<input name="gateway[manual_shift]" type="hidden" value="">
					<input name="gateway[manual_shift]" type="checkbox" value="1" {if $gateway.manual_shift}checked{/if}>
					Ручное открытие и закрытие смены
				</label>
			</div>
		</div>
		

	</div>
		
	{/capture}

		
{else if $gateway.type == 'orange_data'}
	{* OrangeData ============================================================================================================= *}
	{capture assign=gateway_params}
		
	<div class="col-sm-12 col-md-6">
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px; padding-top:15px">
				Настройки подключения к OrangeData
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Адрес (URL) API</label>
			<div class="col-xs-8">
						<div class="input-group">
							<input name="gateway[api_url]" type="text" 
							class="form-control" value="{$gateway.api_url|escape}"
							placeholder="https://apip.orangedata.ru:2443/"
							>
							<div class="input-group-btn dropdown">
								<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown">
								<span class="caret"></span>
								</button>	
								<ul class="dropdown-menu dropdown-menu-right">
									{literal}
									<li name="api_url" value=""><a><b>https://apip.orangedata.ru:2443/</b> - тестовое подключение</a></li>
									<li name="api_url" value="https://api.orangedata.ru:12003/"><a><b>https://api.orangedata.ru:12003/</b> - боевое подключение</a></li>
									{/literal}
								</ul>
							</div>
						</div>
				
				<!--input name="gateway[api_url]" type="text" class="form-control" value="{$gateway.api_url|escape}" 
					   placeholder="https://apip.orangedata.ru:2443/"-->
			</div>
		</div>
		
		<div class="form-group">
			<label class="col-xs-4 control-label">Версия ФФД</label>
			<div class="col-xs-4">
				<select name="gateway[ffd_version]" class="form-control">
					<option value="2" {if $gateway.ffd_version == '2' || $gateway.ffd_version == ''}selected{/if}>1.05</option>
					<option value="4" {if $gateway.ffd_version == '4'}selected{/if}>1.2</option>
				</select>
			</div>
		</div>

		
		{$resend_receipt_on_error}
		
		{if $gateway.public_key == '' || $gateway.private_key == '' || $gateway.private_sign_key == ''}{$use_default_keys= 1}{/if}
		<div class="form-group">
			<label class="col-xs-4 control-label"></label>
			<div class="checkbox col-xs-8">
				<label>                    	
					<input name="use_default_keys" type="checkbox" value="1" {if $use_default_keys}checked{/if}>
					Использовать тестовые ключи шифрования
				</label>
			</div>
		</div>
		<div name="custom_key_paths" style="{if $use_default_keys}display:none{/if}">
			<div class="form-group">
				<label class="col-xs-4 control-label">Публичный ключ (для HTTPS)</label>
				<div class="col-xs-8">
					<input name="gateway[public_key]" type="text" class="form-control" value="{$gateway.public_key}"
					placeholder="Путь к файлу публичного ключа/цепочки (в формате PEM)"
					>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Секретный ключ (для HTTPS)</label>
				<div class="col-xs-8">
					<input name="gateway[private_key]" type="text" class="form-control" value="{$gateway.private_key}"
					placeholder="Путь к файлу секретного ключа (в формате PEM)"
					>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Ключ для подписи данных</label>
				<div class="col-xs-8">
					<input name="gateway[private_sign_key]" type="text" class="form-control" value="{$gateway.private_sign_key}"
					placeholder="Путь к файлу секретного ключа (в формате PEM)"
					>
				</div>
			</div>
		</div>		
		
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px; padding-top:15px">
				Отправлять чеки для платежей
			</div>
		</div>
		
		<div name="payment_type_table">
			{include file="agent_receipt/config/payment_type_table.tpl"}
		</div>
		
	</div>
	<div class="col-sm-12 col-md-6">
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px; padding-top:15px">
				Настройки формирования чеков
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">ИНН организации</label>
			<div class="col-xs-8">
				<input name="gateway[company][inn]" type="text" class="form-control" value="{$gateway.company.inn|escape}" 
				validate="non-empty">
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Система налогообложения</label>
			<div class="col-xs-8">
				<select name="gateway[company][sno]" class="form-control">
					<option value="0" {if $gateway.company.sno == '0'}selected{/if}>общая СН</option>
					<option value="1" {if $gateway.company.sno == '1' || $gateway.company.sno == ''}selected{/if}>упрощенная СН (доходы)</option>
					<option value="2" {if $gateway.company.sno == '2'}selected{/if}>упрощенная СН (доходы минус расходы)</option>
					<option value="3" {if $gateway.company.sno == '3'}selected{/if}>единый налог на вмененный доход</option>
					<option value="4" {if $gateway.company.sno == '4'}selected{/if}>единый сельскохозяйственный налог</option>
					<option value="5" {if $gateway.company.sno == '5'}selected{/if}>патентная СН</option>
				</select>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">НДС</label>
			<div class="col-xs-8">
				<select name="gateway[company][tax]" class="form-control">
					<option value="1" {if $gateway.company.tax == '1'}selected{/if}>НДС 20%</option>
					<option value="2" {if $gateway.company.tax == '2'}selected{/if}>НДС 10%</option>
					<option value="3" {if $gateway.company.tax == '3'}selected{/if}>НДС расч. 20/120</option>
					<option value="4" {if $gateway.company.tax == '4'}selected{/if}>НДС расч. 10/110</option>
					<option value="5" {if $gateway.company.tax == '5'}selected{/if}>НДС 0%</option>
					<option value="6" {if $gateway.company.tax == '6' || $gateway.company.tax == ''}selected{/if}>НДС не облагается</option>
					<option value="7" {if $gateway.company.tax == '7'}selected{/if}>НДС 5%</option>
					<option value="8" {if $gateway.company.tax == '8'}selected{/if}>НДС 7%</option>
					<option value="9" {if $gateway.company.tax == '9'}selected{/if}>НДС расч. 5/105</option>
					<option value="10" {if $gateway.company.tax == '10'}selected{/if}>НДС расч. 7/107</option>
				</select>
			</div>
		</div>

		<div class="form-group">
			<label class="col-xs-4 control-label">Группа устройств</label>
			<div class="col-xs-8">
				<input name="gateway[group]" type="text" class="form-control" 
				value="{$gateway.group}" 
				placeholder="по умолчанию"
				>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Назание ключа</label>
			<div class="col-xs-8">
				<input name="gateway[key]" type="text" class="form-control" 
				value="{$gateway.key|escape}" 
				placeholder="ИНН"
				>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Описание товарной позиции</label>
			<div class="col-xs-8">
				{$default_item_name="Услуги связи"}
				<input name="gateway[item_name]" type="text" class="form-control" 
				value="{if $gateway.item_name != $default_item_name}{$gateway.item_name}{/if}" 
				placeholder="{$default_item_name}"
				>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Адрес покупателя</label>
			<div class="col-xs-8">
				<select name="gateway[client_address]" class="form-control">
					<option value="1" {if $gateway.client_address == '1'}selected{/if}>Email</option>
					<option value="2" {if $gateway.client_address == '2'}selected{/if}>Мобильный телефон</option>
					<option value="3" {if $gateway.client_address == '3'}selected{/if}>Телефон или Email (приоритет - телефон)</option>
					<option value="4" {if $gateway.client_address == '4'}selected{/if}>Email или Телефон (приоритет - Email)</option>
				</select>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Адрес покупателя &quot;по&nbsp;умолчанию&quot;</label>
			<div class="col-xs-8">
				<input name="gateway[default_client_address]" class="form-control" value="{$gateway.default_client_address|escape}" placeholder="не задан"				
				>
			</div>
		</div>
		

	</div>
		
	{/capture}
{/if}
		
		

<div class="window" ctl="agent_receipt_module_edit_form">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
				<input name="index" type="hidden" value="{$index}" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
						{if !$index}
							Добавление ККТ
						{else}
							Редактирование параметров взаимодействия с ККТ
						{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
					<div class="row form-inner-lrt">		
						<div class="col-sm-12 col-md-6">
							<div class="form-group">
								<label class="col-xs-4 control-label">Способ взаимодействия с ККТ</label>
								<div class="col-xs-8">
									<select name="gateway[type]" class="form-control">
                                   		{$t=$gateway.type}
                                    	<option value="atol-online" {if $t == '' || $t == 'atol-online'}selected{/if}>Сервис &quot;АТОЛ Онлайн&quot; (atol.online)</option>
                                    	<option value="ferma" {if $t == 'ferma'}selected{/if}>Сервис фискализации &quot;Ferma&quot; (OFD.ru)</option>
                                        <option value="orange_data" {if $t == 'orange_data'}selected{/if}>Сервис фискализации &quot;OrangeData&quot; (orangedata.ru)</option>
                                        <option value="kkm_server" {if $t == 'kkm_server'}selected{/if}>ККМ web-сервер (kkmserver.ru)</option>
									</select>
								</div>
							</div>
						</div>
						<div class="col-sm-12 col-md-6">
							<div class="form-group">
								<label class="col-xs-4 control-label">Название</label>
								<div class="col-xs-8">
									<input name="gateway[name]" type="text" class="form-control" value="{$gateway.name|escape}">
								</div>
							</div>
						</div>

					</div>
					
					<div name="gateway_params" class="row form-inner-lrb">		
						{$gateway_params}
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный ККТ ?" class="btn btn-link btn-delete" value="Удалить"  {if !$index}disabled{/if}/>
                            </div>
							<div class="pull-right panel-std-btn">
								<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
								<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
							</div>
						</div>
					</div>
				</div>	<!-- /modal-footer -->
	
			</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
