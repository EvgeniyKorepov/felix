{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{$breadcrumb= $session->get_breadcrumb(NULL, "Автоплатёж", 2)}
{/block}

{block name=css}
	<link rel="stylesheet" href="/templates/service_autopay/css/service_autopay.css">
{/block}

{block name=page}
{include file="common/i18n/i18n.tpl"}
{include file='bl_customer_portal/i18n.tpl'}

{assign var=service_menu value=$session->get_menu()}


<form name="fm_autopay_info" class="service_autopay" action="" method="post">
	<input type="hidden" name="action_id" value="{$service_menu.id}" >
	<input type="hidden" name="method" value="" >
	<input type="hidden" name="autopay_id" value="" >
	<input type="hidden" name="sum" value="" >
	<input type="hidden" name="description" value="Добавление карты" >

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>Автоплатёж</h1>
			</div>
            {if $autopay_attach || $autopay_detach}
                <div class="success_message">
                    <h2>Операция успешно завершена</h2>
					<p>
                    {if $autopay_attach}
                    Баланс лицевого счета &quot;{$session->personal_account.num}&quot; будет пополняться на {$sum} {$currency[$session->personal_account.currency].sign}, {$period[$autopay_period].name|lower}, 
					{if $autopay_period == 4}
					{else if $autopay_period == 5}{call name=date_wday2 date=$date_start} 
					{else if $autopay_period == 6}{$date_start|date_format:'%e'}-го числа {/if}
					в {$date_start|date_format:'%H:%M'}, начиная с {call name=date_literal date=$date_start} г.

                    {/if}
                    {if $autopay_detach}
                    Автоплатёж успешно удалён.
                    {/if}
					</p>
                </div>
            {/if}
			<div class="form">
				{if $bindings}
				<div class="row autopay_table">
					<div class="col-sm-12">
						{if $autopay}
						<h1>Вы можете добавить новый автоплатёж</h1>
						{else}
						<h1>Вы можете добавить автоплатёж</h1>
						{/if}
					
						<div class="row">
							<div class="cell col-lg-12">
								<button name="btn_autopay_new" type="button" class="btn btn-primary btn-wide">Перейти к добавлению</button>
								{if $autopay}
								{else}
								<button name="btn_bankcards" action_id="{if !$mobile_app}.support{/if}.settings.bankcards" type="button" class="btn btn-link btn-wide">Мои банковские карты</button>
								{/if}
							</div>
						</div>

					</div>
				</div>
				{else}
							<div class="row autopay_table">
								<div class="col-sm-12">
									<h1>Нет добавленных банковских карт</h1>
									<p>
									Добавьте хотя бы одну банковскую карту, чтобы подключить автоплатёж.
									</p>
									<p>
									В процессе добавления банковской карты с вас будет списан и возвращён обратно 1 {$currency[$session->personal_account.currency].sign}.
									</p>
									<div class="row">
										<div class="col-lg-3 col-md-4">
											<button name="btn_binding_add" action_id="{if !$mobile_app}.support{/if}.settings.bankcards" type="button" class="btn btn-primary btn-wide">Добавить карту</button>
										</div>
										<div class="col-lg-4 col-md-5">
											<div class="cards-pay">
											</div>
										</div>
									</div>
								</div>
							</div>
				{/if}
				{if $autopay}
				<div class="row">
					<div class="col-sm-12">
						<h1>Мои автоплатежи</h1>
					</div>
				</div>

				{foreach $autopay as $a}
				<div class="row autopay_table">
					<div class="col-xs-12 top_line">
						<div class="ui-link" style="width:140px;float: right;margin-right:-40px;">
							<div class="ui-link-icon">
								<i class="fa fa-trash-alt"></i>
							</div>
							<a class="ui-link-name" name="autopay_detach" autopay_id="{$a.id}">Удалить</a>
						</div>						
						<h5>Название платежа:</h5>
						<h4>{if $a.name == ''}Автоплатеж{else}{$a.name|escape}{/if}</h4>
						
					</div>
					<div class="col-md-2 col-xs-12">
						<h5>Лицевой счет</h5>
						{$session->personal_account.num}
					</div>
					<div class="col-md-3 col-xs-12">
						<h5>Периодичность</h5>
						{$period[$a.period].name}, 
						{if $a.period == 4}
						{else if $a.period == 5}{call name=date_wday2 date=$a.date_start} 
						{else if $a.period == 6}{$a.date_start|date_format:'%e'}-го числа {/if}
						в {$a.date_start|date_format:'%H:%M'}
					</div>
					<div class="col-md-3 col-xs-12">
						<h5>Пополнить с карточки</h5>
						{$a.bankcard}
					</div>
					<div class="col-md-2 col-xs-12">
						<h5>На сумму</h5>
						{$a.sum} {$currency[$session->personal_account.currency].sign}
					</div>
					<div class="col-lg-2 col-md-12 last_col">
						<h5>Следующий&nbsp;платеж</h5>
						{call name=date_literal date=$a.date_next assign=date_next}
						{*обрезаем год, если совпадает с текущим*}
						{$date_next|replace:($smarty.now|date_format:'%Y'):''} в {$a.date_next|date_format:'%H:%M'}
					</div>
				</div>
				{/foreach}
				{/if}


			</div>
		</div>
	</div>



</form>

{/block}



{block name=script}
		<script src="/templates/service_autopay/autopay.js"></script>
{/block}

