{extends file='bl_customer_portal/service_attach.tpl'}


{block name=service_options}

{* анализируем число локальных IP адресов доступных для подключения услуги *}
{$count=$account_params|@count}
{$local_count=0}
{$account_params_id=0}
{foreach $account_params as $ap}
	{if $ap.params['real_ip']}{continue}{/if}
	{$ok=1}
	{foreach $usage as $u}
		{if $u.account_params_id == $ap.id}
			{$ok=0}
			{break}
		{/if}
	{/foreach}
	{if $ok}
		{$local_count=$local_count+1}
		{$account_params_id=$ap.id}
	{/if}
{/foreach}


{if $count > 1}
    <tr>
        <td>Локальный адрес</td>
        <td>
			{if $local_count}
			<select name="account_params_id" class="form-control">
				{foreach $account_params as $ap}
					{if $ap.params['real_ip']}{continue}{/if}
					{$ok=1}
					{foreach $usage as $u}
						{if $u.account_params_id == $ap.id}
							{$ok=0}
							{break}
						{/if}
					{/foreach}
					{if $ok}
						<option value="{$ap.id}">{$ap.string}</option>
					{/if}
				{/foreach}
			</select>
			{else}
			нет локальных адресов доступных для подключения услуги
			{/if}
        </td>
    </tr>
{else}
	{if $account_params_id}
		<input type="hidden" name="account_params_id" value="{$account_params_id}" />
	{/if}
{/if}


{/block}


{block name=script}
		<script src="/templates/bl_customer_portal/service_attach.js"></script>
		<script src="/templates/service_real_ip/service_attach.js"></script>
{/block}
