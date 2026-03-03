<div id="{$win_id}" class="window window-bg-dark modal-fullscreen" ctl="customer_document_select_form">

	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Документы абонентов</h4>
			</div>

			<div class="modal-body">
				<form name="fm_customer_document_select" >
					<input name="customer_document_select[get_total]" type="hidden" value="1">

					<input name="customer_document_select[sort]" type="hidden" value="{$admin_settings.default_sort}" />
					<input name="customer_document_select[sort_desc]" type="hidden" value="{$admin_settings.default_sort_desc}" />
					<input name="customer_document_select[limit_offset]" type="hidden" value="0">
					<input name="customer_document_select[limit_rows]" type="hidden" value="{$admin_settings.default_limit_rows}" />
					

					<div name="select_params">
						<div name="top_line" 
						style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
						>Параметры выборки документов
							<a name="settings" class="btn btn-link pull-right" 
								style="margin-top: -6px; padding: 0; margin-right: 6px;">
								<i class="fa fa-gear" style="margin-right: 6px;color: #ccc;"></i>Настройки
							</a>
						</div>
						
						<div class="form-horizontal form-inner-lrt2">

							<div class="row">

								<div class="col-lg-5 col-md-6 col-sm-12 form-section">

									<div class="form-group">
										<label class="col-xs-5 control-label">Дата добавления</label>								
										<div class="col-xs-7">
											<select name="customer_document_select[date_add_last_period]" type="text" class="form-control" >
												<option value="">любая</option>
												<option value="86400">последние 24 часа</option>
												<option value="604800">последняя неделя</option>
												<option value="2592000">последний месяц</option>
											</select>
										</div>
									</div>
									
									<!--div class="form-group hidden">
										<label class="col-xs-5 control-label">Диапазон</label>
										<input name="account_select[customer_date_add_from]" type="hidden" value="" >
										<input name="account_select[customer_date_add_to]" type="hidden" value="" >
										<div class="col-xs-7">
											<div name="datepicker_period" class="input-group date">
												<span class="input-group-addon">с</span>
												<input name="customer_date_add_from" type="text" class="form-control" value="">
												<span class="input-group-addon">по</span>
												<input name="customer_date_add_to" type="text" class="form-control" value="">
											</div>
										</div>

									</div-->
									
									<div class="form-group">
										<label class="col-xs-5 control-label">Добавил</label>
										<div class="col-xs-7">
											<select name="customer_document_select[added_by_customer]" type="text" class="form-control" >
												<option value="">любой</option>
												<option value="1">Абонент</option>
												<option value="0">Администратор</option>
											</select>
										</div>
									</div>
									

								</div>


								<div class="col-lg-5 col-md-6 col-sm-12 form-section">

									<div class="form-group">
										<label class="col-xs-5 control-label">Статус документа</label>
										<div class="col-xs-7">
											<select name="customer_document_select[customer_document_status]" type="text" class="form-control" >
												<option value="">любой</option>
												{foreach $customer_document_status as $id => $status}
													<option value="{$id}">{$status|escape}</option>
												{/foreach}
											</select>
										</div>
									</div>

									<div class="form-group">
										<label class="col-xs-5 control-label">Тип документа</label>
										<div class="col-xs-7">
											<select name="customer_document_select[customer_document_type]" type="text" class="form-control" >
												<option value="">любой</option>
												{foreach $customer_document_type as $id => $type}
													<option value="{$id}">{$type.name|escape}</option>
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

												<div class="form-group">
													<label class="col-xs-5 control-label">Автоматическая проверка</label>
													<div class="col-xs-7">
														<select name="customer_document_select[autocheck_status]" type="text" class="form-control" >
															<option value="">любое значение</option>
															{foreach $autocheck_status as $id => $status}
																<option value="{$id}">{$status.name|escape}</option>
															{/foreach}
														</select>
													</div>
												</div>
												
											</div>
											
										</div>
									</div>
	
									<div style="border-bottom: 1px solid #d7d7d7;float: right;margin-top: -25px;position: absolute;left: 245px;right: -15px;"></div>
								</div>


								<!--div class="col-xs-12">
									<div style="border-bottom: 1px solid #d7d7d7;margin-top: 15px;margin-left: -15px;margin-right: -15px;margin-bottom: 25px;"></div>
								</div-->

								<div class="col-lg-10 col-md-12 col-sm-12 form-section">
									<div class="form-inline">
										<input name="btn_select" type="button" style="margin-top:2px;" class="btn btn-ok pull-right" value="Выбрать" />
										<a name="select_reset" class="btn btn-link pull-right" style="margin-right: 180px; margin-top: 1px;">
											<i class="fa fa-eraser"></i>Очистить
										</a>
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
