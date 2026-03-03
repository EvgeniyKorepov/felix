{extends file='bl_customer_portal/service_attach.tpl'}

{block name=service_options}
	{if $channels}
    <tr>
        <td>Телевизионные каналы</td>
        <td>
			{$count=0}
			{foreach $channels as $c}
				{$count1=$c.data|@count}
				{assign var=count value=$count+$count1}
			{/foreach}
			<span style="font-size:1.5rem; line-height:1.5rem; margin-right:6px;">{$count}</span> {$tools->get_number_ending({$count},array('канал','канала','каналов'))}
            <div style="float:right" data-toggle="collapse" class="collapsed" href="#channel-info-frame" ><a class="link">Список каналов <i class="fa fa-angle fa-lg" style="margin-left:8px; margin-top:4px;float:right;"></i></a></div>
        </td>
    </tr>
    {/if}
	{if $service_params.extra_packet == '1'}
		{$warning=1}
		{foreach $account_packet as $p}{if $p.extra_packet != '1'}{$warning=0}{break}{/if}{/foreach}
		{if $warning}
	<tr>
		<td style="color:#ff0000"><i class="fa fa-exclamation-triangle" style="margin-right: 8px;color: #ffa200;"></i>Требует подключения основного пакета каналов</td><td></td>
	</tr>
		{/if}
	{/if}

{/block}

{block name=bottom_service_info}

    <div class="collapse" id="channel-info-frame">
    	<div style="" class="channels-list">
        {if $channels}
		{foreach $channels as $c}
			{foreach $c.data as $p}
			<div class="channel-icon" style="background-image:url('{$p.image}')">{$p.name}</div>
			{/foreach}
		{/foreach}
        {/if}
        </div>
    </div>

{/block}

{block name=buttons}
	{$disabled=1}
	{if $service_params.extra_packet == '1'}
		{foreach $account_packet as $p}{if $p.extra_packet != '1'}{$disabled=0}{break}{/if}{/foreach}
	{else}
		{$disabled=0}
	{/if}
	<button {if !$disabled}name="btn_do_service_attach"{/if} type="button" class="btn btn-wide btn-primary" {if $disabled}disabled{/if} >Подключить</button>
	<button name="btn_cancel" type="button" class="btn btn-secondary btn-wide" >Отмена</button>
{/block}



{block name=css}
	<link rel="stylesheet" href="/templates/service_smotreshka/css/service_smotreshka.css">
{/block}

