{include file="common/i18n/i18n.tpl"}
<div class="window" ctl="payment_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">

<form name="fm_payment" class="form-horizontal" method="post">
	<input name="payment[id]" type="hidden" value="{$payment.id}" />
	<input name="payment[customer_id]" type="hidden" value="{$payment.customer_id}" />

	{if $payment.oper == -1}
		<input name="payment[billing_period_id]" type="hidden" value="0" />
	{/if}

	<div class="modal-header">
		<button name="btn_close" type="button" class="close"><span>&times;</span></button>
		<h4 class="modal-title">
		{if $payment.id}
		Платеж № <span name="title_payment_number">{$payment.id} от {$payment.date_add|date_format:$i18n.date_format.date}</span>
		{if $payment.deleted} ( удален {$payment.date_del|date_format:$i18n.date_format.date} в {$payment.date_del|date_format:$i18n.date_format.time} ){/if}
		{else}
		Новый платеж
		{/if}
		</h4>
	</div>

      <div class="modal-body">
			<div class="row form-inner">
				<div class="col-sm-12">
					<div class="form-group">
						<label class="col-xs-3 control-label">Тип операции</label>
						<div class="col-xs-9">
							<select name="payment[oper]" class="form-control" {if $payment.id}disabled{/if} payment_field>
								<option value="1" {if $payment.oper == 1}selected{/if}>Пополнение счета</option>
								<option value="-1" {if $payment.oper == -1}selected{/if}>Списание</option>
							</select>
						</div>
					</div>
					<div class="form-group">
						<label class="col-xs-3 control-label">Лицевой счет</label>
						<div class="col-xs-9">
							<select name="payment[personal_account_id]" class="form-control" {if $payment.id}disabled{/if} payment_field>
								{foreach $personal_account as $pa}
								<option value="{$pa.id}" {if $payment.personal_account_id == $pa.id || 
									$personal_account_id == $pa.id}selected{/if}
									currency_sign="{$currency[$pa.currency].sign}"
									>{$pa.num}{if $pa.comment} / {$pa.comment}{/if}</option>
								{/foreach}
							</select>
						</div>
					</div>
					{if $payment.id}
					<div class="form-group" name="change_customer" style="display:none">
						<label class="col-xs-3 control-label">Новый лицевой счет</label>
						<div class="col-xs-9">
							<input name="payment[personal_account_num]" type="text" class="form-control" value="" 
								disabled payment_field>
						</div>
					</div>
					{/if}
					{if $payment.oper == -1}
					<div class="form-group">
						<label class="col-xs-3 control-label">Учетная запись</label>
						<div class="col-xs-9">
							<select name="payment[account_id]" class="form-control" {if $payment.id}disabled{/if} payment_field>
								{foreach $account as $a}
								<option value="{$a.id}" {if $payment.account_id == $a.id}selected{/if}>
									{if $a.account_type}
										{$account_type[$a.account_type].name}
									{else}ID: {$a.id}
									{/if}
								</option>
								{/foreach}
							</select>
						</div>
					</div>
					{/if}
					<div class="form-group">
						<label class="col-xs-3 control-label">Тип платежа</label>
						<div class="col-xs-9">
							<select name="payment[payment_type_id]" class="form-control" {if $payment.id}disabled{/if} payment_field>
							{if $payment.oper == 1}
								{for $virtual_money= 0 to 1}												
									{if !$virtual_money}<optgroup label="Реальные">
									{else}<optgroup label="Виртуальные">
									{/if}
									{foreach $payment_type as $pt}
									{if $pt.virtual_money == $virtual_money}
										{if ($payment.id == 0 && $pt.flags) || $payment.id != 0}
											{$selected= ($payment.id==0 && $pt.flags==2) || ($payment.id!=0 && $payment.payment_type.id==$pt.id)}
											<option value="{$pt.id}" 
													receipt="{$pt.receipt}" 
													receipt_by_default="{$pt.data.receipt_by_default}" 
													receipt_item_name="{$pt.data.receipt_item_name}" 
													receipt_payment_object="{$pt.data.receipt_payment_object}" 
													{if $selected}selected{/if}>{$pt.name}</option>
										{/if}
									{/if}
									{/foreach}
									</optgroup>
								{/for}
							{else}
								{foreach $payment_type as $pt}
									{if ($payment.id == 0 && $pt.flags) || $payment.id != 0}
										{$selected= ($payment.id==0 && $pt.flags==2) || ($payment.id!=0 && $payment.payment_type.id==$pt.id)}
										<option value="{$pt.id}" {if $selected}selected{/if}>{$pt.name}</option>
									{/if}
								{/foreach}
							{/if}
							</select>
						</div>
					</div>
					{if $payment.id}
					<div class="form-group" name="payment_date">
						

						<label class="col-xs-3 control-label">Дата / время</label>

						<input name="payment[date_add]" type="hidden" value="{$payment.date_add}" disabled payment_field>
						<div class="col-xs-4">
							<div class="input-group" name="payment_date_add" >
								<input name="date_add" type="text" class="form-control" value="" disabled payment_field>
								<span class="input-group-addon" >
									<i name="payment_date_add_btn" class="fa fa-calendar"></i>
								</span>
							</div>
						</div>
					</div>
					{/if}
					<div class="form-group">
						<label class="col-xs-3 control-label">Сумма платежа</label>
						<div class="col-xs-4">
							<div class="input-group">
								<input name="payment[sum]" type="text" class="form-control" 
									value="{if !$payment.deleted}{$payment.sum|round:2}{else}{$payment.deleted_sum|round:2}{/if}" {if $payment.id}disabled{/if} payment_field>
								<span class="input-group-addon" style="width:38px" name="currency_sign"></span>
							</div>
						</div>
					</div>

					<div class="form-group">
						<label class="col-xs-3 control-label">Комментарий</label>
						<div class="col-xs-9">
							<input name="payment[comment]" type="text" class="form-control" value="{$payment.comment}" {if $payment.id}disabled{/if} payment_field>
						</div>
					</div>

					
					{if !$payment.id}
					<div name="receipt_controls" class="form-group" style="display: none">
						<input name="payment[receipt_payment_object]" type="hidden" value="">
						<label class="col-xs-3 control-label"></label>
						<div class="col-xs-9">
							<div class="checkbox">
								<label>
									<input name="payment[receipt]" type="hidden" value="0">
									<input name="payment[receipt]" 
									type="checkbox" value="1" checked>Сформировать фискальный чек
								</label>
							</div>
						</div>
					</div>
					<div name="receipt_item_name" class="form-group" style="display: none">
						<label class="col-xs-3 control-label">Назначение платежа</label>
						<div class="col-xs-9">
							<input name="payment[receipt_item_name]" type="text" class="form-control" value="" disabled
								validate="non-empty"
							>
						</div>
					</div>
					{else}
					<div name="receipt_controls" class="form-group" style="display: none">
						<input name="payment[receipt_payment_object]" type="hidden" value="">
						<label class="col-xs-3 control-label">Фискальный чек</label>
						<div class="col-xs-9">
							<input name="payment[receipt_status]" value="1" type="hidden" disabled payment_field>
							<select class="form-control" disabled>
								{foreach $receipt_status as $id => $rs}
								<option {if $id == $payment.receipt_status}selected{/if}>{$rs.name}</option>
								{/foreach}
							</select>
						</div>
					</div>
					<div name="receipt_item_name_" class="form-group" style="display: none">
						<label class="col-xs-3 control-label">Назначение платежа</label>
						<div class="col-xs-9">
							<input name="payment[receipt_item_name]" type="text" class="form-control" value="" disabled
								validate="non-empty"
							>
						</div>
					</div>
					{/if}
					
					
					{if $payment.id}
						{$allow_change=0}
						{if !$payment.receipt_status}{$allow_change=1}{/if}
					<div class="form-group form-group-primary-frame" style="margin-top:30px">
						<label class="col-xs-3 control-label">Действие</label>
						<div class="col-xs-9">
							<select name="payment_action" class="form-control" >
								<option>&nbsp;</option>
								<option value="change_payment_comment">Изменить только комментарий</option>
								{if !$payment.deleted}
									{if $allow_change}
										<option value="change_payment_sum">Изменить сумму платежа</option>
										<option value="change_payment_date">Изменить дату / время платежа</option>
									{/if}
									{if $allow_change}
										<option value="change_payment_type">Изменить тип платежа</option>
									{/if}
									{if $payment.oper == 1}
									<option value="change_personal_account">Перевести между своими счетами</option>
									<option value="change_customer">Перевести на лицевой счет другого абонента</option>
									{/if}
								{/if}
								{if $payment.payment_type.receipt}
									{if !$payment.receipt_status}
									<option value="new_receipt">Сформировать фискальный чек</option>
									{/if}
									{if $payment.receipt_status == -1}
									<option value="resend_receipt">Повторить отправку фискального чека</option>
									{/if}
								{/if}
							</select>
						</div>
					</div>
					{/if}
				</div>
			</div>
      </div>
      <div class="modal-footer">
			<div class="row">
				<div class="col-xs-12">
					<div class="pull-left panel-std-btn">
						{if !$payment.deleted}
						<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный платеж {if $payment.receipt_status}и <b>отправить сторнирующий чек</b>{/if} ?" class="btn btn-link btn-delete" value="Удалить" />
						{else}
							{if !$payment.receipt_status}
						<input name="btn_undelete" type="button" confirm="Вы действительно хотите восстановить данный платеж ?" class="btn btn-link btn-delete" value="Восстановить" />
							{/if}
						{/if}
					</div>
					<div class="pull-right panel-std-btn">
						<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" {if $payment.id || !$personal_account}disabled{/if} payment_field/>
						<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
					</div>
				</div>
			</div>
      </div>

</form>

    </div><!-- /.modal-content -->
  </div><!-- /.modal-dialog -->
</div>