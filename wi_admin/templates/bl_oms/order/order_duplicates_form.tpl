<div class="window" ctl="order_duplicates_form">
	<div class="modal-dialog modal-lg" style="width: 85vw">
		<div class="modal-content">
			<form name="fm_order_duplicates">
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					<i style="margin-right: 8px;color: #f00;" class="fa fa-warning fa-lg"></i>
					Найдены заявки по адресу проведения работ
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
					<div class="row" name="order_table_view" ctl="bl_oms_order_table_view">
						{include file="bl_oms/order/order_table_view.tpl"}
					</div>
				</div>	<!-- /modal-body -->

			</form>		
				
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="Все равно продолжить" />
							<input name="btn_close" type="button" class="btn btn-close" value="Вернуться к редактированию" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
