{if $connection}
<table class="table table-frame">
	<thead>
	<tr>
		<td>Адрес подключения</td><td>Тип адреса</td><td>Тип подключения</td><td>Оборудование</td><td>Статус</td><td></td>
	</tr>
	</thead>
	{foreach $connection as $c}
	<tr>
		<td>{$c.address.name}{*if $c.address.comment} <i class="comment">{$c.address.comment}</i>{/if*}</td>
		<td>{$address_type[$c.address.address_type].name}</td>
		<td>{$connection_type[$c.connection_type].name}</td>
		<td>{$c.params}</td>
		<td>
			<i class="fa fa-circle connection-status-{$c.connection_status}"></i>{$connection_status[$c.connection_status]}
		</td>
		<td><a name="edit_connection" connection_id="{$c.id}" class="pull-right"><i class="fa fa-pencil-square-o"></i></a></td>
	</tr>
	{/foreach}
</table>
{/if}
