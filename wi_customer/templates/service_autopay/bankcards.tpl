{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{$breadcrumb= $session->get_breadcrumb(NULL, "Банковские карты", 2)}
{/block}

{block name=css}
	<link rel="stylesheet" href="/templates/service_autopay/css/service_autopay.css">
{/block}

{block name=page}
{include file="common/i18n/i18n.tpl"}
{include file='bl_customer_portal/i18n.tpl'}

{assign var=service_menu value=$session->get_menu()}


<form name="fm_bankcards" class="service_autopay" action="" method="post">
	<input type="hidden" name="action_id" value="{$service_menu.id}" >
	<input type="hidden" name="method" value="" >
	<input type="hidden" name="binding_id" value="" >
	<input type="hidden" name="bankcard" value="" >
	<input type="hidden" name="sum" value="" >
	<input type="hidden" name="description" value="Добавление карты" >
	<input type="hidden" name="binding_in_progress" value="{$binding_in_progress}">

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>Банковские карты</h1>
			</div>
            {if $binding_del || $binding_add}
                <div class="success_message">
                    <h2>Операция успешно завершена</h2>
					<p>
                    {if $binding_add}
                    
                    {/if}
                    {if $binding_del}
                    Карта {$bankcard} удалена.
                    {/if}
					</p>
                </div>
            {/if}
			<div class="form">
					<div class="row">
						<div class="col-sm-12">

							
							<div class="row autopay_table">
								<div class="col-sm-12">
									{if $bindings}
									<h1>Вы можете добавить новую банковскую карту</h1>
									{else}
									<h1>Вы можете добавить банковскую карту</h1>
									{/if}
									<p>
									С вас будет списан и возвращён обратно 1 {$currency[$session->personal_account.currency].sign}.
									</p>
									<div class="row">
										<div class="col-lg-3 col-md-4">
											<button name="btn_binding_add" type="button" class="btn btn-primary btn-wide">Добавить карту</button>
										</div>
										<div class="col-lg-4 col-md-5">
											<div class="cards-pay">
											</div>
										</div>
									</div>
								</div>
							</div>
						
							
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
											<button name="btn_autopay_new" action_id="{if !$mobile_app}.support{/if}.settings.autopay" type="button" class="btn btn-primary btn-wide">Настроить автоплатеж</button>
										</div>
									</div>
								</div>
							</div>
							{/if}
							
							
							{if $bindings || $binding_in_progress}
						
							<div class="row">
								<div class="col-sm-12">
									<h1>Мои банковские карты</h1>
								</div>
							</div>
							{if $bindings}
								{foreach $bindings as $b}
								<div class="row autopay_table">
									<div class="col-xs-12">
										<div class="ui-link" style="width:170px;float: right;margin-right:-40px;margin-bottom:0">
											<div class="ui-link-icon">
												<i class="fa fa-trash-alt"></i>
											</div>
											<a class="ui-link-name" name="binding_del" bankcard="{$b.masked_pan}" binding_id="{$b.binding_id}">Удалить карту</a>
										</div>						
										<h3>{$b.masked_pan}</h3>
									</div>
								</div>
								{/foreach}
							{else if $binding_in_progress}
								<div class="row autopay_table">
									<div class="col-xs-12">
										<div class="ui-link" style="width:170px;float: right;margin-right:-40px;margin-bottom:0" name="binding_refresh">
											<div class="ui-link-icon">
												<i class="fa fa-sync-alt"></i>
											</div>
											<a class="ui-link-name">Обновить</a>
										</div>						

										<h3>Банковская карта добавляется <i class="fas fa-credit-card fade-in-icon" style="margin-left:15px;margin-top:5px;position:absolute;"></i></h3>
										
									</div>
								</div>

							{/if}
							{/if}
						</div>
					</div>

			</div>
		</div>
	</div>



</form>

{/block}



{block name=script}
		<script src="/templates/service_autopay/bankcards.js"></script>
{/block}

