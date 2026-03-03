{include file="bl_fiber/func.tpl"}
<div class="node_box_edit_link">
	<a name="btn_edit" style="margin-left:15px"><i class="fa fa-pencil-square-o" ></i></a>
</div>
<input type="hidden" name="node_type_id" value="{$node.node_type_id}" >
<input type="hidden" name="address_id" value="{$node.address_id}" >
<table>
	<tr>
		<td>Номер:</td><td style="font-weight:bold;font-size:16px">{$node.num}</td>
	</tr>
	{if $node.name}
	<tr>
		<td>Обозначение:</td><td>{$node.name}</td>
	</tr>
	{/if}
	<tr>
		<td>Геолокация:</td><td>{$node.lat},&nbsp;{$node.lng}</td>
	</tr>
	<tr>
		<td>Схема&nbsp;ВОЛС:</td><td>{$map_.name}</td>
	</tr>
	{if $node.address_id}
	<tr>
		<td>Адрес:</td><td style="font-weight:normal">{if $node.state != ''}<i class="fa fa-circle fa-device-state" state="{$node.state}"></i>{/if}{$node.address.name|escape}</td>
	</tr>
	{/if}
	{if $node.comment}
	<tr>
		<td>Комментарий:</td><td>{$node.comment|escape|nl2br}</td>
	</tr>
	{/if}
	{if $node_file}
	<tr>
		<td>Файлы:</td>
		<td class="node_file_info_cell">
			{foreach $node_file as $nf}
			<p class="node_file_link">
				<a name="open_node_file" node_file_id="{$nf.id}">{call name=mime_type_icon mime_type=$nf.mime_type}
				<span>
				{if $nf.name != ''}{$nf.name|escape}{else}{$nf.filename}{/if}</span></a>{if $nf.comment != ''}<p style="margin-bottom:0"><i class="comment">{$nf.comment|escape|nl2br}</i></p>{/if}
				
			</p>		
			{/foreach}
		</td>
	</tr>
	{/if}

</table>
