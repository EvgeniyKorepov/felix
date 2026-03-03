<div class="window" ctl="address_search_form">
	<div class="modal-dialog modal-md1">
		<div class="modal-content">
		<form name="fm_address_search">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Поиск адреса
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row" style="margin-top:15px">
					<div class="col-xs-12">
						<div class="form-group has-feedback has-feedback-left">
							<div class="col-lg-10 col-lg-offset-1 col-md-8 col-md-offset-4 col-xs-8 col-xs-offset-4">
								<div class="input-group">
									<input name="search_string" type="text" class="form-control" placeholder="Поиск" style="padding-left:32px;z-index:0" >
									<span class="input-group-addon" name="clear_search_string" style="cursor:pointer;border-left:0">
										<i class="fa fa-eraser" style="margin-right:0;"></i>
									</span>						  
									<i class="form-control-feedback fa fa-search" style="left:0;top:8px;"></i>
								</div>
							</div>
						</div>
						
						<div style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;">Найденные адреса</div>
						
						<div name="address_search_result" style="min-height: 25vh;max-height: 55vh; overflow-y: auto;">
							
						</div>

					</div>

				</div>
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
