{include file="bl_fiber/func.tpl"}
<table class="table table-frame">
	<thead>
		<tr>
			<td colspan="4">Файлы
				<a name="node_file" class="pull-right" style="font-style: normal">
					<i class="fa fa-plus fa-green" style="margin-right:8px;"></i> Прикрепить
				</a>
			</td>
		</tr>
	</thead>
	<tbody>
		{foreach $node_file as $nf}
		<tr>
			<td>
				<a name="open_node_file" node_file_id="{$nf.id}">{call name=mime_type_icon mime_type=$nf.mime_type}
				{if $nf.name != ''}{$nf.name|escape}{else}{$nf.filename}{/if}</a>{if $nf.comment != ''}<p style="margin-bottom:0px"><i class="comment">{$nf.comment|escape|nl2br}</i></p>{/if}
			</td>
			<td style="width:30px">
				<a name="download_node_file" node_file_id="{$nf.id}"><i class="fa fa-download"></i></a>
			</td>
			<td style="width:30px">
				<a name="edit_node_file" node_file_id="{$nf.id}"><i class="fa fa-pencil"></i></a>
			</td>
			<td style="width:30px">
				<a name="del_node_file" node_file_id="{$nf.id}" confirm="Вы действительно хотите удалить данный файл ?"><i class="fa fa-remove"style="color:red"></i></a>
			</td>
		</tr>
		{/foreach}
		<tr name="file_progress" style="display:none">
			<td colspan="4">
				<div class="progress" style="margin-bottom:0">
				  <div class="progress-bar progress-bar-striped active" style="width:0"></div>
				</div>
			</td>
		</tr>
	</tbody>
</table>
