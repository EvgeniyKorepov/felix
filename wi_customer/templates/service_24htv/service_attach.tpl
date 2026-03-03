{extends file='bl_customer_portal/service_attach.tpl'}


{block name=service_options}

{* проверяем: зарегистрирован ли уже данный абонент в сервисе 24часаТВ, если нет, запрашиваем номер телефона *}
{$count=$account_params|@count}
{if $count <= 0}
    <tr>
        <td><b>Номер телефона</b><br>Укажите номер телефона который будет в дальнейшем использоваться<br>(или уже был использован) для регистрации оборудования в сервисе &laquo;24часаТВ&raquo;.</td>
        <td style="vertical-align:middle">
			<input name="phone" class="form-control" type="text" format="{$phone_format[1].format}" style="max-width:250px" />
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
		{$warning=1}
		{foreach $account_packet as $p}{if $packet.base_packets[$p.id]}{$warning=0}{break}{/if}{/foreach}
	<tr>
		<td>{if $warning}<i class="fa fa-exclamation-triangle" style="margin-right: 8px;color: #ffa200;"></i>{/if}Требует подключения любого базового пакета каналов из списка</td>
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

{block name=buttons}
	{$disabled=1}
	{if $packet.base_packets}
		{foreach $account_packet as $p}{if $packet.base_packets[$p.id]}{$disabled=0}{break}{/if}{/foreach}
	{else}
		{$disabled=0}
	{/if}
	<button name="btn_do_service_attach" type="button" class="btn btn-wide btn-primary" {if $disabled}disabled{/if} >Подключить</button>
	<button name="btn_cancel" type="button" class="btn btn-secondary btn-wide" >Отмена</button>
{/block}


{block name=css}
	<link rel="stylesheet" href="/templates/service_24htv/css/service_24htv.css">
{/block}


{block name=script}
		<script src="/templates/common/lib/jquery.maskedinput/jquery.maskedinput.js"></script>
		<script src="/templates/bl_customer_portal/service_attach.js"></script>
		<script src="/templates/service_24htv/service_attach.js"></script>
{/block}
