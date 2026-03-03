{include file="common/i18n/i18n.tpl"}
<div id="{$win_id}" class="window window-bg-dark modal-fullscreen" ctl="customer_card_form" >

	<div class="modal-dialog">
		<div class="modal-content">
			<form name="fm_customer">
				<input name="customer_id" type="hidden" value="{$customer.id}" />		
			</form>
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title" style="display:inline">Абонент &laquo;<span name="customer_name">{$customer.name}</span>&raquo;</h4>
				<a name="btn_edit" style="margin-left:60px"><i class="fa fa-pencil-square-o" style="margin-right:8px;"></i>Редактировать</a>
			</div>

			<div class="modal-body form-horizontal">

				<ul name="customer_tablist" class="nav nav-tabs">

					{$show_detached=1}
					{foreach $account as $a}
						{if $a.block != 9}{$show_detached=0}{break}{/if}
					{/foreach}
					
					{foreach $account as $a}
					{if $a.block != 9 || $show_detached}{* не отображаем отключенные учетные записи *}
					<li account_id="{$a.id}" >
						<a data-toggle="tab" data-target="#{$win_id} [name=tab_account_{$a.id}]">
							Учетная запись {if $a.name}&laquo;{$a.name}&raquo;{else}{if $a.account_type}&laquo;{$account_type[$a.account_type].name}&raquo;{/if}{/if}
						</a>
					</li>
					{/if}
					{/foreach}

					{if $invoice_ability}<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_invoice_table]">Платежные документы</a></li>{/if}

					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_payment_table]">Платежи</a></li>
					{if $module['bl_oms']}<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_order_table]">Заявки</a></li>{/if}
					
					<li name="refresh_customer" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
					{if $customer_portal_account}
						{$a= $customer_portal_account[0]}
						<li name="customer_portal" class="pull-right">
							<a class="btn btn-link{if !$a.active} disabled{/if}">
								<i class="fa fa-external-link"></i>Перейти в Личный кабинет</a>
							<form style="display:none" action="{$profile[$a.profile_id].link}" method="post" target="_blank">
								<input type="hidden" name="action_id" value="AUTH" >
								<input type="hidden" name="login" value="{$a.login}">
								<input type="hidden" name="password" value="{$a.password}">
							</form>
						</li>
					{/if}
				</ul>

		
				<div class="tab-content tab-content-frame">

					{foreach $account as $a}	
					<div class="tab-pane" name="tab_account_{$a.id}">								
						<div class="row form-inner-lrb">
							<div class="col-lg-12 col-md-12 form-section">
								<div>
									<div class="form-section-name" style="display:inline-block">
										Учетная запись
									</div>
								</div>
								
								<div class="form-group">
									<div name="component_account" class="col-xs-12" >
										{include file="bl_billing/account/account_view.tpl"}
									</div>
								</div>
							</div>
						</div>

					</div>	<!-- /tab-pane -->
					{/foreach}

					{if $invoice_ability}
						<div class="tab-pane" name="tab_invoice_table">
							<div class="row form-inner-lrb">
								<div class="col-lg-12 col-md-12 form-section">
									<div>
										<div class="form-section-name">Платежные документы</div>
										<a name="invoice_table_settings" class="btn btn-link pull-right" 
											style="margin-top: -30px; padding: 0;">
											<i class="fa fa-gear" style="margin-right: 6px;color: #ccc;"></i>Настройки
										</a>
									</div>
									<div class="form-group">
										<div name="component_invoice_table">
											{include file="bl_billing/invoice/invoice_table_view.tpl"}
										</div>
										<div class="col-xs-3" style="margin-top:-60px">
											<a name="generate_invoice" {if !$account}class="disabled"{/if}><i class="fa fa-plus fa-green"></i>Сформировать платежный документ</a>
										</div>
									</div>
								</div>
							</div>
						</div>	<!-- /tab-pane -->
					{/if}
		
					<div class="tab-pane" name="tab_payment_table">
						<div class="row form-inner-lrb">
							<div class="col-lg-12 col-md-12 form-section">
								<div>
									<div class="form-section-name">Платежи</div>
									<a name="payment_table_settings" class="btn btn-link pull-right" 
										style="margin-top: -30px; padding: 0;">
										<i class="fa fa-gear" style="margin-right: 6px;color: #ccc;"></i>Настройки
									</a>
								</div>
								<div class="form-group">
									<div name="component_payment_table">
										{include file="bl_billing/payment/payment_table_view.tpl"}
									</div>
									<div class="col-xs-3" style="margin-top:-60px">
										<a name="add_payment" {if !$account}class="disabled"{/if}><i class="fa fa-plus fa-green"></i>Добавить платеж</a>
									</div>
								</div>
							</div>
						</div>
					</div>	<!-- /tab-pane -->

					{if $module['bl_oms']}
					<div class="tab-pane" name="tab_order_table" extension ctl="bl_oms_order_table_view">
						<div class="row form-inner-lrb">
							<div class="col-lg-12 col-md-12 form-section">
								<div>
									<div class="form-section-name">Заявки</div>
									<a name="order_table_settings" class="btn btn-link pull-right" 
										style="margin-top: -30px; padding: 0;">
										<i class="fa fa-gear" style="margin-right: 6px;color: #ccc;"></i>Настройки
									</a>
								</div>
								<div class="form-group">
									<div name="component_order_table">
										{include file="bl_oms/order/order_table_view.tpl"}
									</div>
									<div class="col-xs-3" style="margin-top:-60px">
										<a name="add_order" ><i class="fa fa-plus fa-green"></i>Добавить заявку</a>
									</div>
								</div>
							</div>
						</div>
					</div>	<!-- /tab-pane -->
					{/if}

				
				</div>	<!-- /tab-content -->
	
			</div>	<!-- /modal-body -->

		</div>  <!-- /modal-content -->
	</div>	<!-- /modal-dialog -->

	<div style="display:none">
	{if $module['pm_scratch_card']}
		<div extension ctl="card_activate_link" />
	{/if}

	{if $module['bl_customer_portal']}
		<div extension ctl="customer_portal_account_link" />
	{/if}

	{if $module['service_autopay']}
		<div extension ctl="autopay_info" />
	{/if}
	</div>
	
</div>
