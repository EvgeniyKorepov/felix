{foreach $service as $s}
<tr>
	<td>{$s.name} <span class="comment">{$s.comment}</span></td>
	<td>{$s.price_periodic} {$currency[$s.currency].short_name}</td>
	<td>{if $s.auto_attach}Подключена{else}Не подключена{/if}</td>
	<td>
		{if $s.permissions & 1}Подкл.{/if}
		{if $s.permissions & 2}Откл.{/if}
	</td>
	<td>{$service_visibility[$s.visibility]}</td>
	<td>{if $s.service_group_id == -1}<a name="edit_service" service_id="{$s.id}" class="pull-right"><i class="fa fa-pencil-square-o"></i></a>{/if}</td>
</tr>
{/foreach}
