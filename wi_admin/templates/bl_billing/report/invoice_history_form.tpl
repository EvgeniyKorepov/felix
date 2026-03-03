<div id="{$win_id}" class="window window-bg-dark modal-fullscreen" ctl="invoice_history_form">

	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">История платежных документов</h4>
			</div>

			<div class="modal-body">
				<form name="fm_invoice_history" >
					<input name="invoice_history[get_total]" type="hidden" value="1">

					<input name="invoice_history[sort]" type="hidden" value="{$admin_settings.invoice_history.default_sort}" />
					<input name="invoice_history[sort_desc]" type="hidden" value="{$admin_settings.invoice_history.default_sort_desc}" />
					<input name="invoice_history[limit_offset]" type="hidden" value="0">
					<input name="invoice_history[limit_rows]" type="hidden" value="{$admin_settings.invoice_history.default_limit_rows}" />
					

					<div name="select_params">
						<div name="top_line" 
						style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
						>Параметры выборки платежных документов
							<a name="settings" class="btn btn-link pull-right" 
								style="margin-top: -6px; padding: 0; margin-right: 6px;">
								<i class="fa fa-gear" style="margin-right: 6px;color: #ccc;"></i>Настройки
							</a>
							<a name="generate_invoice" class="btn btn-link pull-right" style="margin-top: -6px; padding: 0; margin-right: 26px;">
								<i class="fa fa-plus fa-green" style="margin-right:8px;"></i>Сформировать платежные документы
							</a>							
							
						</div>
						
						<div class="form-horizontal form-inner-lrt2">

							<div class="row">

								<div class="col-lg-5 col-md-6 col-sm-12 form-section">
								
									<div class="form-group row">
										<label class="col-xs-5 control-label">Дата создания</label>
										<input name="invoice_history[date_add_from]" type="hidden" value="" >
										<input name="invoice_history[date_add_to]" type="hidden" value="" >
										<div class="col-xs-7">
											<div name="datepicker_add_from" class="input-group date">
												<input name="date_add_from" type="text" class="form-control" value="">
												<span class="input-group-addon">по</span>
												<input name="date_add_to" type="text" class="form-control" value="">
											</div>
										</div>
									</div>


								</div>


								<div class="col-lg-5 col-md-6 col-sm-12 form-section">


									<div class="form-group">
										<label class="col-xs-5 control-label">Тип платежного документа</label>
										<div class="col-xs-7">
											<select name="invoice_history[invoice_type_id]" class="form-control">
												<option value="0">любой</option>
												{foreach $invoice_type as $it}
												{if $it.f_active}
												<option value="{$it.id}">{$it.name}</option>
												{/if}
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
													<label class="col-xs-5 control-label">Инициатор</label>
													<div class="col-xs-7">
														<select name="invoice_history[initiator_type]" type="text" class="form-control" >
															<option value="">любой</option>
															{foreach $initiator_type as $id => $name}
															<option value="{$id}" >{$name}</option>
															{/foreach}
														</select>
													</div>
												</div>

												<div class="form-group hidden" name="admin_select">
													<label class="col-xs-5 control-label">Администратор</label>
													<div class="col-xs-7">
														<select name="invoice_history[initiator_id]" type="text" class="form-control" disabled >
															<option value="0">любой</option>
															{foreach $admin as $a}
															<option value="{$a.id}">{if $a.name}{$a.name} ({$a.login}){else}{$a.login}{/if}</option>
															{/foreach}
														</select>
													</div>
												</div>
												
												<div class="form-group">
													<label class="col-xs-5 control-label">Базовый договор</label>
													<div class="col-xs-7">
														<select name="invoice_history[basic_contract_id]" type="text" class="form-control" >
															<option value="">любой</option>
															{foreach $basic_contract as $bc}
															<option value="{$bc.id}" >{$bc.num}</option>
															{/foreach}
														</select>
													</div>
												</div>
												
												<div class="form-group">
													<label class="col-xs-5 control-label">Прайслист</label>
													<div class="col-xs-7">
														<select name="invoice_history[pricelist_id]" type="text" class="form-control" >
															<option value="">любой</option>
															{foreach $pricelist as $p}
															<option value="{$p.id}" >{$p.contract.num} - {$p.name}</option>
															{/foreach}
														</select>
													</div>
												</div>

											</div>
											
											<div class="col-lg-5 col-md-6 col-sm-12 form-section">
												
												<div class="form-group">
													<label class="col-xs-5 control-label">Минимальная сумма</label>
													<div class="col-xs-7">
														<input name="invoice_history[min_sum]" type="text" class="form-control" placeholder="0" />
													</div>
												</div>
												<div class="form-group">
													<label class="col-xs-5 control-label">ID пакетной обработки</label>
													<div class="col-xs-7">
														<input name="invoice_history[invoice_batch_id]" type="text" class="form-control" placeholder="любой" />
													</div>
												</div>
												
												<div class="form-group">
													<label class="col-xs-5 control-label"></label>
													<div class="col-xs-7">
														<input name="btn_print_form" type="button" class="btn btn-close" value="Печать выбранных платежных документов" style="width: 100%" />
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
