{extends file='bl_customer_portal/service_info.tpl'}

{block name=extended_service_info}
    <tr>
        <td>Параметры подключения</td>
        <td style="padding:0">
			<table>
				<tr><td style="border-top:0">Код доступа:</td><td style="border-top:0;font-size:1.5rem; line-height:1.5rem">{$access_code_entry[0].code}</td></tr>
			</table>
        </td>
    </tr>
{/block}

