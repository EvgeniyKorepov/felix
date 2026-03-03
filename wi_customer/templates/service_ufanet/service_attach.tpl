{extends file='bl_customer_portal/service_attach.tpl'}

{block name=service_options}

{* проверяем: зарегистрирован ли уже данный абонент в сервисе Ufanet, если нет, запрашиваем номер телефона *}
{$count=$account_params|@count}
{if $count <= 0}
    <tr>
        <td><b>Номер телефона</b><br>Укажите номер телефона который в дальнейшем может использоваться для авторизации в мобильном приложении.</td>
        <td style="vertical-align:middle">
			<input name="phone" class="form-control" type="text" format="{$phone_format[1].format}" style="max-width:250px" />
        </td>
    </tr>
{/if}
	{if $service_params.address_match_required && !$address_match}
	<tr>
		<td colspan="2"><i class="fa fa-exclamation-triangle" style="margin-right: 8px;color: #ffa200;"></i>Услуга недоступна по адресу подключения абонента</td>	
	</tr>
	{/if}
{/block}

{block name=buttons}
	{$disabled=0}
	{if $service_params.address_match_required && !$address_match}
		{$disabled=1}
	{/if}
	<button name="btn_do_service_attach" type="button" class="btn btn-wide btn-primary" {if $disabled}disabled{/if} >Подключить</button>
	<button name="btn_cancel" type="button" class="btn btn-secondary btn-wide" >Отмена</button>
{/block}

{block name=script}
		<script src="/templates/common/lib/jquery.maskedinput/jquery.maskedinput.js"></script>
		<script src="/templates/bl_customer_portal/service_attach.js"></script>
		<script src="/templates/service_ufanet/service_attach.js"></script>
{/block}

