{include file="common/i18n/i18n.tpl"}

{if $work_calendar_params}
	{$wday= $calendar_date|date_format:"%w"}
	{$params= $work_calendar_params.params.schedule}
	{if !$params || $params.work_day_start==''}{$params= $worker.params.schedule[{$wday}]}{/if}

{else}
	{$params= $worker.params.schedule[{$wday}]}
{/if}

{capture name=worker_schedule}
<div ctl="worker_schedule_page" wday="{$wday}" calendar_date="{$calendar_date}">
	<div class="form-group row">
		<label class="col-xs-3 control-label"></label>
		<div class="col-xs-7">
			<div class="checkbox">
				<nobr><label>
					<input name="schedule[holiday]" type="hidden" value="0" >
					<input name="schedule[holiday]" 
					type="checkbox" value="1" {if $params.holiday}checked="checked"{/if}>Нерабочий день
				</label></nobr>
			</div>
		</div>
	</div>
	<div name="work_day_times" {if $params.holiday}style="display:none"{/if}>
		<div class="form-group row" >
			<label class="col-xs-3 control-label">Рабочий день</label>
			<input name="schedule[work_day_start]" type="hidden" value="{$params.work_day_start}" >
			<input name="schedule[work_day_finish]" type="hidden" value="{$params.work_day_finish}" >
			<div class="col-xs-4">
				<div name="datepicker_period" class="input-group input-timerange">
					<span class="input-group-addon">c</span>
					<input name="work_day_start" type="text" class="form-control" value="09:00">
					<span class="input-group-addon">до</span>
					<input name="work_day_finish" type="text" class="form-control" value="21:00">
				</div>
			</div>
		</div>
		<div free_time_caption class="row" {if !$params.free_time}style="display:none"{/if} >
			<div class="col-xs-12 form-section">
				<div class="form-section-name2">Нерабочее время</div>
			</div>
		</div>
		<div free_time_frame >
			{foreach $params.free_time as $ft}
				<div free_time class="form-group row" >
					<label class="col-xs-3 control-label"></label>
					<div class="col-xs-4">
						<div name="datepicker_period" class="input-group input-timerange">
							<span class="input-group-addon">c</span>
							<input name="free_time_start" type="text" class="form-control" value='{"%02d"|sprintf:($ft.start/3600)}:{"%02d"|sprintf:(($ft.start%3600)/60)}'>
							<span class="input-group-addon">до</span>
							<input name="free_time_finish" type="text" class="form-control" value='{"%02d"|sprintf:($ft.finish/3600)}:{"%02d"|sprintf:(($ft.finish%3600)/60)}'>
						</div>
					</div>
					<div class="col-xs-4">
						<input name="free_time_comment" type="text" class="form-control" value="{$ft.comment}" placeholder="Нерабочее время">
						<a name="del_free_time" style="position: absolute;right: -10px;top: 6px;"><i class="fa fa-minus-circle fa-gray"></i></a>
					</div>
				</div>
			{/foreach}
		</div>
		<div schedule_free_time>
			
		</div>
		<div class="form-group row" >
			<div class="col-xs-7 col-xs-offset-3">
				<a name="add_free_time"><i class="fa fa-plus fa-green"></i>Добавить нерабочее время</a>
			</div>
		</div>

		<div name="free_time_template" style="display: none">
			<div free_time class="form-group row" >
				<label class="col-xs-3 control-label"></label>
				<div class="col-xs-4">
					<div name="datepicker_period" class="input-group input-timerange">
						<span class="input-group-addon">c</span>
						<input name="free_time_start" type="text" class="form-control" value="13:00">
						<span class="input-group-addon">до</span>
						<input name="free_time_finish" type="text" class="form-control" value="14:00">
					</div>
				</div>
				<div class="col-xs-4">
					<input name="free_time_comment" type="text" class="form-control" value="" placeholder="Нерабочее время">
					<a name="del_free_time" style="position: absolute;right: -10px;top: 6px;"><i class="fa fa-minus-circle fa-gray"></i></a>
				</div>
			</div>
		</div>
	</div>

</div>
{/capture}

{if $work_calendar_params}
	{$smarty.capture.worker_schedule}
{else}
	<div class="window" id="{$win_id}" ctl="worker_schedule_form" >
		<div class="modal-dialog modal-md">
			<div class="modal-content">

				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					{call date_wday wday=$wday assign=wday_name}{$wday_name|capitalize} ( график работ )
					</h4>
				</div>

				<div class="modal-body form-horizontal form-inner-tb">


						<form name="fm_worker_schedule">
							<input name="worker_id" type="hidden" value="{$worker.id}" />
							<input name="wday" type="hidden" value="{$wday}" />
							<input name="__trim_input" type="hidden" value="1" />

							{$smarty.capture.worker_schedule}

						</form>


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
{/if}
