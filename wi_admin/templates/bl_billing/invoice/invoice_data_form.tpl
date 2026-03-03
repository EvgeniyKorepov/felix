{include file="common/i18n/i18n.tpl"}

{$i=$invoice}


<div id="{$win_id}" class="window" ctl="invoice_data_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Данные платежного документа
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				
				<table class="table table-frame">
					<thead>
						<tr>
							<td colspan="2" style="font-style: normal; font-weight: bold;">{$invoice_type[$i.invoice_type_id].name} № {$i.id} от {$i.invoice_date|date_format:$i18n.date_format.date}</td>
						</tr>
					</thead>
					<tbody>
						<tr>
							<td width="40%">Договор:</td><td>{$i.contract.num}</td>
						</tr>
						<tr>
							<td>Лицевой счет:</td><td>{$i.personal_account.num}
								{if $i.personal_account.comment}
									<i class="comment">{$i.personal_account.comment}</i>
								{/if}
							</td>
						</tr>
						<tr>
							<td>Учетная запись:</td>
							<td>
								{if $i.account.name}
									{$i.account.name}
								{else if $i.account.account_type}
									{$account_type[$i.account.account_type].name}
								{else}ID: {$i.account.id}
								{/if}
								{if $i.account.comment}
									<i class="comment">{$i.account.comment}</i>
								{/if}
							</td>
						</tr>
						<tr>
							<td>Расчетный период:</td>
							<td>{$i.period_start|date_format:$i18n.date_format.date}&nbsp;<sup>{$i.period_start|date_format:$i18n.date_format.time}</sup>&nbsp;&nbsp;-&nbsp;&nbsp;{$i.period_finish|date_format:$i18n.date_format.date}&nbsp;<sup>{$i.period_finish|date_format:$i18n.date_format.time}</sup></td>
						</tr>

						<tr>
							<td>Баланс на начало расчетного периода:</td><td>{$i.data.balance_on_start|round:2}&nbsp;{$currency[$i.currency].short_name}</td>
						</tr>
						{if $i.data.next_charges}
							<tr>
								<td>Списания за период:</td><td>{$i.data.next_charge|round:2}&nbsp;{$currency[$i.currency].short_name}</td>
							</tr>
							<tr><td colspan="2" style="border-top: none">
								<table class="table table-frame">
									<thead>
										<td style="width: 80%">Название</td><td>Сумма</td>
									</thead>
									<tbody>
										{foreach $i.data.next_charges as $p}
										<tr>
											<td>
												{$p.payment_type_name|escape}
												{if $p.payment_type_id > -1000}												
													{if $p.name != ''} &laquo;<b>{$p.name}</b>&raquo;{/if}
												{/if}
											</td>
											<td>{$p.sum|round:2}&nbsp;{$currency[$i.currency].short_name}</td>
										</tr>
										{/foreach}
									</tbody>
								</table>
								</td>
							</tr>

						{else}
							<tr>
								<td>Пополнения за период:</td><td>{$i.data.pay_in_sum|round:2}&nbsp;{$currency[$i.currency].short_name}</td>
							</tr>
							<tr>
								<td>Списания за период:</td><td>{$i.data.pay_out_sum|round:2}&nbsp;{$currency[$i.currency].short_name}</td>
							</tr>
							<tr><td colspan="2" style="border-top: none">
								<table class="table table-frame">
									<thead>
										<td style="width: 80%">Название</td><td>Сумма</td>
									</thead>
									<tbody>
										{foreach $i.data.pay_out as $p}
										<tr>
											<td>
												{$p.payment_type_name}
												{if $p.payment_type_id > -1000}
													{if $p.service_name != ''} &laquo;<b>{$p.service_name}</b>&raquo;
													{else}
														{if $p.tariff_name != ''}
															&laquo;<b>{$p.tariff_name}</b>&raquo;
														{/if}
													{/if}
												{/if}
											</td>
											<td>{$p.sum|round:2}&nbsp;{$currency[$i.currency].short_name}</td>
										</tr>
										{/foreach}
									</tbody>
								</table>
								</td>
							</tr>
						{/if}
						<tr>
							<td>Сумма платежного документа:</td><td>{$i.sum|round:2}&nbsp;{$currency[$i.currency].short_name}</td>
						</tr>
						<tr>
							<td>Инициатор:</td><td>{$initiator_type[$i.initiator_type]}
								{if $i.initiator_type == 1}
									 ( {if $i.admin.name}{$i.admin.name}{else}{$i.admin.login}{/if} )
								{/if}
							</td>
						</tr>
						<tr>
							<td>Время создания:</td><td>{$i.date_add|date_format:$i18n.date_format.date}&nbsp;<sup>{$i.date_add|date_format:$i18n.date_format.time}</sup></td>
						</tr>
					</tbody>
				</table>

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
