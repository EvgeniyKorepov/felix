{include file="common/i18n/i18n.tpl"}
<div class="window" id="{$win_id}" ctl="work_calendar_params_form" >
	<div class="modal-dialog modal-md">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Настройки календаря работ на &laquo;<a>{$calendar_date|date_format:"%e"}</a> {call name=date_literal_month date=$calendar_date}&raquo;{if $worker_name} ( {$worker_name} ){/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal form-inner-tb">
				
				<div class="row">
				
					<form name="fm_work_calendar_params">
						<input name="work_calendar_params[id]" type="hidden" value="{$work_calendar_params.id}" />
						<input name="work_calendar_params[worker_id]" type="hidden" value="{$work_calendar_params.worker_id}" />
						<input name="work_calendar_params[day_number]" type="hidden" value="{$work_calendar_params.day_number}" />
						
						<input name="__trim_input" type="hidden" value="1" />

						<div class="row">
							<div class="col-xs-12">
								<div class="form-group">
									<label class="col-xs-3 control-label">Комментарий</label>
									<div class="col-xs-7">
										<input class="form-control" name="work_calendar_params[params][comment]"
										value="{$work_calendar_params.params.comment}"
										>
									</div>
								</div>
							</div>
						</div>
						
						{if $work_calendar_params.worker_id}
						<div class="row">
							<div class="col-xs-12">
								<div class="form-group">
									<label class="col-xs-3 control-label"></label>
									<div class="col-xs-8">
										<div class="checkbox">
											<nobr><label>
												<input name="special_schedule" 
												type="checkbox" value="1" {if $work_calendar_params.params.schedule}checked="checked"{/if}>Нестандартный график работ
											</label></nobr>
										</div>
									</div>
								</div>
							</div>
						</div>
						
						<div name="worker_schedule" {if !$work_calendar_params.params.schedule}style="display:none"{/if}>
							<div style="border-top:1px solid #ccc;margin: 0 55px 20px 55px;"></div>
							{include file="bl_oms/worker/worker_schedule_form.tpl"}
						</div>
						
						{/if}

					</form>
					
				</div>
				
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">

							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>