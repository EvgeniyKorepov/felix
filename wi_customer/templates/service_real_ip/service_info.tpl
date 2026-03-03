{extends file='bl_customer_portal/service_info.tpl'}


{block name=extended_service_info}
	{if $account_service}
    <tr>
        <td>Параметры подключения</td>
        <td>
			{$account_params.string}<br>
        </td>
    </tr>
	{/if}
{/block}

