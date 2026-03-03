<div class="window" ctl="operation_object_form">

	<div class="modal-dialog modal-lg">
		<div class="modal-content">
		<form name="fm_operation_object">

			<input name="operation_history[object_id]" type="hidden" value="{$operation_history.object_id}" >
			<input name="operation_history[object_type]" type="hidden" value="{$operation_history.object_type}" >
			<input name="operation_history[module_name]" type="hidden" value="{$operation_history.module_name}" >
			<input name="operation_history[get_total]" type="hidden" value="1">

			<input name="operation_history[get_hash]" type="hidden" value="0">
			<input name="operation_history[limit_offset]" type="hidden" value="0">
			<input name="operation_history[limit_rows]" type="hidden" value="10">


			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				История изменений объекта{if $object_type_name} &laquo;{$object_type_name}&raquo;  ( id: {$operation_history.object_id} ){/if}
				</h4>
			</div>

			<div class="modal-body" style="padding:0px 30px;" name="operation_history_table">				
				{include file="bl_admin/operation_history/operation_history_table.tpl"}
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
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
