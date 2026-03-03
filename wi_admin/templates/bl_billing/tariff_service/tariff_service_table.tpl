

{function name=service_table}
	<table class="table table-frame table-hover">
		<thead>
			<tr>
				<td width="400px">Название</td><td>Стоимость услуги</td><td>Статус</td><td>Доступные операции</td><td>Видимость</td><td></td>
			</tr>
		</thead>
		<tbody name="service_table_container">
			{foreach $service as $s}
			{if $service_group_id}
				{if $s.service_group_id != $service_group_id}{continue}{/if}
			{else}
				{if $s.service_group && $s.service_group.tariff_service_group}{continue}{/if}
			{/if}
			<tr>
				<td>{$s.name} <i class="comment">{$s.comment}</i></td>
				<td>
					{$s.price_periodic} {$currency[$s.currency].short_name}
					{if $s.price_attach}
						<br>подключение: {$s.price_attach} {$currency[$s.currency].short_name}
					{/if}
					{if $s.price_detach}
						<br>отключение: {$s.price_detach} {$currency[$s.currency].short_name}
					{/if}
				</td>
				<td>{if $s.auto_attach}Подключена{else}Не подключена{/if}</td>
				<td>{$service_permissions[$s.permissions]}</td>
				<td>{$service_visibility[$s.visibility]}</td>
				<td>
				{if $s.basic_service == 0}
				<a name="del_tariff_service" service_id="{$s.id}" class="pull-right"
				confirm="Вы действительно хотите удалить выбранную услугу из тарифного плана ?"
				><i class="fa fa-remove"></i></a>
				{else}
				<a name="edit_basic_service" service_id="{$s.id}" class="pull-right"
				><i class="fa fa-pencil"></i></a>
				{/if}
				</td>
			</tr>
			{/foreach}
		</tbody>
	</table>
{/function}

<div class="row">
	<div class="col-sm-12">
		<div class="catalog-section-header">Услуги</div>
	</div>
</div>

<div class="row">
	<div class="col-xs-12">
		{call name=service_table}
		{foreach $service_group	as $sg}
			{$in_group=0}
			{foreach $service as $s}
				{if $s.service_group_id == $sg.id}{$in_group= 1}{/if}
			{/foreach}
			{if $in_group}
			<div style="font-size: 16px;padding-bottom: 15px;margin-top: 30px;">{if $sg.tariff_service_name != ''}{$sg.tariff_service_name}{else}{$sg.name}{/if}<a name="del_tariff_service_group" service_group_id="{$sg.id}" style="font-size:14px;padding-left:15px"
				confirm="Вы действительно хотите удалить выбранную группу услуг из тарифного плана ?"
				><i class="fa fa-remove"></i></a></div>
			{call name=service_table service_group_id=$sg.id}
			{/if}
		{/foreach}
	
	</div>
</div>
