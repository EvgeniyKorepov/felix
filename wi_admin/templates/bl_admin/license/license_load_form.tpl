<div id="{$win_id}" class="window transparent" ctl="license_load_form">

	<div class="modal-dialog modal-sm">
		<div class="modal-content">
		<form name="fm_license_load" enctype="multipart/form-data" >

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Загрузка новой лицензии из файла
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row form-inner">
					<div class="col-sm-12">

						<div class="form-group">
							<label class="col-xs-2 control-label"></label>
							<div class="col-xs-9">
								<div class="input-group">
								<label class="input-group-btn" name="file_btn"  >
									<span class="btn btn-primary">
										Открыть файл &hellip;<input name="license" style="display: none;" type="file" accept=".*">
									</span>
								</label>
								<input class="form-control" readonly type="text" name="filename">
								</div>
            				</div>
						</div>


					</div>
				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right">
							<button name="btn_ok" class="btn btn-primary btn-ok" type="button" disabled>
							<i class="fa fa-circle-o-notch" style="display:none"></i>
							Загрузить
							</button>
							
							<input name="btn_close" type="button" class="btn btn-close" value="Отмена" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
