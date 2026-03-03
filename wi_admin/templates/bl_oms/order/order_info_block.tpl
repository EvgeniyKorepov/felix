<table class="table table-bordered">
	<thead>
	<tr><td colspan="2">Общая информация<a name="edit_order" class="pull-right"><i class="fa fa-pencil-square-o"></i></a></td></tr>
	</thead>
	<tbody name="order_info_block">
		<tr>
			<td width="30%">Статус</td><td name="order_status">
				<i class="fa fa-circle order-status-{$order.order_status_id}"></i>{$order.order_status.name}
			</td>
		</tr>
		<tr>
			<td>Тип заявки</td>
			<td>
				{$order.order_type.name}{if $order.order_type.comment}<i class="comment">{$order.order_type.comment}</i>{/if}
			</td>
		</tr>
		<tr>
			<td>Постановщик</td>
			<td>{if !empty($order.admin.name)}{$order.admin.name}{else}{$order.admin.login}{/if}
				<span class="pull-right">Дата создания: {$order.date_add|date_format:$i18n.date_format.date} <sup>{$order.date_add|date_format:$i18n.date_format.time}</sup></span>
			</td>
		</tr>
		{if $order.worker_id}
		<tr>
			<td>Ответственный</td>
			<td>{$order.worker.name}{if $order.worker.comment}<i class="comment">{$order.worker.comment}</i>{/if}</td>
		</tr>
		{/if}
		<tr>
			<td>Адрес выполнения работ</td>
			<td>
				{if $order.building.connected != ''}
				<i class="fa fa-circle building-connected-{$order.building.connected}"></i>
				{/if}
				{$order.address.name}
				{if $order.address.comment}
				<div name="address_info" style="background-color: #feffea;border: 1px dashed #f5cd7a;padding: 20px;margin-top:10px">
					<i class="fa fa-info-circle" style="color: #2996ff;margin-right: 8px;"></i>
					<span name="text">{$order.address.comment|escape|nl2br}</span>
				</div>
				{/if}
				
			</td>
		</tr>
		<tr>
			<td>Контактное лицо</td>
			<td>
				{$order.contact.name}
				{if $module['bl_billing']}
					{if $order.customer_id}
					<a name="open_customer" class="pull-right" customer_id="{$order.customer_id}">
						<i class="fa fa-address-card-o" style="margin-right:8px;"></i>Карточка абонента
					</a>
					{else}
						{if $admin_session.admin_priv['BL_OMS.ORDER.NEW_CUSTOMER']}
						<a name="add_customer" class="pull-right" confirm="Вы действительно хотите создать нового абонента по данным текущей заявки ?">
							<i class="fa fa-plus fa-green" style="margin-right:8px;"></i> Добавить абонента
						</a>
						{/if}
					{/if}
				{/if}
</td>
		</tr>
		{foreach $order.contact.number as $n}
		<tr>
			<td>{$order_contact_type[$n.order_contact_type].name}</td>
			<td>
				{$n.num} <i class="comment">{$n.comment}</i>
			</td>
		</tr>
		{/foreach}
	</tbody>
</table>

{if $order.descr != ''}
<table class="table table-bordered">
	<thead>
	<tr><td>Дополнительная информация<!--a name="edit_order_descr" class="pull-right"><i class="fa fa-pencil-square-o"></i></a--></td></tr>
	</thead>
	<tbody name="component_descr_table">
		<tr>
			<td>{$order.descr|escape|nl2br}</td>
		</tr>
	</tbody>
</table>
{/if}
