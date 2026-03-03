

{function name='report_params'}
	{foreach $report.params.params as $p}
		{if $p.column == $column}
			{if $p.control_type == 'input'}
				<div class="form-group">
					<label class="col-xs-5 control-label">{$p.label|escape}</label>
					<div class="col-xs-7">
						<input name="report[params][{$p.name}]" type="text" class="form-control"
						placeholder="{$p.placeholder|escape}"
						>
					</div>
				</div>
			{/if}
			{if $p.control_type == 'select'}
				<div class="form-group">
					<label class="col-xs-5 control-label">{$p.label|escape}</label>
					<div class="col-xs-7">
						<select name="report[params][{$p.name}]" class="form-control">
							{foreach $report_params_data[$p.name] as $d}
							<option value="{$d[0]}"
								{if $p.default_value == $d[0]}selected{/if}
							>{$d[1]|escape}</option>
							{/foreach}
						</select>
					</div>
				</div>
			{/if}
			{if $p.control_type == 'multiselect'}
				<div class="form-group">
					<label class="col-xs-5 control-label">{$p.label|escape}</label>
					<div class="col-xs-7">
						<select name="report[params][{$p.name}][]" multiple="multiple" class="form-control multiselect"
								{if $p.placeholder}data-placeholder="{$p.placeholder|escape}"{/if}>
							{foreach $report_params_data[$p.name] as $d}
							<option value="{$d[0]}" 
									{if in_array($d[0], $p.default_value)}selected{/if}
									>{$d[1]|escape}</option>
							{/foreach}
						</select>
					</div>
				</div>
			{/if}
			{if $p.control_type == 'date'}
				<div class="form-group">
					<label class="col-xs-5 control-label">{$p.label|escape}</label>
					<div class="col-xs-7">
						<input name="report[params][{$p.name}]" type="text" class="form-control date"
							data-date-format="DD.MM.YYYY"
							{if $p.default_date != ''}
							   value="{$report_params_data[$p.name]}"
							{/if}
						>
					</div>
				</div>
			{/if}
		{/if}
	{/foreach}

{/function}

<form name="fm_report" class="form-horizontal" style="max-width:1300px;">
	<input name="report[id]" type="hidden" value="{$report.id}" />
	<input name="__trim_input" type="hidden" value="1" />

	<input name="report[limit_offset]" type="hidden" value="0">
	<input name="report[limit_rows]" type="hidden" value="10">
	
	
	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-page-header" style="display: inline-block;">
				Отчет &laquo;<span name="label_report_name">{$report.name|escape}</span>&raquo;
			</div>
			{if $admin_session.admin_priv['REPORT_BUILDER.REPORT.SET']}
			{if $report.id}
			<a name="btn_edit_report" style="margin-left:60px"><i class="fa fa-pencil-square-o" style="margin-right:8px;"></i>Редактировать</a>
			{/if}
			{/if}
		</div>
	</div>
	
	<div name="report_params">
		<div name="top_line" 
		style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
		>Параметры отчета
			<a name="settings" class="btn btn-link pull-right" 
				style="margin-top: -6px; padding: 0; margin-right: 6px;">
				<i class="fa fa-gear" style="margin-right: 6px;color: #ccc;"></i>Настройки
			</a>
			<a name="export" class="btn btn-link pull-right" 
				style="margin-top: -6px; padding: 0; margin-right: 12px;">
				<i class="fa fa-arrow-circle-o-down" style="margin-right: 6px;"></i>Выгрузка
			</a>

		</div>
		
		<div class="form-horizontal form-inner-rtb">

			<div class="row">

				<div class="col-lg-5 col-md-6 col-sm-12 form-section">
					{call name='report_params' column='A1'}
				</div>
				<div class="col-lg-5 col-md-6 col-sm-12 form-section">
					{call name='report_params' column='A2'}
				</div>

				<div class="col-xs-12">
					<div class="collapse-ctl" expanded="0">
						<a>Дополнительные параметры<i class="fa fa-chevron-down"></i></a>
					</div>
					<div class="collapse-data">
						<div class="row">

							<div class="col-lg-5 col-md-6 col-sm-12 form-section">
								{call name='report_params' column='B1'}
							</div>
							<div class="col-lg-5 col-md-6 col-sm-12 form-section">
								{call name='report_params' column='B2'}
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
						<input name="btn_build" type="button" style="margin-top:2px;" class="btn btn-ok pull-right" value="Сформировать" />
						<a name="btn_reset" class="btn btn-link pull-right" style="margin-right: 180px; margin-top: 1px;">
							<i class="fa fa-eraser"></i>Очистить
						</a>
					</div>
				</div>

			</div>
		</div>
		
	</div>
	
	<div name="report_data"></div>
</form>

