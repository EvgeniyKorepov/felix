{include file="common/i18n/i18n.tpl"}
{function name=date_wday2}{if $date}{$wday= $date|date_format:'%w'
	}{/if}{if $wday == 0}{$wd_name= 'каждое воскресенье'
	}{else if $wday == 1}{$wd_name= 'каждый понедельник'
	}{else if $wday == 2}{$wd_name= 'каждый вторник'
	}{else if $wday == 3}{$wd_name= 'каждую среду'
	}{else if $wday == 4}{$wd_name= 'каждый четверг'
	}{else if $wday == 5}{$wd_name= 'каждую пятницу'
	}{else if $wday == 6}{$wd_name= 'каждую субботу'
	}{/if}{$wd_name}{/function}

{get_page_numbers
	limit_rows=$history.limit_rows
	limit_offset=$history.limit_offset
	rows_count=$total.count

	assign=page_numbers
}




{capture "autopay_history_" assign=autopay_history_}

	<div class="row">
		<table class="table table-frame table-bordered table-hover">
			<thead>
				<tr>
					<td>ID</td><td>Дата платежа</td><td>Лицевой счет</td><td>Карта</td><td>Сумма</td><td>Статус</td><td>Доп. информация</td>
				</tr>
			</thead>
			<tbody>
				{foreach $autopay_history as $h}
				{if $h.status < 0}{$h.status=-1}{/if}
				<tr>
					<td style="width:50px">{$h.id}</td>
					<td>
						{$h.date_add|date_format:$i18n.date_format.date}&nbsp;<sup>{$h.date_add|date_format:$i18n.date_format.time}</sup>
					</td>
					<td>{$h.personal_account.num}</td>
					<td>{$h.bankcard}</td>
					<td>{$h.sum} {$currency[$h.personal_account.currency].sign}</td>
					<td class="autopay-status" status="{$h.status}">{if $h.status < 0}<i class="fa fa-warning" ></i>{/if}{$status[$h.status].name}</td>
					<td>{$h.descr|escape}</td>
				</tr>
				{/foreach}
			</tbody>
		</table>
	</div>

	<div class="row">
		<div class="col-sm-3" style="padding-left: 0;">
			<label class="control-label" style="margin-right:20px;">
				Найдено платежей: <b>{$total.count-0}</b>
			</label>
		</div>
		<div class="col-sm-9">
			{if $page_numbers.pages_count > 1}
			{if $page_numbers.first_page > 1}{$begin_offset= 2}{else}{$begin_offset= 0}{/if}
			{if $page_numbers.last_page < $page_numbers.pages_count}{$end_offset= 2}{else}{$end_offset= 0}{/if}

			<nav class="pull-right" style="margin-left: 60px;" name="pagination">
				<ul class="pagination pagination-sm" style="margin: 0 -15px 0 0;">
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
				<div class="form-group" >
					<div class="input-group col-xs-12">
						<span class="input-group-addon" style="background-color: transparent; border: none;">
							<label class="control-label" style="margin-top:-6px;" >Записей на странице</label>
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
<div class="window" id="{$win_id}" ctl="autopay_info_form">

	<div class="modal-dialog modal-md3">
		<div class="modal-content">
		<form name="fm_autopay_info" >
			<input name="__trim_input" type="hidden" value="1" />
			<input name="personal_account_id" type="hidden" value="{$personal_account_id}" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Информация об автоплатежах
				</h4>
			</div>

			<div class="modal-body form-horizontal">

				<ul name="autopay_info_tablist" class="nav nav-tabs">
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_active]">Подключенные автоплатежи</a></li>
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_history]">История автоплатежей</a></li>
					<li name="refresh_autopay_info" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
				</ul>

				<div class="tab-content">

					<div class="tab-pane form-inner-lrt" name="tab_active">		
						<div class="row">
							
							<table class="table table-frame table-bordered table-hover">
								<thead>
									<tr>
										<td style="width:50px">ID</td>
										<td>Дата создания</td>
										<td>Название</td>
										<td>Лицевой счет</td>
										<td>Периодичность</td>
										<td>Пополнить с карточки</td>
										<td>На сумму</td>
										<td>Следующий&nbsp;платеж</td>
									</tr>
								</thead>
								<tbody>
									{foreach $autopay as $a}
									<tr>
										<td>{$a.id}</td>
										<td>{if $a.date_add}{$a.date_add|date_format:$i18n.date_format.date}&nbsp;<sup>{$a.date_add|date_format:$i18n.date_format.time}</sup>{/if}</td>
										<td>{if $a.name == ''}Автоплатеж{else}{$a.name|escape}{/if}</td>
										<td>{$a.personal_account.num}</td>
										<td>{$period[$a.period].name}, 
											{if $a.period == 4}
											{else if $a.period == 5}{call name=date_wday2 date=$a.date_start} 
											{else if $a.period == 6}{$a.date_start|date_format:'%e'}-го числа {/if}
											в {$a.date_start|date_format:'%H:%M'}
										</td>
										<td>{$a.bankcard}</td>
										<td>{$a.sum} {$currency[$a.personal_account.currency].sign}</td>
										<td>{call name=date_literal date=$a.date_next assign=date_next}
											{*обрезаем год, если совпадает с текущим*}
											{$date_next|replace:($smarty.now|date_format:'%Y'):''} в {$a.date_next|date_format:'%H:%M'}
										</td>
									</tr>
									{/foreach}
								</tbody>
							</table>

						</div>
					</div>
					<div class="tab-pane  form-inner-lrt" name="tab_history">		
						<input name="history[account_id]" type="hidden" value="{$history.account_id}">
						<input name="history[get_total]" type="hidden" value="1">
						<input name="history[limit_offset]" type="hidden" value="0">
						<input name="history[limit_rows]" type="hidden" value="10">
						<input name="history[page]" type="hidden" value="1">
		
						<div name="autopay_history_frame">
						{$autopay_history_}
						</div>
						
					</div>

				</div>
				
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">

						<div class="pull-right">
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
{else}{$autopay_history_}{/if}

