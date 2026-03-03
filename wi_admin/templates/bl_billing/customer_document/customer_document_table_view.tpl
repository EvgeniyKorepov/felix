{function mime_type_icon}
	{if $mime_type|strstr:'image'}<i class="fa fa-picture-o" style="margin-right: 8px;"></i>
	{else if $mime_type|strstr:'document' || $mime_type|strstr:'text'}<i class="fa fa-file-text-o" style="margin-right: 8px;"></i>
	{else if $mime_type|strstr:'compressed'}<i class="fa fa-file-archive-o" style="margin-right: 8px;"></i>
	{else}<i class="fa fa-file-o" style="margin-right: 8px;"></i>
	{/if}
{/function}

<table class="table table-frame" style="margin-bottom:0">
	<thead>
	<tr>
		{if $customer_document_file}
		<td colspan="2">Документ</td>
		<td>Файлы</td>
		<td>Статус</td>
		<td style="width:1px"></td>
		{else}
		<td colspan="2">Документ</td>
		<td>Статус</td>
		<td style="width:1px"></td>
		{/if}
	</tr>
	</thead>
	<tbody name="component_customer_document_table">
		{foreach $customer_document as $c}
		<tr>
			<td width="30%">{$customer_document_type[$c.customer_document_type].name}</td>
			<td {if $customer_document_file}width="20%"{else}width="45%"{/if}>{$c.num}{if $c.comment}<i class="comment">{$c.comment}</i>{/if}			
			</td>
			{if $customer_document_file}
				<td width="25%">
					{foreach $customer_document_file as $cdf}
					{if $cdf.customer_document_id == $c.id}
						<a name="open_customer_document_file" customer_document_file_id="{$cdf.id}">{call name=mime_type_icon mime_type=$cdf.mime_type}
						{if $cdf.name != ''}{$cdf.name|escape}{else}{$cdf.filename}{/if}</a>{if $cdf.comment != ''}<span><i class="comment">{$cdf.comment|escape|nl2br}</i></span>{/if}<br>
					{/if}
					{/foreach}
				</td>
			{/if}			
			<td width="25%"><i class="fa fa-circle customer_document-status-{$c.customer_document_status}"></i>{$customer_document_status[$c.customer_document_status]}</td>
			<td><a name="edit_customer_document" customer_document_id="{$c.id}" class="pull-right"><i class="fa fa-pencil-square-o"></i></a></td>
		</tr>
		{/foreach}
	</tbody>
</table>



