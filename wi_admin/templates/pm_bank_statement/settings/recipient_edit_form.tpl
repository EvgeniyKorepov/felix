<div class="window" ctl="pm_bank_statement_recipient_edit_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
		<form name="fm_edit_param">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $position != ''}
				Редактирование реквизитов получателей платежей
				{else}
				Добавление реквизитов получателей платежей
				{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal">	
				
				<div class="row form-inner">
					<div class="col-xs-12">
						<div class="form-group">
							<label class="col-xs-5 control-label">ИНН</label>
							<div class="col-xs-7">
								<input class="form-control" name="inn" value="{$recipient.inn|escape}"
								validate="non-empty">
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-5 control-label">Расчетный счет</label>
							<div class="col-xs-7">
								<input class="form-control" name="payment_account" value="{$recipient.payment_account|escape}" placeholder="любой">
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-5 control-label">Название</label>
							<div class="col-xs-7">
								<input class="form-control" name="name" value="{$recipient.name|escape}">
							</div>
						</div>
					</div>
				</div>				
				
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данные реквизиты ?" class="btn btn-link btn-delete" value="Удалить">
						</div>
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="OK" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
