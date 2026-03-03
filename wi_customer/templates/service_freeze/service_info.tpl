{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{if $account_service}
		{$service= $account_service.service}
	{/if}

	{$breadcrumb= $session->get_breadcrumb(NULL, {$service.name}, 2)}
{/block}



{block name=page}
{include file="common/i18n/i18n.tpl"}
{include file='bl_customer_portal/i18n.tpl'}

{assign var=service_menu value=$session->get_menu()}


<form name="fm_service_info" action="" method="post">
	<input type="hidden" name="action_id" value="{$service_menu.id}" >
	<input type="hidden" name="method" value="" >

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>Услуга</h1>
			</div>
			<div class="form">
					<div class="form-group form-group-lg row">
						<div class="col-sm-12">
							<h1>{$service.name}</h1>
							<br>
							<p>
С услугой &laquo;{$service.name}&raquo; вы можете заблокировать вашу учетную запись на срок <b>до {$service_params.max_duration/86400} {$tools->get_number_ending({$service_params.max_duration/86400},array('дня','дней','дней'))}</b> – абонентская плата не будет списываться с лицевого счета на протяжении всего периода блокировки.<br>
{if $service_params.max_offset}
Можно заранее запланировать блокировку, но не ранее чем <b>за {$service_params.max_offset/86400} {$tools->get_number_ending({$service_params.max_offset/86400},array('день','дня','дней'))}</b>.<br>
{/if}
<br></p>
						</div>
					</div>

				{if $account_service}
					<div class="form-group form-group-lg row">
						<div class="col-sm-12">
							<h1>Информация по текущим и запланированным блокировкам</h1>
						</div>
					</div>
					<table class="table hidden-xs-down">
						<thead>
							<tr>
								<th style="width:30%;">Начало блокировки</th>
								<th style="width:30%;">Окончание блокировки</th>
								<th style="width:30%;">Статус блокировки</th>
							</tr>
						</thead>
						<tbody>
							<tr>
								<td><nobr>{call name=date_literal date=$freeze.date_start}<sup> {$freeze.date_start|date_format:"%H:%M"}</sup></nobr></td>
								<td><nobr>{call name=date_literal date=$freeze.date_finish}<sup> {$freeze.date_finish|date_format:"%H:%M"}</sup></nobr></td>
								<td>{if $freeze.status == 0}Запланирована{else $freeze.status == 1}Активна{/if}</td>
							</tr>
						</tbody>
					</table>

					<table class="table hidden-sm-up">
						<thead>
							<tr>
								<th style="width:50%;padding-left:0;padding-right:0;">Начало&nbsp;блокировки</th>
								<th style="width:50%;padding-left:0;padding-right:0;">Окончание&nbsp;блокировки</th>
							</tr>
						</thead>
						<tbody>
							<tr>
								<td><nobr>{call name=date_literal date=$freeze.date_start}<sup> {$freeze.date_start|date_format:"%H:%M"}</sup></nobr></td>
								<td><nobr>{call name=date_literal date=$freeze.date_finish}<sup> {$freeze.date_finish|date_format:"%H:%M"}</sup></nobr></td>
							</tr>
						</tbody>
					</table>
					<table class="table hidden-sm-up">
						<thead>
							<tr>
								<th style="padding-left:0;padding-right:0;">Статус&nbsp;блокировки</th>
							</tr>
						</thead>
						<tbody>
							<tr>
								<td>{if $freeze.status == 0}Запланирована{else $freeze.status == 1}Активна{/if}</td>
							</tr>
						</tbody>
					</table>

				{else}
				{/if}
				<div class="row">
					<br><br><br>
				</div>
				<div class="row">
					<div class="cell col-lg-12">
						<button name="btn_service_ctl" type="button" class="btn btn-secondary"
						action_id=".account.service"
						>Опции и услуги</button>
					</div>
				</div>

			</div>
		</div>
	</div>



</form>

{/block}



{block name=script}
		<script src="/templates/bl_customer_portal/service_info.js"></script>
{/block}

