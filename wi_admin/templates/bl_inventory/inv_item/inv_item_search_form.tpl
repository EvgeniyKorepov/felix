<div id="{$win_id}" class="window window-bg-dark modal-fullscreen" ctl="inv_item_search_form">

	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Поиск ТМЦ</h4>
			</div>

			<div class="modal-body">
				<form name="fm_inv_item_search" >
					<input type="hidden" name="inv_item_search[get_total]" value="1" />
					<input type="hidden" name="inv_item_search[sort_desc]" value="1" />
					
					<input name="__trim_input" type="hidden" value="1" />

					<div name="search_params">
						<div name="top_line" 
						style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
						>Параметры поиска ТМЦ
						</div>

						<div class="form-horizontal form-inner-lrt2">
							<div class="row">

								<div class="col-lg-5 col-md-6 col-sm-12 form-section">
									<div class="form-group">
										<label class="col-xs-5 control-label">Идентификационный номер</label>
										<div class="col-xs-7">
											<input name="inv_item_search[sn]" type="text" class="form-control" value="" placeholder="любой">
										</div>
									</div>
								</div>
		
								<div class="col-lg-5 col-md-6 col-sm-12 form-section">
									<div class="form-group">
										<label class="col-xs-5 control-label">Тип</label>
										<div class="col-xs-7">
											<select name="inv_item_search[sn_type]" class="form-control">
												<option value="0">любой</option>
												{foreach $sn_type as $id => $st}
													<option value="{$id}">{$st.name}</option>
												{/foreach}
											</select>
										</div>
									</div>
								</div>


								<div class="col-xs-12">
									<div class="collapse-ctl" expanded="0">
										<a>Дополнительные параметры<i class="fa fa-chevron-down"></i></a>
									</div>

									<div class="collapse-data">
									</div>

									<div style="border-bottom: 1px solid #d7d7d7;float: right;margin-top: -25px;position: absolute;left: 245px;right: -15px;"></div>									
								</div>

								<div class="col-lg-10 col-md-12 col-sm-12 form-section">
									<div class="form-inline">
										<input name="btn_search" type="button" style="margin-top:2px;" class="btn btn-ok pull-right" value="Найти" />
										<a name="search_reset" class="btn btn-link pull-right" style="margin-right: 180px; margin-top: 1px;">
											<i class="fa fa-eraser"></i>Очистить
										</a>
									</div>
								</div>


							</div>
						</div>

					</div>

					<div name="search_result"></div>

				</form>
			</div>	<!-- /modal-body -->

		</div>  <!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
