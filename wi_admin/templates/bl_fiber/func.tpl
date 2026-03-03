{function mime_type_icon}
	{if $mime_type|strstr:'image'}<i class="fa fa-picture-o" style="margin-right: 8px;"></i>
	{else if $mime_type|strstr:'document' || $mime_type|strstr:'text'}<i class="fa fa-file-text-o" style="margin-right: 8px;"></i>
	{else if $mime_type|strstr:'compressed'}<i class="fa fa-file-archive-o" style="margin-right: 8px;"></i>
	{else}<i class="fa fa-file-o" style="margin-right: 8px;"></i>
	{/if}
{/function}