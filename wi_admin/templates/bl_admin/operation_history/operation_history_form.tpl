<div id="{$win_id}" class="window window-bg-dark modal-fullscreen" ctl="operation_history_form">

	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">История операций</h4>
			</div>

			<div class="modal-body">
				<form name="fm_operation_history" >
					<input name="operation_history[get_total]" type="hidden" value="1">
					<input name="operation_history[get_hash]" type="hidden" value="0">
					<input name="operation_history[limit_offset]" type="hidden" value="0">
					<input name="operation_history[limit_rows]" type="hidden" value="10">
	
					<div name="select_params">
						<div name="top_line" 
						style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
						>Параметры выборки из истории операций
							<a name="settings" class="btn btn-link pull-right" 
								style="margin-top: -6px; padding: 0; margin-right: 6px;">
								<i class="fa fa-gear" style="margin-right: 6px;color: #ccc;"></i>Настройки
							</a>
						</div>

						<div class="form-horizontal form-inner-lrt2">
							<div class="row">

								<div class="col-lg-5 col-md-6 col-sm-12 form-section">
								
									<div class="form-group">
										<label class="col-xs-5 control-label">Период</label>
										<input name="operation_history[period_from]" type="hidden" value="" >
										<input name="operation_history[period_to]" type="hidden" value="" >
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
										<label class="col-xs-5 control-label">Инициатор</label>
										<div class="col-xs-7">
											<select name="operation_history[initiator_type]" type="text" class="form-control" >
												<option value="">любой</option>
												{foreach $initiator_type as $id => $name}
												<option value="{$id}" >{$name}</option>
												{/foreach}
											</select>
										</div>
									</div>

									<div class="form-group hidden" initiator_type="1">
										<label class="col-xs-5 control-label">Администратор</label>
										<div class="col-xs-7">
											
											<select name="operation_history[initiator_id]" class="form-control" disabled>
												<option value="0">любой</option>
												{foreach $admin as $a}
													<option value="{$a.id}">
														{if !empty($a.name)}{$a.name}{else}{$a.login}{/if}
													</option>
												{/foreach}
												{foreach $admin_group as $ag}
													<optgroup label="{$ag.name}">
													{foreach $ag.admin as $a}
														<option value="{$a.id}">
															{if !empty($a.name)}{$a.name}{else}{$a.login}{/if}
														</option>
													{/foreach}
													</optgroup>
												{/foreach}
											</select>

										</div>
									</div>

									<div class="form-group hidden" initiator_type="2">
										<label class="col-xs-5 control-label">ID абонента</label>
										<div class="col-xs-7">
											<input name="operation_history[initiator_id]" type="text" class="form-control" placeholder="любой" disabled >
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
													<label class="col-xs-5 control-label">Модуль</label>
													<div class="col-xs-7">
														<select name="operation_history[module_name]" type="text" class="form-control" >
															<option value="">любой</option>
															{foreach $module as $id => $m}
															<option value="{$id}">{$id|upper} - {$m.name}</option>
															{/foreach}
														</select>
													</div>
												</div>
												
												<div name="module_selectors_block">
													{include file="bl_admin/operation_history/operation_history_module_block.tpl"}
												</div>
											</div>

											<div class="col-lg-5 col-md-6 col-sm-12 form-section">
												<div class="form-group">
													<label class="col-xs-5 control-label">&nbsp;</label>
													<div class="col-xs-7">
													</div>
												</div>

												<div class="form-group">
													<label class="col-xs-5 control-label">ID объекта</label>
													<div class="col-xs-7">
														<input name="operation_history[object_id]" type="text" class="form-control" 
														placeholder="любой">
													</div>
												</div>

												<div class="form-group">
													<label class="col-xs-5 control-label">ID операции</label>
													<div class="col-xs-7">
														<input name="operation_history[id]" type="text" class="form-control" placeholder="любой" >
													</div>
												</div>

											</div>

										</div>
									</div>
	
									<div style="border-bottom: 1px solid #d7d7d7;float: right;margin-top: -25px;position: absolute;left: 245px;right: -15px;"></div>
								</div>

								<div class="col-lg-10 col-md-12 col-sm-12 form-section">
									<div class="form-inline">
										<input name="btn_select" type="button" style="margin-top:2px;" class="btn btn-ok pull-right" value="Выбрать" />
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
