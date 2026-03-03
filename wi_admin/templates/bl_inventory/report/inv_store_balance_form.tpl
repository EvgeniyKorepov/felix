<div id="{$win_id}" class="window modal-fullscreen" ctl="inv_store_balance_form">

	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Отчет по остаткам ТМЦ</h4>
			</div>

			<div class="modal-body">
				<form name="fm_inv_store_balance" >
					<div name="select_params">
						<div name="top_line" 
						style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
						>Параметры отчета
							<a name="settings" class="btn btn-link pull-right" 
								style="margin-top: -6px; padding: 0; margin-right: 6px;">
								<i class="fa fa-gear" style="margin-right: 6px;color: #ccc;"></i>Настройки
							</a>
						</div>
						
						<div class="form-horizontal form-inner-lrt2">

							<div class="row">

								<div class="col-lg-5 col-md-6 col-sm-12 form-section">
								
									<div class="form-group row">
										<label class="col-xs-5 control-label">Период</label>
										<input name="inv_store_balance[period_from]" type="hidden" value="" >
										<input name="inv_store_balance[period_to]" type="hidden" value="" >
										<div class="col-xs-7">
											<div name="datepicker_period" class="input-group input-daterange">
												<input name="period_from" type="text" class="form-control" value="">
												<span class="input-group-addon">по</span>
												<input name="period_to" type="text" class="form-control" value="">
											</div>
										</div>
									</div>
									
								</div>
								<div class="col-lg-5 col-md-6 col-sm-12 form-section">

									<div class="form-group">
										<label class="col-xs-5 control-label">Склад</label>
										<div class="col-xs-7">
											<select name="inv_store_balance[inv_store_id]" type="text" class="form-control" >
												<option value="0">любой</option>
												{foreach $inv_store as $s}
												<option value="{$s.id}">{$s.name} {if $s.comment}( {$s.comment} ){/if}
												</option>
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
										<div class="row">
											<div class="col-lg-5 col-md-6 col-sm-12 form-section">

												<div class="form-group has-feedback has-feedback-left">
													<div class="col-xs-7 col-xs-offset-5">
														<div class="input-group">
															<input name="filter" type="text" class="form-control" placeholder="Поиск по номенклатуре" style="padding-left:32px;z-index:0">
															<span class="input-group-addon" name="clear_filter" style="cursor:pointer;border-left:0">
																<i class="fa fa-eraser" style="margin-right:0;"></i>
															</span>						  
															<i class="form-control-feedback fa fa-search" style="left:0;top:8px;"></i>
														</div>
													</div>
												</div>

											</div>
										
											<div class="col-lg-5 col-md-6 col-sm-12 form-section">
												<div class="form-group">
													<label class="col-xs-5 control-label"></label>
													<div class="col-xs-7">
														<input name="inv_store_balance[nonzero_movement]" type="hidden" value="0" >
														<div class="checkbox">
															<label><input name="inv_store_balance[nonzero_movement]" type="checkbox" value="1"
															{if $inv_item_type.serial_item == 1}checked{/if}
															>Ненулевой &laquo;Приход&raquo; или &laquo;Расход&raquo;</label>
														</div>
													</div>							
												</div>

											</div>
											
										</div>

									</div>
	
									<div style="border-bottom: 1px solid #d7d7d7;float: right;margin-top: -25px;position: absolute;left: 245px;right: -15px;"></div>
								</div>


								<div class="col-lg-10 col-md-12 col-sm-12 form-section">
									<div class="form-inline">
										<input name="btn_select" type="button" style="margin-top:2px;" class="btn btn-ok pull-right" value="Сформировать отчет" />
									</div>
								</div>

							</div>

						</div>
					</div>

					<div name="select_result"></div>

				</form>

			</div>	<!-- /modal-body -->

		</div>  <!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
