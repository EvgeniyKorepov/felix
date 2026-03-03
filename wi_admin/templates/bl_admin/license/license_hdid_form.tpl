<div id="{$win_id}" class="window transparent" ctl="license_hdid_form">

	<div class="modal-dialog modal-sm">
		<div class="modal-content">
		<form name="fm_license_hdid" enctype="multipart/form-data" >
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Идентификатор оборудования
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row form-inner">
					<div class="col-sm-12">

						<div class="form-group">
							<div class="col-xs-offset-1 col-xs-9" name="hdid">{$license.hdid}</div>
						</div>


					</div>
				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_copy" type="button" class="btn btn-link" value="Скопировать в буфер обмена" />
						</div>
						<div class="pull-right panel-std-btn">
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
