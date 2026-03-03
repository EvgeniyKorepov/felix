{extends file='bl_customer_portal/service_info.tpl'}

{block name=extended_service_info}
	{if $account_params}
    <tr>
        <td>Параметры подключения</td>
        <td>
			<table>
				<tr><td style="border-top:0">Логин:</td><td style="border-top:0;font-size:1.5rem; line-height:1.5rem">{$account_params[0].login}</td></tr>
				<tr><td>Пароль:</td><td style="font-size:1.5rem; line-height:1.5rem">{$account_params[0].password}</td></tr>
				<tr><td colspan="2"><a style="font-size:1.5rem; line-height:1.5rem" target="_blank" href="https://megogo.ru/ru/login">Перейти к сервису &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <i style="margin-left: -29px;display: inline-block;color: #2c9dff;margin-right: 6px;" class="fa fa-film"></i><b>MEGOGO</b></a></td></tr>
			</table>
        </td>
    </tr>
	{/if}
{/block}
