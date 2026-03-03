<div class="window" ctl="account_discount_attach_form">

	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Подключение скидки &laquo;{$discount.name}&raquo;
				</h4>
			</div>

			<div class="modal-body">
				<div class="form-horizontal form-inner">
					<form name="fm_account_discount_attach">
	
						<input name="account_id" type="hidden" value="{$account_id}" />
						<input name="discount_id" type="hidden" value="{$discount_id}" />

						{block name=discount_options}{/block}					
						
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
