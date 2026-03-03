{extends file='bl_customer_portal/service_info.tpl'}


{block name=extended_service_info}
	{if $account_params}
    <tr>
        <td>Номер абонемента</td>
        <td style="font-size:1.5rem; line-height:1.5rem">
			{$account_params[0].abonement}<br>
        </td>
    </tr>
    <tr>
        <td>Пароль</td>
        <td style="font-size:1.5rem; line-height:1.5rem">
			{$account_params[0].password}<br>
        </td>
    </tr>
	{/if}

	{if $tariff}
    <tr>
        <td>Телевизионные каналы</td>
        <td>
			<span style="font-size:1.5rem; line-height:1.5rem; margin-right:6px;">{$tariff.channels|@count}</span> {$tools->get_number_ending({$tariff.channels|@count},array('канал','канала','каналов'))}
            <div style="float:right" data-toggle="collapse" class="collapsed" href="#channel-info-frame" ><a class="link">Список каналов <i class="fa fa-angle fa-lg" style="margin-left:8px; margin-top:4px;float:right;"></i></a></div>
        </td>
    </tr>
    {/if}
{/block}

{block name=bottom_service_info}

    <div class="collapse" id="channel-info-frame">
    	<div style="" class="channels-list">
        {if $tariff}
        {foreach $tariff.channels as $c}
        <div class="channel-icon" style="background-image:url('{$c.icon}?w=124&h=70')">{$c.name}</div>
        {/foreach}
        {/if}
        </div>
    </div>

{/block}

{block name=css}
	<link rel="stylesheet" href="/templates/service_microimpuls/css/service_microimpuls.css">
{/block}