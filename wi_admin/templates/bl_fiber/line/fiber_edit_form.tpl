<div class="window" ctl="fiber_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_fiber_edit">
				<input name="node[id]" type="hidden" value="{$node.id}" />
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Заметки к волокну № {$fiber.index}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
					<textarea name="fiber[info]" rows="10" class="form-control">{$fiber.info}</textarea>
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
