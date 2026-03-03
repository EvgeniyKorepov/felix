{extends file='bl_customer_portal/service_info.tpl'}


{block name=extended_service_info}

{if $service_params.info_after_attach}
	<tr>
		<td colspan="2"><div style="padding: 30px;border: 1px solid #73baf9;background-color: #f8fcff;">
		<i class="fa fa-info-circle" style="margin-right: 8px;color: #4689fe;"></i>{$service_params.info_after_attach|nl2br}
			</div>
		</td>
	</tr>
{/if}

{$count=$account_params|@count}
{if $count > 0}
	{$ap= $account_params[0]}
	{if $ap.name == 'phone' || $ap.name == 'email'}
    <tr>
        <td>{if $ap.name == 'phone'}Номер телефона{else}Email{/if}</td>
        <td style="font-size:1.5rem; line-height:1.5rem">{$ap.value}</td>
	</tr>
	{/if}

{/if}


{if $shipping_data && !$service_params.ignore_shipping_data}
	{if $shipping_data.keyList}
    <tr>
        <td>Ключи</td>
        <td>
			<table>
				{foreach $shipping_data.keyList as $k}
				<tr><td style="border-top:0;padding-left:0">{if $k.name == 'key'}Ключ{else if $k.name == 'login'}Логин{else if $k.name == 'password'}Пароль{else}{$k.name}{/if}:</td><td style="border-top:0;font-size:1.5rem; line-height:1.5rem">{$k.value}</td></tr>
				{/foreach}
				{if $shipping_data.embeddedKey == '1'}Ключ встроен в дистрибутив продукта{/if}
			</table>
        </td>
    </tr>
	{/if}
	{if $shipping_data.distrList}
    <tr>
        <td>Дистрибутивы</td>
        <td>
			<table>
				{foreach $shipping_data.distrList as $d}
				<tr><td style="border-top:0;padding-left:0"><a class="link" href="{$d.value}" target="_blank"><i class="fa fa-download" style="margin-right:12px;font-size:1.2rem"></i>{$d.name}</a></td></tr>
				{/foreach}
			</table>
        </td>
    </tr>
	{/if}
	{if $shipping_data.guideList}
    <tr>
        <td>Инструкции</td>
        <td>
			<table>
				{foreach $shipping_data.guideList as $name => $value}
				<tr><td style="border-top:0;padding-left:0"><a class="link" href="{$value}" target="_blank"><i class="fa fa-info-circle" style="margin-right:12px;font-size:1.2rem"></i>{$name}</a></td></tr>
				{/foreach}
			</table>
        </td>
    </tr>
	{/if}
{/if}
{/block}

{block name=bottom_service_info}
{/block}

{block name=css}
{/block}