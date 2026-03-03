{extends file='bl_customer_portal/service_info.tpl'}

{block name=extended_service_info}
	{if $account_params}
    <tr>
        <td>Параметры подключения</td>
        <td>
			<table>
				<tr><td style="border-top:0">Логин:</td><td style="border-top:0;font-size:1.5rem; line-height:1.5rem">{$account_params[0].login}</td></tr>
				<tr><td>Пароль:</td><td style="font-size:1.5rem; line-height:1.5rem">{$account_params[0].password}</td></tr>
				{if $account_params[0].phone}
				<tr><td>Номер телефона:</td><td style="font-size:1.5rem; line-height:1.5rem">{$account_params[0].phone}</td></tr>
				{/if}
			</table>
        </td>
    </tr>
	{else}
	{if $service_params.address_match_required && !$address_match}
	<tr>
		<td colspan="2"><i class="fa fa-exclamation-triangle" style="margin-right: 8px;color: #ffa200;"></i>Услуга недоступна по адресу подключения абонента</td>	
	</tr>
	{/if}
	{/if}
{/block}

