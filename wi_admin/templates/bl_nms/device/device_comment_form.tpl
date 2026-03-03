<div class="window" ctl="device_comment_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_device_comment">
				<input name="device[id]" type="hidden" value="{$device.id}" />
				<input name="__trim_input" type="hidden" value="1" />
				
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Комментарий к оборудованию
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row" style="margin:0">		
						<div class="col-sm-12">
							<div class="form-group" style="margin-bottom:0">
								<textarea name="device[comment]" rows="8" class="form-control">{$device.comment|escape}</textarea>
							</div>
						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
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
