<div id={$win_id} class="window" ctl="account_service_edit_form">

	<div class="modal-dialog modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Управление опциями и услугами учетной записи
				</h4>
			</div>

			<div class="modal-body">
				<div class="form-horizontal form-inner" style="padding:15px;">
					<input name="account[id]" type="hidden" value="{$account.id}" />
					<input name="tariff_id" type="hidden" value="{$account.account_tariff.tariff.id}" />
					
					{include file="bl_billing/account/account_service_view.tpl"}
				</div><!-- /.form-horizontal -->
			</div><!-- /.modal-body -->
		
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div><!-- /.modal-footer -->

		</div><!-- /.modal-content -->
	</div><!-- /.modal-dialog -->
</div>
