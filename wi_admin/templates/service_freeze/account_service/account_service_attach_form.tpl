{extends file='bl_billing/account/account_service_attach_form.tpl'}

{block name=service_options}

<input name="options[skip_checks]" value="1" type="hidden">

<div class="row" name="service_params_ctl" ctl="service_freeze_attach_form">
	<div class="col-md-12">
		<div class="form-group">
			<label class="col-md-5 control-label">Начало добровольной блокировки</label>
			<div class="col-md-7">
				<select class="form-control" name="freeze_date_start_select">
					<option value="1" selected>С момента подключения услуги</option>
					<option value="2">Выбрать дату</option>
				</select>
			</div>
		</div>
		<div class="form-group" name="freeze_date_start__" style="display:none">
			<label class="col-md-5 control-label"></label>
			<input name="options[freeze_date_start]" type="hidden">
			<div class="col-md-7">
				<div class="input-group" name="freeze_date_start_">
					<input name="freeze_date_start" type="text" class="form-control" value="">
					<span class="input-group-addon">
						<a><i class="fa fa-calendar"></i></a>
					</span>
				</div>
			</div>
		</div>
		<div class="form-group">
			<label class="col-md-5 control-label">Окончание добровольной блокировки</label>
			<div class="col-md-7">
				<select class="form-control" name="freeze_date_finish_select">
					<option value="1">Через {$service_params.max_duration/86400} дней</option>
					<option value="2">Выбрать дату</option>
				</select>
			</div>
		</div>
		<div class="form-group" name="freeze_date_finish__" style="display:none">
			<label class="col-md-5 control-label"></label>
			<input name="freeze_max_duration" type="hidden" value="{$service_params.max_duration}">
			<input name="options[freeze_date_finish]" type="hidden">
			<div class="col-md-7">
				<div class="input-group" name="freeze_date_finish_">
					<input name="freeze_date_finish" type="text" class="form-control" value="">
					<span class="input-group-addon">
						<a><i class="fa fa-calendar"></i></a>
					</span>
				</div>
			</div>
		</div>
	</div>
</div>

{/block}
