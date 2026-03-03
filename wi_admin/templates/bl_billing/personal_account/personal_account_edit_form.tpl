<div class="window" ctl="personal_account_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
		<form name="fm_personal_account">
			<input name="personal_account[id]" type="hidden" value="{$personal_account.id}" />
			<input name="personal_account[customer_id]" type="hidden" value="{$personal_account.customer_id}" />
			<input name="__trim_input" type="hidden" value="1" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $personal_account.id}
				Лицевой счет № <span name="title_personal_account_number">{$personal_account.num}</span>
				{else}
				Новый лицевой счет
				{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row form-inner">
					<div class="col-sm-12">
						<div class="form-group">
							<label class="col-xs-5 control-label">Тип лицевого счета</label>
							<div class="col-xs-7">
								<select name="personal_account[personal_account_type]" type="text" class="form-control">
									{foreach $personal_account_type as $id => $pat}
										{if $pat.customer_type[$customer.customer_type] || $pat.customer_type[-1]}
											{$selected= $personal_account.personal_account_type == $id || ($personal_account.id == 0 && $pat.default)}
											{if $pat.active || $selected}
											<option currency="{$pat.currency}" num_format="{$pat.num_format}" 
											value="{$id}" {if $selected}selected{/if}>{$pat.name}</option>
											{/if}
										{/if}
									{/foreach}
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-5 control-label">Валюта счета</label>
							<div class="col-xs-7">
								<input name="personal_account[currency]" type="hidden" value="{$personal_account.currency}" />
								<select name="currency" type="text" class="form-control" disabled="disabled">
									<option></option>
									{foreach $currency as $id => $c}
									<option value="{$id}" {if $personal_account.currency == $id}selected{/if}>{$c.name}</option>
									{/foreach}
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-5 control-label">Номер лицевого счета</label>
							<div class="col-xs-4">
								<input name="personal_account[num]" type="text" class="form-control" value="{$personal_account.num}">
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-5 control-label">Размер кредита (в валюте счета)</label>
							<div class="col-xs-4">
								<input name="personal_account[credit]" type="text" class="form-control" validate="number,non-negative" value="{$personal_account.credit}">
							</div>
						</div>
						
						<div class="form-group">
							<label class="col-xs-5 control-label"></label>
							<div class="col-xs-7">
								<input name="personal_account[pay_in_block]" type="hidden" value="0">
								<div class="checkbox">
									<label><input name="personal_account[pay_in_block]" type="checkbox" value="1"
									{if $personal_account.pay_in_block == '1'}checked{/if}
									>Пополнение ЛС только администратором</label>
								</div>
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-5 control-label">Комментарий</label>
							<div class="col-xs-7">
								<input name="personal_account[comment]" type="text" class="form-control" value="{$personal_account.comment}">
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-5 control-label">Внутренний идентификатор</label>
							<div class="col-xs-4">
								<input type="text" class="form-control" value="{if $personal_account.id}{$personal_account.id}{/if}" disabled	>
							</div>
						</div>
					</div>
				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный лицевой счет ?" class="btn btn-link btn-delete" value="Удалить" />
						</div>
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
