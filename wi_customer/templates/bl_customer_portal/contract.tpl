{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb()}
{/block}



{block name=page}
{include file='common/i18n/i18n.tpl'}

{$menu=$session->get_menu()}

<form name="fm_settings_contract" action="" method="post">
	<input type="hidden" name="action_id" value="{$menu.id}" >

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>{$menu.name}</h1>
			</div>
						
			<div class="form">
				<div class="row">
					<div class="cell col-lg-12">
						<h2 style="color:#4689fe;">Заключенные договоры</h2>
						<table class="table table-hover">
							<thead>
								<tr>
									<th style="width:60%;">Договор</th>
									<th class="hidden-sm-down" style="width:25%;">Дата заключения</th>
									<th class="hidden-sm-down" style="width:15%;">Статус</th>
									<th class="hidden-sm-down" style="width:5%;"></th>
								</tr>
							</thead>
							<tbody>
								{foreach $contract as $c}
								<tr>
									<td>
										<div class="contract-row">
											<div class="contract-name-container">
												<div class="contract-icon">
													<i class="fa fa-file-signature fa-3x" style="color:#4aa0ff;margin-top:-5px;"></i>
												</div>

												<div class="contract-name"><span style="font-size:1.4rem">№</span> {$c.num}</div>
												<div class="contract-comment hidden-md-up">
													<div style="font-size:1.4rem;padding-top:10px">
														{if $c.contract_status == '1'}
														<i class="fa fa-check-circle contract-status-{$c.contract_status}"></i>
														{else}
														<i class="fa fa-times-circle contract-status-{$c.contract_status}"></i>
														{/if}
														{$contract_status[$c.contract_status]}
													</div>
													
													<div style="padding-top:20px;padding-bottom:10px">
														Дата заключения:
														<p style="padding-top:3px">{call name=date_literal date=$c.contract_date}</p>
														{if $c.contract_status == '2'}
															<div class="contract-comment" style="padding-top:10px">Дата расторжения:</div>
															{call name=date_literal date=$c.termination_date}
														{/if}
													</div>

												</div>
												<div class="contract-comment">Документ удостоверяющий личность:
													<div style="margin:5px"><p>
													{if $customer_document}
														{if $customer_document.customer_document_status == '0'}
															<i class="fa fa-check-circle customer-document-ok"></i>
														{else}
															<i class="fa fa-exclamation-triangle customer-document-error"></i>
														{/if}
														{$customer_document_type[$customer_document.customer_document_type].name|escape}
													{else}
														<i class="fa fa-times-circle customer-document-error"></i> Отстутствует
													{/if}</p>
													</div>
												</div>
											</div>
										</div>
									</td>
									
									<td class="hidden-sm-down" style="vertical-align: middle;">
										<span style="font-size:1.4rem;">
											{call name=date_literal date=$c.contract_date}
											{if $c.contract_status == '2'}
												<div class="contract-comment" style="padding-top:10px">Дата расторжения:</div>
												{call name=date_literal date=$c.termination_date}
											{/if}
										</span>
									</td>
									<td class="hidden-sm-down" style="vertical-align: middle;">
										<span style="font-size:1.4rem;">
											{if $c.contract_status == '1'}
											<i class="fa fa-check-circle contract-status-{$c.contract_status}"></i>
											{else}
											<i class="fa fa-times-circle contract-status-{$c.contract_status}"></i>
											{/if}
											{$contract_status[$c.contract_status]}
										</span>
									</td>
									<td class="hidden-sm-down"></td>
								</tr>
								{/foreach}
							</tbody>
						</table>
					</div>
				</div>

				{if !$customer_document || $customer_document.customer_document_status != '0'}
				<div class="row">
					<div class="cell col-lg-12">
						<div style="font-size: 1.1rem;padding: 30px;background-color: #FFA61C4A;margin-bottom:30px">
							<i class="fa fa-exclamation-triangle fa-2x" style="color:#ff744a;margin-right:10px"></i>
							{if $menu_settings.notification_text}{$menu_settings.notification_text|nl2br}{else}
							Ваш договор может быть расторгнут: ваши паспортные данные не прошли проверку по закону «О связи».<br><br>
							Роскомнадзор проверяет данные всех абонентов в соответствии с Федеральным законом «О связи» 126-ФЗ. 
							Если окажется, что данные указаны неверно - нам придётся расторгнуть договор и заблокировать доступ в Интернет.<br><br>
							Чтобы избежать расторжения договора и блокировки доступа, обновите данные документа удостоверяющего личность. Это займет не более пары минут.{/if}
						</div>
					</div>
				</div>
					{$update_enabled=0}
					{foreach $customer_document_type as $id => $cdt}
						{if $menu_settings[$id] && $menu_settings[$id]['enabled'] == '1'}
							{$update_enabled=1}{break}
						{/if}
					{/foreach}
					{if $update_enabled}
						<div class="row">
							<div class="cell col-lg-12">
								<button name="btn_customer_document_update" type="button" class="btn btn-wide btn-primary" document_update_action="{$document_update_action}">Обновить данные</button>
							</div>
						</div>
					{/if}
				{/if}

					
			</div>
		</div>
	</div>



</form>

{/block}



{block name=script}
		<script src="/templates/bl_customer_portal/contract.js"></script>
{/block}

