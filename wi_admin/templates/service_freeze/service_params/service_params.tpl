<div name="service_custom_service_params" ctl="service_freeze_service_params">


	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-section-header">Параметры услуги</div>
		</div>
	</div>

	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">
	
			<div class="form-group">
				<label class="col-xs-4 control-label">Максимальная длительность заморозки</label>
				<input class="form-control" type="hidden" name="service[service_params][max_duration]" value="{$service_params.max_duration}" >
				<div class="col-xs-4">
					<input class="form-control" type="text" name="service_max_duration" validate="non-empty,integer,positive" />
				</div>
				<div class="col-xs-4">
					<select class="form-control" name="service_max_duration_unit">
						<option value="86400" selected>Дней</option>
					</select>
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Минимальный интервал между двумя заморозками</label>
				<input class="form-control" type="hidden" name="service[service_params][min_interval]" value="{$service_params.min_interval}" >
				<div class="col-xs-4">
					<input class="form-control" type="text" name="service_min_interval" validate="non-empty,integer,non-negative" />
				</div>
				<div class="col-xs-4">
					<select class="form-control" name="service_min_interval_unit">
						<option value="86400" selected>Дней</option>
					</select>
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Максимальное смещение начала заморозки</label>
				<input class="form-control" type="hidden" name="service[service_params][max_offset]" value="{$service_params.max_offset}" >
				<div class="col-xs-4">
					<input class="form-control" type="text" name="service_max_offset" validate="non-empty,integer,non-negative" />
				</div>
				<div class="col-xs-4">
					<select class="form-control" name="service_max_offset_unit">
						<option value="86400" selected>Дней</option>
					</select>
				</div>
			</div>

			<input name="service[ignore_account_block]" type="hidden" value="1">
	
		</div>
	</div>

</div>