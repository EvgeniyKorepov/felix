{extends file='bl_customer_portal/service_info.tpl'}

{block name=extended_service_info}
	{if $account_params}
    <tr>
        <td>Параметры подключения</td>
        <td>
			<table>
				<tr><td style="border-top:0">Логин:</td><td style="border-top:0;font-size:1.5rem; line-height:1.5rem">{$account_params[0].username}</td></tr>
				<tr><td>Пароль:</td><td style="font-size:1.5rem; line-height:1.5rem">{$account_params[0].password}</td></tr>
			</table>
        </td>
    </tr>
	{/if}
	{if $package}
	{$total_count=0}
	{foreach $package as $p}{foreach $p.data as $d}{if !$d.disabled}{$total_count=$total_count+1}{/if}{/foreach}{/foreach}
    <tr>
        <td>Телевизионные каналы</td>
        <td>
			<span style="font-size:1.5rem; line-height:1.5rem; margin-right:6px;">{$total_count}</span> {$tools->get_number_ending({$total_count},array('канал','канала','каналов'))}
            <div style="float:right" data-toggle="collapse" class="collapsed" href="#channel-info-frame" ><a class="link">Список каналов <i class="fa fa-angle fa-lg" style="margin-left:8px; margin-top:4px;float:right;"></i></a></div>
        </td>
    </tr>
	{/if}
{/block}

{block name=bottom_service_info}

    <div class="collapse" id="channel-info-frame">
    	<div style="" class="channels-list">
        {if $package}
        {foreach $package as $p}
			{foreach $p.data as $d}
			{if !$d.disabled}
        	<div class="channel-icon" {if $d.media_img_url}style="background-image: url({$d.media_img_url})"{/if}>{$d.name}</div>
			{/if}
			{/foreach}
        {/foreach}
        {/if}
        </div>
    </div>

{/block}

{block name=css}
	<link rel="stylesheet" href="/templates/service_iptvportal/css/service_iptvportal.css">
{/block}
