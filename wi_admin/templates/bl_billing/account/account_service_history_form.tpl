{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$history.limit_rows
	limit_offset=$history.limit_offset
	rows_count=$total.count

	assign=page_numbers
}

{capture "account_service_history_" assign=account_service_history_}
	<div class="row">
		<div class="col-sm-12">
			<table class="table table-frame table-bordered table-hover">
				<thead>
					<tr>
						<td>Дата/Время</td><td>Операция</td><td>Услуга</td><td>Тарифный план</td><td>Инициатор</td>
					</tr>
				</thead>
				<tbody>
					{foreach $account_service_history as $h}
					<tr>
						<td>
							{$h.operation_date|date_format:$i18n.date_format.date}&nbsp;<sup>{$h.operation_date|date_format:$i18n.date_format.time}</sup>
						</td>
						<td class="account-service-operation-{$h.operation_id}"
						>{$account_service_operation[$h.operation_id]}</td>
						<td>{$h.service.name}<i class="comment">{$h.service.comment}</i></td>
						<td>{$h.tariff.name}<i class="comment">{$h.tariff.comment}</i></td>
						<td>
							{$initiator_type[$h.initiator_type]}
							{if $h.initiator_type == 1}
								(&nbsp;{if $h.admin.name}{$h.admin.name}{else}{$h.admin.login}{/if}&nbsp;)
							{/if}
						</td>
					</tr>
					{/foreach}
				</tbody>
			</table>
		</div>
	</div>
	<div class="row">
		<div class="col-sm-3" style="margin-top:20px;">
			<label class="control-label" style="margin-right:20px;">
				Найдено операций: <b>{$total.count-0}</b>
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
							name="history[limit_rows]" class="form-control">
							{foreach array(10,20,100,200,500) as $i}
								<option value="{$i}"{if $history.limit_rows == $i}selected{/if}>{if $i}{$i}{else}все записи{/if}</option>
							{/foreach}
						</select>
					</div>
				</div>
			</div>
		</div>

	</div>
{/capture}

{if !$history.page}
<div id={$win_id} class="window" ctl="account_service_history_form">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
                История подключений/отключений услуг
				</h4>
			</div>

			<div class="modal-body form-inner-lrt">
				<form name="fm_account_service_history">
					<input name="history[account_id]" type="hidden" value="{$history.account_id}">
					<input name="history[get_total]" type="hidden" value="1">
					<input name="history[limit_offset]" type="hidden" value="0">
					<input name="history[limit_rows]" type="hidden" value="10">
					<input name="history[page]" type="hidden" value="1">
				
					<div name="account_service_history">{$account_service_history_}</div>
				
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
{else}{$account_service_history_}{/if}
