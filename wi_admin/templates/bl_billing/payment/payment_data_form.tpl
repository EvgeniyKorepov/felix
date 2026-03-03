{include file="common/i18n/i18n.tpl"}

{$p=$payment}


<div id="{$win_id}" class="window" ctl="payment_data_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Информация о платеже
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				
				<ul name="payment_tablist" class="nav nav-tabs">
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_payment]">Данные платежа</a></li>
					{if $receipt}
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_receipt]">Фискальный чек</a></li>
					{/if}
				</ul>
	
				<div class="tab-content tab-content-frame">

					<div class="tab-pane" name="tab_payment">
						
						{if $p.deleted}
						<table class="table table-frame" style="background-color:#FFE9BC">
							<tbody>
								<tr>
									<td colspan="2" style="text-align: center; background-color: #FC6; font-size: 1.8rem; padding:20px;">Платеж удален</td>
								</tr>
								<tr>
									<td width="40%" >Дата/Время удаления:</td><td>{$p.date_del|date_format:$i18n.date_format.date}&nbsp;<sup>{$p.date_del|date_format:$i18n.date_format.time}</sup></td>
								</tr>
							</tbody>
						</table>
						{/if}
						
						<table class="table table-frame">
							<thead>
								<tr>
									<td colspan="2">Общая информация</td>
								</tr>
							</thead>
							<tbody>
								<tr>
									<td width="40%">Внутренний ID:</td><td>{$p.id}</td>
								</tr>
								<tr>
									<td>Дата/Время:</td><td>{$p.date_add|date_format:$i18n.date_format.date}&nbsp;<sup>{$p.date_add|date_format:$i18n.date_format.time}</sup></td>
								</tr>
								<tr>
									<td>Сумма платежа:</td><td>{if !$p.deleted}{$p.sum|round:2}{else}{$p.deleted_sum|round:2}{/if} {$currency[$p.personal_account.currency].short_name}</td>
								</tr>
								<tr>
									<td>Тип платежа:</td><td>{$p.payment_type.name}</td>
								</tr>
								{if $p.comment != ''}
								<tr>
									<td>Комментарий:</td><td>{$p.comment}</td>
								</tr>
								{/if}
								<tr>
									<td>Абонент:</td><td>{if !empty($p.customer.name)}{$p.customer.name}{else}ID: {$p.customer.id}{/if}</td>
								</tr>
								<tr>
									<td>Лицевой счет:</td><td>{$p.personal_account.num}
										{if $p.personal_account.comment}
											<i class="comment">{$p.personal_account.comment}</i>
										{/if}
									</td>
								</tr>
								<tr>
									<td>Инициатор платежа:</td><td>{$initiator_type[$p.initiator_type]}
										{if $p.initiator_type == 1}
											 ( {if $p.admin.name}{$p.admin.name}{else}{$p.admin.login}{/if} )
										{/if}
									</td>
								</tr>
								{if $p.ext_id != ''}
								<tr>
									<td>Внешний ID:</td><td>{$p.ext_id}</td>
								</tr>
								{/if}
							</tbody>
						</table>

						{if $p.data}
						<table class="table table-frame">
							<thead>
								<tr>
									<td colspan="2">Дополнительная информация</td>
								</tr>
							</thead>
							<tbody>
								{foreach $p.data as $k => $v}
								{if $payment_data[$k]}
								<tr>
									<td width="40%">{$payment_data[$k].name}:</td>
									<td>{$v}</td>
								</tr>
								{else}
								<tr>
									<td width="40%">{literal}{${/literal}{$k}{literal}}{/literal}:</td>
									<td>{$v}</td>
								</tr>
								{/if}
								{/foreach}
							</tbody>
						</table>
						{/if}

					</div>
				
					
					<div class="tab-pane" name="tab_receipt">
						{foreach $receipt as $r}
						<table class="table table-frame">
							<thead>
								<tr>
									<td colspan="2">Фискальный чек</td>
								</tr>
							</thead>
							<tbody>
								<tr>
									<td width="40%">Внутренний ID:</td><td>{$r.id}</td>
								</tr>
								<tr>
									<td>Тип чека:</td><td>{$receipt_type[$r.receipt_type].name}</td>
								</tr>
								<tr>
									<td>Статус чека:</td><td>{$receipt_status[$r.receipt_status].name}</td>
								</tr>
								{if $r.receipt_status == 3} {* чек успешно обработан *}
									{*if $r.data.slip*}
									{if 0}
									{else}
									{if $r.data.fiscal_receipt_number}
									<tr>
										<td>Номер чека в смене:</td><td>{$r.data.fiscal_receipt_number}</td>
									</tr>
									{/if}
									{if $r.data.shift_number}
									<tr>
										<td>Номер смены:</td><td>{$r.data.shift_number}</td>
									</tr>
									{/if}
									<tr>
										<td>Дата и время документа из ФН:</td><td>{$r.data.receipt_datetime}</td>
									</tr>
									{if $r.data.total}
									<tr>
										<td>Итоговая сумма документа в рублях:</td><td>{$r.data.total}</td>
									</tr>
									{/if}
									<tr>
										<td>Номер ФН:</td><td>{$r.data.fn_number}</td>
									</tr>
									{if $r.data.ecr_registration_number}
									<tr>
										<td>Регистрационный номер ККТ:</td><td>{$r.data.ecr_registration_number}</td>
									</tr>
									{/if}
									<tr>
										<td>Фискальный номер документа:</td><td>{$r.data.fiscal_document_number}</td>
									</tr>
									<tr>
										<td>Фискальный признак документа:</td><td>{$r.data.fiscal_document_attribute}</td>
									</tr>
									{if $r.data.device_type}
									<tr>
										<td>Модель кассы, на которой пробит чек:</td><td>{$r.data.device_type}</td>
									</tr>
									{/if}
									{if $r.data.fns_site || $r.data.fns_website}
									<tr>
										<td>Адрес сайта ФНС:</td><td>{$r.data.fns_site}{$r.data.fns_website}</td>
									</tr>
									{/if}
									{if $r.data.ofd_name}
									<tr>
										<td>Наименование ОФД:</td><td>{$r.data.ofd_name}</td>
									</tr>
									{/if}
									{if $r.data.ofd_inn}
									<tr>
										<td>ИНН ОФД:</td><td>{$r.data.ofd_inn}</td>
									</tr>
									{/if}
									{if $r.data.ofd_website}
									<tr>
										<td>Адрес сайта ОФД:</td><td>{$r.data.ofd_website}</td>
									</tr>
									{/if}

									<tr>
										<td>URL для просмотра чека на сайте ОФД:</td><td><a href="{$r.data.ofd_receipt_url}" target="_blank">{$r.data.ofd_receipt_url}</a></td>
									</tr>
									{/if}
									{if $r.data.slip}
									<tr>
										<td colspan="2">
											<div class="collapse-ctl" expanded="0" style="margin:0">
												<a>Печатная форма чека<i class="fa fa-chevron-down"></i></a>
											</div>
											<div class="collapse-data">
												<pre style="padding:50px;width: 440px;margin: auto;margin-top: 40px;margin-bottom: 40px;">{$r.data.slip}</pre>
											</div>
										</td>
									</tr>
									{/if}
								{/if}
								
								{if $r.data.error}
									{if $r.data.error.error_id}
									<tr>
										<td>Уникальный ID ошибки:</td><td>{$r.data.error.error_id}</td>
									</tr>
									{/if}
									<tr>
										<td>Код ошибки:</td><td>{$r.data.error.code}</td>
									</tr>
									<tr>
										<td>Текст ошибки:</td><td>{$r.data.error.text|nl2br}</td>
									</tr>
									{if $r.data.error.type}
									<tr>
										<td>Тип ошибки:</td><td>{$r.data.error.type}</td>
									</tr>
									{/if}
									{if $r.data.error.timestamp}
									<tr>
										<td>Временная метка:</td><td>{$r.data.error.timestamp}</td>
									</tr>
									{/if}
								{/if}
							</tbody>
						</table>
						{/foreach}

					</div>
					
				</div>
				

			</div>	<!-- /modal-body -->
		
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
