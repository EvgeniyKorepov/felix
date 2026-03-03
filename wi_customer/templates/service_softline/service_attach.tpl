{extends file='bl_customer_portal/service_attach.tpl'}


{block name=service_options}
{*<pre>{$service_params|@print_r}</pre>*}

{* запрашиваем данные для регистрации (если требуется) *}

		{if $service_params.info_before_attach}
			<tr>
				<td colspan="2"><div style="padding: 30px;border: 1px solid #73baf9;background-color: #f8fcff;">
				<i class="fa fa-info-circle" style="margin-right: 8px;color: #4689fe;"></i>{$service_params.info_before_attach|nl2br}
					</div>
				</td>
			</tr>
		{/if}

		{if $service_params.input_required == 0}{/if}
		{if $service_params.input_required == 3 || $service_params.input_required == 4}
			<td>Выберите способ регистрации</td>
			<td style="vertical-align:middle;padding-left: 0;padding-top:15px">

				<label style="display:block"><input name="reg_type" type="radio" style="margin-right:8px" value="phone" {if $service_params.input_required == 3}checked{/if}>Номер телефона</label>
				<label style="display:block"><input name="reg_type" type="radio" style="margin-right:8px" value="email" {if $service_params.input_required == 4}checked{/if}>Email</label>
				
			</td>
		{/if}
		{if $service_params.input_required == 1 || $service_params.input_required >= 3}
		<tr name="input_email" {if $service_params.input_required == 3}style="display:none"{/if}>
			<td><b>Email</b><br>Укажите Email который будет в дальнейшем использоваться<br>(или уже был использован) для регистрации в сервисе.</td>
			<td style="vertical-align:middle">
				<input name="email" class="form-control" type="text" style="max-width:250px" {if $service_params.input_required != 4 && $service_params.input_required != 1}disabled{/if} />
			</td>
		</tr>
		{/if}
		{if $service_params.input_required == 2 || $service_params.input_required >= 3}
		<tr name="input_phone" {if $service_params.input_required == 4}style="display:none"{/if}>
			<td><b>Номер телефона</b><br>Укажите номер телефона который будет в дальнейшем использоваться<br>(или уже был использован) для регистрации в сервисе.</td>
			<td style="vertical-align:middle">
				<input name="phone" class="form-control" type="text" format="{$phone_format[1].format}" style="max-width:250px" {if $service_params.input_required != 3 && $service_params.input_required != 2}disabled{/if} />
			</td>
		</tr>
		{/if}
			   

{/block}


{block name=bottom_service_info}


{/block}

{block name=buttons}
	{$count=$account_params|@count}
	{if $count <= 0 && $service_params.input_required > 0}{$disabled='disabled'}{/if}

	<button name="btn_do_service_attach" type="button" class="btn btn-wide btn-primary" {$disabled}>Подключить</button>
	<button name="btn_cancel" type="button" class="btn btn-secondary btn-wide" >Отмена</button>
{/block}

{block name=script}
		<script src="/templates/common/lib/jquery.maskedinput/jquery.maskedinput.js"></script>
		<script src="/templates/bl_customer_portal/service_attach.js"></script>
		<script src="/templates/service_softline/service_attach.js"></script>
{/block}

