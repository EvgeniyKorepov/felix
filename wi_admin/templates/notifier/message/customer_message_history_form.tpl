{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$limit_rows
	limit_offset=$limit_offset
	rows_count=$message_total.count

	assign=page_numbers
}

{$column= $admin_settings_message_table.column}

{capture "customer_message_history_" assign=customer_message_history_}
	<div class="row">
		<div class="col-sm-12">
			
			<table class="table table-frame table-hover table-bordered">
				<thead>
					<tr>
						{if $column['message.id']}<td style="width:80px">ID</td>{/if}
						{if $column['message.date_add']}<td>Дата создания</td>{/if}
						{if $column['message.date_send']}<td>Дата отправки</td>{/if}
						{if $column['message.date_del']}<td>Дата удаления</td>{/if}
						{if $column['message.delivery']}<td>Тип доставки</td>{/if}
						{if $column['message.gateway']}<td>Шлюз</td>{/if}
						{if $column['message.num']}<td>Номер</td>{/if}
						{if $column['message.message_type']}<td>Тип уведомления</td>{/if}
						{if $column['message.message']}<td style="width: 390px">Текст уведомления</td>{/if}
						{if $column['message.initiator']}<td>Инициатор</td>{/if}
						{if $column['message.send_status']}<td>Статус</td>{/if}
					</tr>
				</thead>
				<tbody>
				{foreach $message as $m}
				<tr>	
					{if $column['message.id']}
						<td>{$m.id}</td>
					{/if}


					{if $column['message.date_add']}
						<td >
							{$m.date_add|date_format:$i18n.date_format.date} <sup>{$m.date_add|date_format:$i18n.date_format.time}</sup>	
						</td>
					{/if}

					{if $column['message.date_send']}
						<td >
							{$m.date_send|date_format:$i18n.date_format.date} <sup>{$m.date_send|date_format:$i18n.date_format.time}</sup>	
						</td>
					{/if}

					{if $column['message.date_del']}
						<td >
							{$m.date_del|date_format:$i18n.date_format.date} <sup>{$m.date_del|date_format:$i18n.date_format.time}</sup>	
						</td>
					{/if}

					{if $column['message.delivery']}
						<td>{$notify_delivery[$m.delivery].name}</td>
					{/if}

					{if $column['message.gateway']}
						<td>
							{if $gateway && $gateway[$m.delivery] && $m.gateway != ''}
							{$gateway[$m.delivery][$m.gateway]}
							{/if}
						</td>
					{/if}

					{if $column['message.num']}
						<td>{$m.num}</td>
					{/if}

					{if $column['message.message_type']}
						<td><a class="message-info-link" message_id="{$m.id}"><i class="fa fa-info-circle" style="margin-right:8px"></i>{if $m.message_type != ''}{$message_type[$m.message_type].name}{else}-{/if}</a></td>
					{/if}

					{if $column['message.message']}
						<td>		

							{if $m.message|escape|mb_strlen > 40}
								{$m.message|mb_substr:0:40|escape}<span class="object-info-min">
								...
								</span><span class="object-info-more">
									ещё
								</span><span class="object-info-extra">{$m.message|mb_substr:40|escape}</span>
								<span class="object-info-less">
									свернуть
								</span>
							{else}
								{$m.message|escape}
							{/if}
						</td>		
					{/if}

					{if $column['message.initiator']}
					<td>
						{$initiator_type[$m.initiator_type]}
						{if $m.initiator_type == 1}
							(&nbsp;{if $m.admin.name}{$m.admin.name}{else}{$m.admin.login}{/if}&nbsp;)
						{/if}
					</td>
					{/if}

					{if $column['message.send_status']}
						<td class="message-info-link" message_id="{$m.id}"><nobr><i class="fa fa-circle message-status" status="{$m.send_status}"></i>{$send_status[$m.send_status]}</nobr></td>
					{/if}



				</tr>
				{/foreach}
				</tbody>
			</table>
			
			
		</div>
	</div>



	<div class="row">
		<div class="col-sm-3" style="margin-top:20px;">
			<label class="control-label" style="margin-right:20px;">
				Всего уведомлений: <b>{$total.count-0}</b>
			</label>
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
							name="limit_rows" class="form-control">
							{foreach array(10,20,100,200,500) as $i}
								<option value="{$i}"{if $limit_rows == $i}selected{/if}>{if $i}{$i}{else}все записи{/if}</option>
							{/foreach}
						</select>
					</div>
				</div>
			</div>
		</div>

	</div>
{/capture}

{if !$page}
<div id="{$win_id}" class="window" ctl="customer_message_history_form">
	<div class="modal-dialog modal-lg" style="width:95vw">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
                История уведомлений
				</h4>
					<a name="message_table_refresh" class="btn btn-link pull-right" 
						style="margin-right: 70px;margin-top:-28px"><i class="fa fa-refresh fa-green"></i>Обновить</a>
					<a name="message_table_settings" class="btn btn-link pull-right" 
						style="margin-right: 8px;margin-top:-28px">
						<i class="fa fa-gear" style="margin-right: 6px;color: #ccc;"></i>Настройки
					</a>

			</div>

			<div class="modal-body form-inner-lrt">
				<form name="fm_customer_message_history">
					
					<input name="customer_id" type="hidden" value="{$customer_id}">
					<input name="get_total" type="hidden" value="1">
					<input name="limit_offset" type="hidden" value="0">
					<input name="limit_rows" type="hidden" value="10">
					<input name="page" type="hidden" value="1">
				
					<div name="customer_message_history">{$customer_message_history_}</div>
				
				</form>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>

		</div>
	</div>
</div>
{else}{$customer_message_history_}{/if}
