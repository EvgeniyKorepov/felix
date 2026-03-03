{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{$breadcrumb= $session->get_breadcrumb(NULL, "Добавление автоплатежа", 3)}
{/block}

{block name=css}
	<link rel="stylesheet" href="/templates/service_autopay/css/service_autopay.css">
	<link rel="stylesheet" href="/templates/common/lib/bootstrap-datetimepicker/bootstrap-datetimepicker.min.css">
{/block}


{block name=page}
{include file="common/i18n/i18n.tpl"}
{include file='bl_customer_portal/i18n.tpl'}

{assign var=service_menu value=$session->get_menu()}


<form name="fm_autopay_new" class="service_autopay" action="" method="post">
	<input type="hidden" name="action_id" value="{$service_menu.id}" >
	<input type="hidden" name="method" value="" >
	<input type="hidden" name="autopay[date_start]" value="" >

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>Добавление автоплатежа</h1>
			</div>
			<div class="form">
				<div class="form-group form-group-lg row">
					<div class="col-sm-12">
						
					</div>
				</div>

				<div class="form-group form-group-lg row">
					<label class="col-md-3 col-sm-4 form-control-label">Название платежа</label>
					<div class="col-md-5 col-sm-7">
						<input name="autopay[name]" placeholder="Автоплатёж" class="form-control">
					</div>
				</div>			
			
				<div class="form-group form-group-lg row">
					<label class="col-md-3 col-sm-4 form-control-label">Оплачивать</label>
					<div class="col-md-5 col-sm-7">
						<select name="autopay[period]" class="form-control">
							{foreach $period as $id => $p}
							{if $p.active}
							<option {if $p.default}selected{/if} value="{$id}">{$p.name}</option>
							{/if}
							{/foreach}
						</select>
					</div>
				</div>			

				<div class="form-group form-group-lg row">
					<label class="col-md-3 col-sm-4 form-control-label">Дата первого платежа</label>
					<div class="col-md-5 col-sm-7">
						<div class="input-group date">
							<input class="form-control" name="date_start">
							<span class="input-group-addon">
								<i class="fa fa-calendar-alt"></i>
							</span>
						</div>						
						<div class="input_comment">Если в месяце нет 30 числа, платеж будет произведён в последний день месяца в указанное время.</div>

					</div>
				</div>			

				<div class="form-group form-group-lg row">
					<label class="col-md-3 col-sm-4 form-control-label">Время платежа</label>
					<div class="col-md-5 col-sm-7">
						<select name="autopay_time" class="form-control">
							{for $h= 0 to 23}
							<option value="{$h}" {if $h==18}selected{/if}>{if $h < 10}0{/if}{$h}:00</option>
							{/for}
						</select>
					</div>
				</div>			

				<div class="form-group form-group-lg row">
					<label class="col-md-3 col-sm-4 form-control-label">Пополнить с карточки</label>
					<div class="col-md-5 col-sm-7">
						<input type="hidden" name="autopay[bankcard]" value="" >
						<select name="autopay[binding_id]" class="form-control">
							{foreach $bindings as $b}
							<option value="{$b.binding_id}">{$b.masked_pan}</option>
							{/foreach}
						</select>
					</div>
				</div>			
			
				<div class="form-group form-group-lg row">
					<label class="col-md-3 col-sm-4 form-control-label">На сумму</label>
					<div class="col-md-5 col-sm-7">
						<input name="autopay[sum]" type="number" class="form-control" autofocus>
					</div>
				</div>			

				{if $send_fiscal_data}
				<div class="form-group form-group-lg row">					
					<label class="col-md-3 col-sm-4 form-control-label">Email абонента</label>
					<div class="col-md-5 col-sm-7">
						<input name="autopay[email]" type="email" class="form-control" value="{$email}">
					</div>
				</div>
				{/if}
				
				<div class="row">
					<br><br><br>
				</div>
				<div class="row">
					<div class="cell col-lg-12">
						<button name="btn_autopay_attach" type="button" class="btn btn-primary btn-wide" disabled>Добавить автоплатёж</button>
						<button name="btn_bankcards" action_id="{if !$mobile_app}.support{/if}.settings.bankcards" type="button" class="btn btn-link btn-wide">Мои банковские карты</button>
					</div>
				</div>

			</div>
		</div>
	</div>



</form>

{/block}



{block name=script}
		<script src="/templates/common/lib/moment/moment-with-locales.min.js"></script>
		<script src="/templates/common/lib/bootstrap-datetimepicker/bootstrap-datetimepicker.min.js"></script>
		<script src="/templates/service_autopay/autopay_new.js"></script>
{/block}

