{include file="common/i18n/i18n.tpl"}

{if $inv_item}
<table class="table table-frame">
	<thead>
	<tr>
		<td>Модель оборудования</td><td>Серийный номер</td><td>Дата установки</td><td style="width: 0"></td>
	</tr>
	</thead>
	<tbody name="component_inv_item_table">
	{foreach $inv_item as $i}
	<tr>
		<td>
			{$i.inv_item_type.name}{if $i.inv_item_type.comment}<i class="comment">{$i.inv_item_type.comment}</i>{/if}	
		</td>
		<td>
			{if $i.sn_list != ''}
				{$sn_list="\n"|explode:$i.sn_list}
				{$first=1}
				{foreach $sn_list as $e}{$sn="|"|explode:$e}{if !$first}, {/if}{if $sn_type[$sn[0]].short_name}{$sn_type[$sn[0]].short_name}: {/if}{$sn[1]}{$first= 0}{/foreach}
			{/if}
		</td>
		<td>
			{if $i.date_last_movement}{$i.date_last_movement|date_format:$i18n.date_format.date}{/if}
		</td>
		<td>
			{if $i.last_movement_id}
			<a name="del_inv_movement" last_movement_id="{$i.last_movement_id}" 
			   {if $smarty.now > $i.date_last_movement+86400}class="disabled"{/if}
			confirm='Вы действительно хотите отменить установку абонентского оборудования <b>{$i.inv_item_type.name}{if $i.sn_list != ''},
				{$sn_list="\n"|explode:$i.sn_list}
				{$first=1}
				{foreach $sn_list as $e}{$sn="|"|explode:$e}{if !$first}, {/if}{if $sn_type[$sn[0]].short_name}{$sn_type[$sn[0]].short_name}: {/if}{$sn[1]}{$first= 0}{/foreach}
			{/if}</b> и списание ДС ?'><i class="fa fa-remove"></i></a>
			{/if}
		</td>
	</tr>
	{/foreach}
	</tbody>
</table>
{/if}
