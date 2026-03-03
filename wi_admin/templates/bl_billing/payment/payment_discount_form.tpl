{include file="common/i18n/i18n.tpl"}

{$p=$payment}



<div id="{$win_id}" class="window" ctl="payment_discount_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Информация о скидках, примененных к платежу
				</h4>
			</div>
			
			<div class="modal-body form-horizontal">
				{foreach $payment_discount as $pd}
					<table class="table table-frame">
						<thead>
							<tr>
								<td colspan="2"><b>{$pd.discount.name|escape}</b></td>
							</tr>
						</thead>
						<tbody>
							<tr>
								<td width="30%">Сумма скидки</td>
								<td>{$pd.sum|round:2}&nbsp;{$currency[$p.personal_account.currency].short_name}
								</td>
							</tr>
							<tr>
								<td>Дата/время применения</td>
								<td>{$pd.date_add|date_format:$i18n.date_format.date}&nbsp;<sup>{$pd.date_add|date_format:$i18n.date_format.time}</td>
							</tr>
							<tr>
								<td>Тип скидки</td>
								<td>{$pd.discount.discount_class.name|escape}
								</td>
							</tr>
						</tbody>
					</table>
				{/foreach}
				
					<table class="table table-frame">
						<tbody>
							<tr>
								<td width="50%">Общая примененная к платежу скидка: <b>{$p.discount_sum|round:2}</b>&nbsp;{$currency[$p.personal_account.currency].short_name}</td>
							</tr>
						</tbody>
					</table>
				
			</div>	<!-- /modal-body -->
		
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите отменить примененные скидки  ?" class="btn btn-link btn-delete" value="Удалить" payment_id="{$p.id}">
						</div>
						<div class="pull-right panel-std-btn">
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
