{extends file='bl_customer_portal/service_info.tpl'}


{block name=extended_service_info}
	{if $account_service}
    <tr>
        <td>Параметры подключения</td>
        <td>
        	{foreach $account_params as $ap}
				{$ap.string}<br>
			{/foreach}
        </td>
    </tr>
	{/if}
{/block}

