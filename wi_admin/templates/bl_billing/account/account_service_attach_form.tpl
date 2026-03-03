<div class="window" ctl="account_service_attach_form">

	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Подключение услуги &laquo;{$service.name}&raquo;
				</h4>
			</div>

			<div class="modal-body">
				<div class="form-horizontal form-inner">
					<form name="fm_account_service_attach">
	
						<input name="account_id" type="hidden" value="{$account_id}" />
						<input name="service_id" type="hidden" value="{$service_id}" />
						<input name="tariff_id" type="hidden" value="{$tariff_id}" />

						{block name=service_options}{/block}					
						
						{block name=common_options}
						<div class="row">
							<div name="attach_service_opt" class="col-xs-12">
								<div class="checkbox">
								<label>
									<input name="options[remove_financial_block]" type="checkbox" value="1">
									Снять финансовую блокировку перед подключенем услуги
								</label>
								</div>
								<div class="checkbox">
								<label>
									<input name="options[ignore_money_shortage]" type="checkbox" value="1">
									Разрешить подключение услуги с &quot;уходом в минус&quot; больше чем кредит лицевого счета
								</label>
								</div>
								<div class="checkbox">
								<label>
									<input name="options[no_charge]" type="checkbox" value="1">
									Подключить услугу без списания денежных средств
								</label>
								</div>
							</div>
						</div>
						{/block}
						
					</form>	

				</div><!-- /.form-horizontal -->
			</div><!-- /.modal-body -->
		
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="Подключить" />
							<input name="btn_close" type="button" class="btn btn-close" value="Отмена" />
						</div>
					</div>
				</div>
			</div><!-- /.modal-footer -->

		</div><!-- /.modal-content -->
	</div><!-- /.modal-dialog -->
</div>
