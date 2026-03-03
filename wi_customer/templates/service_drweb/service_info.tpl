{extends file='bl_customer_portal/service_info.tpl'}


{block name=extended_service_info}
	{if $account_service}
    <tr>
        <td>Ссылка на дистрибутив</td>
        <td>
        	<a class="link" href="{$account_params[0].download_link}" >{$account_params[0].download_link}</a>
        </td>
    </tr>
	{/if}
{/block}

