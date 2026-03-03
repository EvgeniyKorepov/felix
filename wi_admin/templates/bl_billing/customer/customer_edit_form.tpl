{include file="common/i18n/i18n.tpl"}
<div id="{$win_id}" class="window window-bg-dark modal-fullscreen" ctl="customer_edit_form" >

	<div class="modal-dialog">
		<div class="modal-content">
			<form name="fm_customer">		

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title" style="display:inline">Абонент &laquo;<span name="customer_name">{$customer.name}</span>&raquo; : Редактирование</h4>
				<a name="btn_card" style="margin-left:60px"><i class="fa fa-address-card-o" style="margin-right:8px;"></i>Карточка абонента</a>
			</div>

			<div class="modal-body form-horizontal">

				<ul name="customer_tablist" class="nav nav-tabs">
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_customer_data]">Данные абонента</a></li>

					<li name="refresh_customer" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
				</ul>
			
				<div class="tab-content tab-content-frame">
					
					<div class="tab-pane form-inner-lrb" name="tab_customer_data">		
							<input name="customer_id" type="hidden" value="{$customer.id}" />
							<input name="customer_customer_type" type="hidden" value="{$customer.customer_type}" />
					
								<div class="row">

									<div class="col-lg-6 col-md-12 form-section">
										<div class="form-section-name">Общие данные</div>
		
										<div class="form-group">

											<div name="component_customer_data_table" class="col-xs-12" >
												{include file="bl_billing/customer_data/customer_data_table_view.tpl"}
											</div>
		
											<div class="col-xs-12" >
												<table class="table table-frame">
													<thead>
													<tr>
														<td colspan="3">Контактная информация</td>
													</tr>
													</thead>
													<tbody name="component_customer_contact_table">
													{include file="bl_billing/customer_contact/customer_contact_table_view.tpl"}
													</tbody>
												</table>
											</div>
											<div class="col-xs-12" style="padding-bottom: 20px; margin-top: -10px;">
												<a name="add_customer_contact"><i class="fa fa-plus fa-green"></i>Добавить контактную информацию</a>
											</div>

											
											<div class="col-xs-12" name="component_customer_document_table">
												{include file="bl_billing/customer_document/customer_document_table_view.tpl"}
											</div>
											<div class="col-xs-12" style="margin-top: 10px;">
												<a name="add_customer_document"><i class="fa fa-plus fa-green"></i>Добавить документ</a>
											</div>

										</div>																	
									</div>




									<div class="col-lg-6 col-md-12 form-section">
										<div class="form-section-name">Договоры</div>
										<div class="form-group">
											<div name="component_contract_table" class="col-xs-12" >
												{include file="bl_billing/contract/contract_table_view.tpl"}
											</div>
											<div class="col-xs-12" style="margin-top: -10px;">
												<a name="add_contract"><i class="fa fa-plus fa-green"></i>Добавить договор</a>
											</div>
										</div>
									</div>
		
									<div class="col-lg-6 col-md-12 form-section">
										<div class="form-section-name">Лицевые счета</div>
										<div class="form-group">
											<div name="component_personal_account_table" class="col-xs-12" >
												{include file="bl_billing/personal_account/personal_account_table_view.tpl"}
											</div>
											<div class="col-xs-12" style="margin-top: -10px;">
												<a name="add_personal_account"><i class="fa fa-plus fa-green"></i>Добавить лицевой счет</a>
											</div>
										</div>
									</div>

									{if $module.cat_connection}
									<div class="col-lg-12 col-md-12 form-section">
										<div class="form-section-name">Подключения</div>
										<div class="form-group">
											<div name="component_connection_table" class="col-xs-12" >
												{include file="cat_connection/connection_table_view.tpl"}
											</div>
											<div class="col-xs-12" style="margin-top: -10px;">
												<a name="add_connection"><i class="fa fa-plus fa-green"></i>Добавить подключение</a>
											</div>
										</div>
									</div>
									{/if}

									<div class="col-lg-12 col-md-12 form-section">
										<div class="form-section-name">Учетные записи</div>
										<div class="form-group">
											<div name="component_account_table" class="col-xs-12" >
												{include file="bl_billing/account/account_table_view.tpl"}
											</div>
											<div class="col-xs-12" style="margin-top: -10px;">
												<a name="add_account"><i class="fa fa-plus fa-green"></i>Добавить учетную запись</a>
											</div>
										</div>
									</div>
		

									{* подключаем расширения *}
			
									{foreach $extensions as $name => $ext}
										<div extension="{$name}">
										{$ext.html}
										</div>
									{/foreach}

		
								</div> <!-- /row -->
		
					</div>	<!-- /tab-pane -->
					

					<div class="tab-pane" name="tab_settings">
						<div class="row form-inner-lrb">

						
						</div>
					</div>	<!-- /tab-pane -->
					
				</div>	<!-- /tab-content -->
	
			</div>	<!-- /modal-body -->

			</form>
		</div>  <!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
