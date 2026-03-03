<div class="window" ctl="service_phone_direction_load_form">

	<div class="modal-dialog modal-sm">
		<div class="modal-content">
		<form name="fm_direction_load" enctype="multipart/form-data" >
			<input name="__trim_input" type="hidden" value="1" />

			<input name="direction[id]" type="hidden" value="0" >
			<input name="direction[pricelist_id]" type="hidden" value="{$pricelist_id}" >

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Загрузка телефонных направлений из файла
				</h4>
			</div>

			<div class="modal-body form-horizontal">				
				<div class="row form-inner">
					<div class="col-sm-12">

						<div class="form-group">
							<label class="col-xs-3 control-label"></label>
							<div class="col-xs-9">
								<div class="input-group">
								<label class="input-group-btn" name="file_btn"  >
									<span class="btn btn-primary">
										Файл направлений &hellip;<input name="directions" style="display: none;" type="file" accept=".csv">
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
							<button name="btn_ok" class="btn btn-primary btn-ok" type="button">
							<i class="fa fa-circle-o-notch" style="display:none"></i>
							Добавить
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
