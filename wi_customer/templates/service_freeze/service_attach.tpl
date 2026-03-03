{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb(NULL, {$service.name}, 2, true)}
{/block}



{block name=page}
{include file='bl_customer_portal/i18n.tpl'}
{include file="common/i18n/i18n.tpl"}

{assign var=service_menu value=$session->get_menu()}


<form name="fm_service_attach" action="" method="post">
	<input type="hidden" name="action_id" value="{$service_menu.id}" >
	<input type="hidden" name="service_id" value="{$service.id}" >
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

					<input name="max_duration" type="hidden" value="{$service_params.max_duration}">
					<input name="min_interval" type="hidden" value="{$service_params.min_interval}">
					<input name="max_offset" type="hidden" value="{$service_params.max_offset}">

					{if $service_params.max_offset}
					<div class="form-group row">
						<input name="freeze_date_start" type="hidden"
						value="{if $service_params.max_offset >= 86400}{$smarty.now+86400}{else}{$smarty.now + $service_params.max_offset}{/if}">
						<label class="col-lg-3 col-md-4 col-sm-12 col-xs-12 form-control-label-lg">Начало периода блокировки</label>
						<div class="col-md-2 col-sm-3 col-xs-3" style="padding-right:0;">
							<select class="form-control select-lined" name="d_start">
								{for $i=1 to 31}
								<option value="{$i}">{$i}</option>
								{/for}
							</select>
						</div>
						<div class="col-md-3 col-sm-6 col-xs-5" style="padding-right:0;">
							<select class="form-control select-lined" name="my_start">
								{$year= 'Y'|date}
								{for $i= $year to $year+1}
									{for $j=1 to 12}
									{call name=date_month assign=name month=$j}
									<option value="{$i}.{$j}">{$name|capitalize|truncate:3:''} {$i}</option>
									{/for}
								{/for}
							</select>
						</div>
						<div class="col-md-2 col-sm-3 col-xs-4" style="padding-right:0;">
							<select class="form-control select-lined" name="t_start">
								{for $i=0 to 23}
									{for $j=0 to 45 step 15}
								<option value="{$i}.{$j}">{if $i<10}0{/if}{$i}:{if $j<10}0{/if}{$j}</option>
									{/for}
								{/for}
							</select>
						</div>
					</div>
					{/if}

					<div class="form-group row">
						<input name="freeze_date_finish" type="hidden"
						value="{if $service_params.max_offset >= 86400}{$smarty.now+86400+$service_params.max_duration}{else}{$smarty.now + $service_params.max_offset+$service_params.max_duration}{/if}">
						<label class="col-lg-3 col-md-4 col-sm-12 col-xs-12 form-control-label-lg">Конец периода блокировки</label>
						<div class="col-md-2 col-sm-3 col-xs-3" style="padding-right:0;">
							<select class="form-control select-lined" name="d_finish">
								{for $i=1 to 31}
								<option value="{$i}">{$i}</option>
								{/for}
							</select>
						</div>
						<div class="col-md-3 col-sm-6 col-xs-5" style="padding-right:0;">
							<select class="form-control select-lined" name="my_finish">
								{$year= 'Y'|date}
								{for $i= $year to $year+1}
									{for $j=1 to 12}
									{call name=date_month assign=name month=$j}
									<option value="{$i}.{$j}">{$name|capitalize|truncate:3:''} {$i}</option>
									{/for}
								{/for}
							</select>
						</div>
						<div class="col-md-2 col-sm-3 col-xs-4" style="padding-right:0;">
							<select class="form-control select-lined" name="t_finish">
								{for $i=0 to 23}
									{for $j=0 to 45 step 15}
								<option value="{$i}.{$j}">{if $i<10}0{/if}{$i}:{if $j<10}0{/if}{$j}</option>
									{/for}
								{/for}
							</select>
						</div>
					</div>
					<div class="row">
						<div class="col-sm-12">
						<br><br><br>
{if $freeze && $smarty.now < ($freeze.date_finish + $service_params.min_interval)}
<p>
Период последней блокировки: {call name=date_literal date=$freeze.date_start} 
<sup>{$freeze.date_start|date_format:$i18n.date_format.time}</sup> - {call name=date_literal date=$freeze.date_finish} 
<sup>{$freeze.date_finish|date_format:$i18n.date_format.time}</sup>
<br>
Между двумя блокировками должно быть <b>не меннее чем {$service_params.min_interval/86400} {$tools->get_number_ending({$service_params.min_interval/86400},array('день','дня','дней'))}</b>
<br><br><br></p>
{/if}
						</div>
					</div>
					<div class="row">
						<div class="cell col-lg-12">
							<button name="btn_do_service_attach" type="button" class="btn btn-wide btn-primary" >Подключить</button>
							<button name="btn_cancel" type="button" class="btn btn-secondary btn-wide" >Отмена</button>
						</div>
					</div>
			</div>
		</div>
	</div>



</form>

{/block}



{block name=script}
		<script src="/templates/bl_customer_portal/service_attach.js"></script>
		<script src="/templates/service_freeze/service_attach.js"></script>
{/block}

