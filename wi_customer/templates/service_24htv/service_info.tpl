{extends file='bl_customer_portal/service_info.tpl'}


{block name=extended_service_info}
	{if $account_params}
    <tr>
        <td>Номер телефона используемого для регистрации</td>
        <td style="font-size:1.5rem; line-height:1.5rem">
			{$account_params[0].phone}<br>
        </td>
    </tr>
	{/if}

	{if $packet}
    <tr>
        <td>Телевизионные каналы</td>
        <td>
			<span style="font-size:1.5rem; line-height:1.5rem; margin-right:6px;">{$packet.channels|@count}</span> {$tools->get_number_ending({$packet.channels|@count},array('канал','канала','каналов'))}
            <div style="float:right" data-toggle="collapse" class="collapsed" href="#channel-info-frame" ><a class="link">Список каналов <i class="fa fa-angle fa-lg" style="margin-left:8px; margin-top:4px;float:right;"></i></a></div>
        </td>
    </tr>
		{if $packet.base_packets}
		<tr>
			<td>Требует подключения любого базового пакета из списка</td>
			<td><b>{foreach $packet.base_packets as $id => $name name=base_packets}{if $smarty.foreach.base_packets.index}, {/if}{$name}{/foreach}</b></td>
		</tr>
		{/if}
    {/if}
{/block}

{block name=bottom_service_info}

    <div class="collapse" id="channel-info-frame">
    	<div style="" class="channels-list">
        {if $packet}
        {foreach $packet.channels as $c}
        <div class="channel-icon" style="background-image:url('{$c.icon}?w=124&h=70')">{$c.name}</div>
        {/foreach}
        {/if}
        </div>
    </div>

{/block}

{block name=css}
	<link rel="stylesheet" href="/templates/service_24htv/css/service_24htv.css">
{/block}