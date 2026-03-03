{if $connection}
<div class="row">
	<div class="col-sm-12">
		<table class="table table-bordered table-shadow" style="margin-top:30px;">
	
			<thead>
				<tr>
					<td colspan="2">Параметры подключения абонента
						<a name="bind_customer_connection" connection_id="{$connection.id}" style="" class="pull-right">
							<i class="fa fa-pencil-square-o" style="margin-right:8px;"></i>
						</a>
					</td>
				</tr>
			</thead>
				{if $customer}
				<tr>
					<td width="300px">Абонент</td>
					<td>{$customer.name} <a customer_id="{$customer.id}" style="margin-left:20px;"><i class="fa fa-address-card-o" style="margin-right:8px;"></i>Карточка абонента</a></td>
				</tr>
				{/if}
				{if $connection.address.id}
				<tr>
					<td width="300px">Адрес подключения</td>
					<td>{$connection.address.name}{if $connection.address.comment} <i class="comment">{$connection.address.comment}</i>{/if}</td>
				</tr>
				{/if}
				{if $connection.connection_type}
				<tr>
					<td>Тип подключения</td>
					<td>{$connection_type[$connection.connection_type].name}</td>
				</tr>
				{/if}
				{if $connection.connection_status != -1}
				<tr>
					<td>Статус</td>
					<td><i class="fa fa-circle connection-status-{$connection.connection_status}"></i>{$connection_status[$connection.connection_status]}</td>
				</tr>
				{/if}
				{if $connection.params}
				<tr>
					<td>Параметры подключения к оборудованию</td>
					<td>
						{$connection.params}
						<nobr>
						<a name="check_connection" connection_id="{$connection.id}" style="margin-left:20px;">
							<i class="fa fa-server" style="margin-right:8px;"></i>Проверить подключение
						</a>
						</nobr>
					</td>
				</tr>
				{/if}
								
		</table>

	</div>
</div>				
{else}
	<div class="row">
		<div class="col-sm-12">
			<div node_type_id="401" class="pull-right" style="padding-top: 5px;{if $node.node_type_id != 401}display:none;{/if}"><a name="bind_customer_connection"><p class="fa fa-plus fa-green"></p>Связать с абонентом</a></div>
			<div node_type_id="402" class="pull-right" style="padding-top: 5px;{if $node.node_type_id != 402}display:none;{/if}"><a name="add_connection"><p class="fa fa-plus fa-green"></p>Добавить параметры подключения</a></div>
		</div>
	</div>				
{/if}
