{include file="common/i18n/i18n.tpl"}
<div class="window" ctl="invoice_generate_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">

<form name="fm_invoice_generate" class="form-horizontal" method="post">
	<input name="invoice_generate[customer_id]" type="hidden" value="{$customer_id}" />

	<div class="modal-header">
		<button name="btn_close" type="button" class="close"><span>&times;</span></button>
		<h4 class="modal-title">
		Формирование платежных документов
		</h4>
	</div>

      <div class="modal-body">
			<div class="row form-inner">
				
				<div class="col-sm-12">
					{if $customer_id != 0}
					<div class="form-group">
						<label class="col-xs-4 control-label">Договор</label>
						<div class="col-xs-8">
							<select name="invoice_generate[contract_id]" class="form-control">
								{foreach $contract as $c}
								<option value="{$c.id}">{$c.num}</option>
								{/foreach}
							</select>
						</div>
					</div>
					<div class="form-group">
						<label class="col-xs-4 control-label">Лицевой счет</label>
						<div class="col-xs-8">
							<select name="invoice_generate[personal_account_id]" class="form-control">
								<option value="0">любой</option>
								{foreach $personal_account as $pa}
								<option value="{$pa.id}">{$pa.num}</option>
								{/foreach}
							</select>
						</div>
					</div>
					<div class="form-group">
						<label class="col-xs-4 control-label">Учетная запись</label>
						<div class="col-xs-8">
							<select name="invoice_generate[account_id]" class="form-control">
								<option value="0">любая</option>
								{foreach $account as $a}
								<option value="{$a.id}">
									{if $a.name}
										{$a.name}
									{else if $a.account_type}
										{$account_type[$a.account_type].name}
									{else}ID: {$a.id}
									{/if}
									{if $a.comment}
										( {$i.comment} )
									{/if}
								</option>
								{/foreach}
							</select>
						</div>
					</div>
					{/if}
					<div class="form-group">
						<label class="col-xs-4 control-label">Тип платежного документа</label>
						<div class="col-xs-8">
							<select name="invoice_generate[invoice_type_id]" class="form-control">
								{foreach $invoice_type as $it}
								{if $it.f_active}
								<option value="{$it.id}">{$it.name}</option>
								{/if}
								{/foreach}
							</select>
						</div>
					</div>
					<!--div class="form-group">
						<label class="col-xs-4 control-label">Расчетный период</label>
						<input name="invoice_generate[period_start]" type="hidden" value="" >
						<input name="invoice_generate[period_finish]" type="hidden" value="" >
						<div class="col-xs-8">
							<div name="datepicker_period" class="input-group date">
								<span class="input-group-addon">с</span>
								<input name="period_start" type="text" class="form-control" value="">
								<span class="input-group-addon">по</span>
								<input name="period_finish" type="text" class="form-control" value="">
							</div>
						</div>
					</div>
					<div class="form-group">
						<label class="col-xs-4 control-label">Дата платежного документа</label>
						<input name="invoice_generate[invoice_date]" type="hidden" value="" >
						<div class="col-xs-4">
							<input name="invoice_date" type="text" class="form-control" value="">
						</div>
					</div-->
					
					
				</div>
				
			</div>
      </div>
      <div class="modal-footer">
			<div class="row">
				<div class="col-xs-12">
					<div class="pull-right panel-std-btn">
						<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="Сформировать" >
						<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
					</div>
				</div>
			</div>
      </div>

</form>

    </div><!-- /.modal-content -->
  </div><!-- /.modal-dialog -->
</div>

