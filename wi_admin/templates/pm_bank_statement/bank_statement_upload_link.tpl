{$format_count=$format|@count}
{if $format_count == 0 || $format_count == 1}
	{foreach $format as $id => $v}
		{$format_id=$id}
		{$file_type=$v.file_type}
	{/foreach}

	<a name="bank_statement" class="btn btn-link pull-right" style="margin-top: -6px; padding: 0; margin-right: 36px;" {if $format_count == 0}disabled{/if}{if $format_count == 1}format_id="{$format_id}" file_type="{$file_type}"{/if}>
		<i class="fa fa-plus fa-green" style="margin-right:8px;"></i>Добавить платежи из банковской выписки
	</a>

{else}

	<span class="dropdown pull-right" style="margin-right: 36px;margin-top: -6px;padding: 0;">
		<a class="btn btn-link dropdown-toggle" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" style="padding: 0;">
		<i class="fa fa-plus fa-green" style="margin-right:8px;"></i>Добавить платежи из банковской выписки<span class="caret" style="margin-left: 8px;"></span>
		</a>
		<ul class="dropdown-menu" >
			{foreach $format as $id => $v}
			<li><a class="dropdown-item" name="bank_statement" format_id="{$id}" file_type="{$v.file_type}">{$v.name}</a></li>
			{/foreach}
		</ul>
	</span>


{/if}