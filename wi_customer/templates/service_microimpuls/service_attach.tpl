{extends file='bl_customer_portal/service_attach.tpl'}


{block name=service_options}

{if $microimpuls_tariff}
    <tr>
        <td>Телевизионные каналы</td>
        <td>
			<span style="font-size:1.5rem; line-height:1.5rem; margin-right:6px;">{$microimpuls_tariff.channels|@count}</span> {$tools->get_number_ending({$microimpuls_tariff.channels|@count},array('канал','канала','каналов'))}
            <div style="float:right" data-toggle="collapse" class="collapsed" href="#channel-info-frame" ><a class="link">Список каналов <i class="fa fa-angle fa-lg" style="margin-left:8px; margin-top:4px;float:right;"></i></a></div>
        </td>
    </tr>
{/if}

{/block}


{block name=bottom_service_info}

    <div class="collapse" id="channel-info-frame">
    	<div style="" class="channels-list">
        {if $microimpuls_tariff}
        {foreach $microimpuls_tariff.channels as $c}
        <div class="channel-icon" style="background-image:url('{$c.icon}?w=124&h=70')">{$c.name}</div>
        {/foreach}
        {/if}
        </div>
    </div>

{/block}

{block name=buttons}
	<button name="btn_do_service_attach" type="button" class="btn btn-wide btn-primary" {if $disabled}disabled{/if} >Подключить</button>
	<button name="btn_cancel" type="button" class="btn btn-secondary btn-wide" >Отмена</button>
{/block}


{block name=css}
	<link rel="stylesheet" href="/templates/service_microimpuls/css/service_microimpuls.css">
{/block}


{block name=script}
		<script src="/templates/bl_customer_portal/service_attach.js"></script>
{/block}
