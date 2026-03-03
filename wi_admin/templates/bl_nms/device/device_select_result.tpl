{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$device_select.limit_rows
	limit_offset=$device_select.limit_offset
	rows_count=$total.count

	assign=page_numbers
}

{$column= $admin_settings.device_select.column}

{function name=column_header}
	{if $column[$column_var]}
		<td>
			<a column="{$column_var}">{if $device_select.sort == $column_var}<i class="fa fa-sort-{($device_select.sort_desc)?'asc':'desc'}"></i>{else}<i class="fa fa-sort"></i>{/if}{$column_name}
			</a>
		</td>
	{/if}
{/function}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Выбранное оборудование
</div>


<table class="table table-bordered table-striped table-sortable table-hover table-device" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		{call name=column_header column_name='ID' 						column_var='device.id'}
		{call name=column_header column_name='Название'					column_var='device.name'}
		{call name=column_header column_name='IP-адрес'		 			column_var='device.ip'}
		{call name=column_header column_name='Адрес установки' 			column_var='device.address.name'}
		{call name=column_header column_name='Модель оборудования'		column_var='device.sys_descr'}
		{call name=column_header column_name='Серийный номер' 			column_var='device.serial_number'}
		{call name=column_header column_name='Комментарий' 				column_var='device.comment'}
		{call name=column_header column_name='Схема сети' 				column_var='device.map.name'}
		{call name=column_header column_name='Статус'					column_var='device.state'}
	</tr>
	</thead>
{foreach $device as $d}
	<tr>	
		{if $column['device.id']}
			<td class="td-link" width="80px" ><a device_id="{$d.id}">{$d.id}</a></td>
		{/if}

		{if $column['device.name']}
			<td style="width: 300px">{$d.name}</td>
		{/if}

		{if $column['device.ip']}
			<td style="width: 150px">
				{if $d.ip == '0.0.0.0'}{else}{$d.ip}{/if}
			</td>
		{/if}


		{if $column['device.address.name']}
			<td style="width: 500px">{$d.address.name}</td>
		{/if}

		{if $column['device.sys_descr']}
			<td style="width: 500px">
		
				{assign var="br" value=$d.sys_descr|strpos:"\n"}
				{if $br}
					{$d.sys_descr|substr:0:$br|escape}
					<span class="object-info-min">
						...
					</span>
					<span class="object-info-more">
						ещё
					</span>
					<span class="object-info-extra">
						{$d.sys_descr|substr:($br)|escape|nl2br}
					</span>
					<span class="object-info-less">
						свернуть
					</span>
				{else}
					{$d.sys_descr}
				{/if}											
		
			</td>
		{/if}

		{if $column['device.serial_number']}
			<td><nobr>{$d.serial_number|escape}</nobr></td>
		{/if}

		{if $column['device.comment']}
			<td>{$d.comment|escape}</td>
		{/if}

		{if $column['device.map.name']}
			<td>{$d.map.name|escape}</td>
		{/if}

		{if $column['device.state']}
			<td>
				<nobr><i class="fa fa-circle fa-device-state" state="{$d.state}"></i>{$sensor_state[$d.state]}</nobr>
			</td>
		{/if}

	</tr>
{/foreach}
</table>

<div class="row">
	<div class="col-sm-3">
		<label class="control-label" style="margin-top:20px;">Выбрано оборудования: <b>{$total.count}</b></label>
	</div>
	<div class="col-sm-9">
		{if $page_numbers.pages_count > 1}
		{if $page_numbers.first_page > 1}{$begin_offset= 2}{else}{$begin_offset= 0}{/if}
		{if $page_numbers.last_page < $page_numbers.pages_count}{$end_offset= 2}{else}{$end_offset= 0}{/if}
	
		<nav class="pull-right" style="margin-left: 60px;" name="pagination">
			<ul class="pagination pagination-sm">
				<li {if $page_numbers.prev_page}page="{$page_numbers.prev_page}"{else}class="disabled"{/if}>
					<a><span aria-hidden="true">Предыдущая</span></a>
				</li>

				{if $begin_offset}
					<li page="1"><a>1</a></li>
					<li class="disabled"><a><b>&hellip;</b></a></li>
				{/if}

				{for $i=($page_numbers.first_page+$begin_offset) to ($page_numbers.last_page-$end_offset)}
					<li {if $i == $page_numbers.active_page}class="active"{else}page="{$i}"{/if}><a>{$i}</a></li>
				{/for}

				{if $end_offset}
					<li class="disabled"><a><b>&hellip;</b></a></li>
					<li page="{$page_numbers.pages_count}"><a>{$page_numbers.pages_count}</a></li>
				{/if}
				
				<li {if $page_numbers.next_page}page="{$page_numbers.next_page}"{else}class="disabled"{/if}>
					<a><span aria-hidden="true">Следующая</span></a>
				</li>
			</ul>
		</nav>
		{/if}
		<div class="pull-right limit_rows">
			<div class="form-group" style="padding: 20px 0;">
				<div class="input-group col-xs-12">
					<span class="input-group-addon" style="background-color: transparent; border: none;">
						<label class="control-label" style="margin-top:2px;" >Записей на странице</label>
					</span>
					<select
						name="device_select[limit_rows]" class="form-control">
						{foreach array(10,20,100,200,500) as $i}
							<option value="{$i}"{if $device_select.limit_rows == $i}selected{/if}>{if $i}{$i}{else}все записи{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>

