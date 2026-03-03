{function mime_type_icon}
	{if $mime_type|strstr:'image'}<i class="fa fa-picture-o" style="margin-right: 8px;"></i>
	{else if $mime_type|strstr:'document' || $mime_type|strstr:'text'}<i class="fa fa-file-text-o" style="margin-right: 8px;"></i>
	{else if $mime_type|strstr:'compressed'}<i class="fa fa-file-archive-o" style="margin-right: 8px;"></i>
	{else}<i class="fa fa-file-o" style="margin-right: 8px;"></i>
	{/if}
{/function}

<table class="table table-frame">
	<thead>
		<tr>
			<td colspan="4">Файлы
				<a {if $customer_document.id}name="customer_document_file"{/if} class="pull-right {if !$customer_document.id}disabled{/if}" style="font-style: normal">
					<i class="fa fa-plus fa-green" style="margin-right:8px;"></i> Прикрепить
				</a>
			</td>
		</tr>
	</thead>
	<tbody>
		{foreach $customer_document_file as $cdf}
		<tr>
			<td>
				<a name="open_customer_document_file" customer_document_file_id="{$cdf.id}">{call name=mime_type_icon mime_type=$cdf.mime_type}
				{if $cdf.name != ''}{$cdf.name|escape}{else}{$cdf.filename}{/if}</a>{if $cdf.comment != ''}<span><i class="comment">{$cdf.comment|escape|nl2br}</i></span>{/if}
			</td>
			<td style="width:30px">
				<a name="download_customer_document_file" customer_document_file_id="{$cdf.id}"><i class="fa fa-download"></i></a>
			</td>
			<td style="width:30px">
				<a name="edit_customer_document_file" customer_document_file_id="{$cdf.id}"><i class="fa fa-pencil"></i></a>
			</td>
			<td style="width:30px">
				<a name="del_customer_document_file" customer_document_file_id="{$cdf.id}" confirm="Вы действительно хотите удалить данный файл ?"><i class="fa fa-remove"style="color:red"></i></a>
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
