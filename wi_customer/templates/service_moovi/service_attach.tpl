{extends file='bl_customer_portal/service_attach.tpl'}

{block name=service_options}
    <tr>
        <td>Телевизионные каналы</td>
        <td>
			<span style="font-size:1.5rem; line-height:1.5rem; margin-right:6px;">{$tariff_services|@count}</span> {$tools->get_number_ending({$tariff_services|@count},array('канал','канала','каналов'))}
            <div style="float:right" data-toggle="collapse" class="collapsed" href="#channel-info-frame" ><a class="link">Список каналов <i class="fa fa-angle fa-lg" style="margin-left:8px; margin-top:4px;float:right;"></i></a></div>
        </td>
    </tr>
{/block}

{block name=bottom_service_info}

    <div class="collapse" id="channel-info-frame">
    	<div style="" class="channels-list">
        {if $tariff_services}
        {foreach $tariff_services as $s}
        <div class="channel-icon" style="background-image:url('{$s.logo}')">{$s.name}</div>
        {/foreach}
        {/if}
        </div>
    </div>

{/block}

{block name=css}
	<link rel="stylesheet" href="/templates/service_moovi/css/service_moovi.css">
{/block}
