{extends file='bl_customer_portal/service_info.tpl'}

{block name=extended_service_info}
	{if $account_params}
    <tr>
        <td>Параметры подключения</td>
        <td>
			<table>
				<tr><td style="border-top:0">Логин:</td><td style="border-top:0;font-size:1.5rem; line-height:1.5rem">{$account_params[0].login}</td></tr>
				<tr><td>Пароль:</td><td style="font-size:1.5rem; line-height:1.5rem">{$account_params[0].password}</td></tr>
				<!--tr><td colspan="2"><a style="font-size:1.5rem; line-height:1.5rem" target="_blank" href="https://tvip.ru/ru/login">Перейти к сервису &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <i style="margin-left: -29px;display: inline-block;color: #2c9dff;margin-right: 6px;" class="fa fa-film"></i><b>TVIP</b></a></td></tr-->
			</table>
        </td>
    </tr>
	{/if}

	<tr>
        <td>Телевизионные каналы</td>
        <td>
			<span style="font-size:1.5rem; line-height:1.5rem; margin-right:6px;">{$tariff_channels|@count}</span> {$tools->get_number_ending({$tariff_channels|@count},array('канал','канала','каналов'))}
            <div style="float:right" data-toggle="collapse" class="collapsed" href="#channel-info-frame" ><a class="link">Список каналов <i class="fa fa-angle fa-lg" style="margin-left:8px; margin-top:4px;float:right;"></i></a></div>
        </td>
    </tr>
	
{/block}

{block name=bottom_service_info}

    <div class="collapse" id="channel-info-frame">
    	<div style="" class="channels-list">
        {if $tariff_channels}
        {foreach $tariff_channels as $s}
        <div class="channel-icon" style="background-image:url('{$s.logo_url}')">{$s.name}</div>
        {/foreach}
        {/if}
        </div>
    </div>

{/block}

{block name=css}
	<link rel="stylesheet" href="/templates/service_tvip/css/service_tvip.css">
{/block}