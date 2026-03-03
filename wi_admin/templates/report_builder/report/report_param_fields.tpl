


	<div class="row form-inner">		

		<div class="col-lg-6 col-md-12">

			<div class="form-group">
				<label class="col-xs-4 control-label">Название</label>
				<div class="col-xs-8">
					<input name="report_param[label]" type="text" class="form-control"
					value="{$report_param.label|escape}"
					>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Переменная</label>
				<div class="col-xs-8">
					<input name="report_param[name]" type="text" class="form-control"
					value="{$report_param.name|escape}"
					>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Тип переменной</label>
				<div class="col-xs-8">
					<select name="report_param[param_type]" class="form-control">
						{if $report_param.control_type == 'input' || $report_param.control_type == '' || $report_param.control_type == 'select'}
						<option value="string" {if $report_param.param_type == 'string'}selected{/if}>Строка</option>
						<option value="integer" {if $report_param.param_type == 'integer'}selected{/if}>Целое число</option>
						<option value="double" {if $report_param.param_type == 'double'}selected{/if}>Число с плавающей запятой</option>
						{else if $report_param.control_type == 'multiselect'}
						<option value="array_string" {if $report_param.param_type == 'array_string'}selected{/if}>Массив строк</option>
						<option value="array_integer" {if $report_param.param_type == 'array_integer'}selected{/if}>Массив целых чисел</option>
						<option value="array_double" {if $report_param.param_type == 'array_double'}selected{/if}>Массив чисел с плавающей запятой</option>
						{else if $report_param.control_type == 'date'}
						<option value="date_string" {if $report_param.param_type == 'date_string'}selected{/if}>Строка (YYYY-MM-DD)</option>
						<option value="timestamp" {if $report_param.param_type == 'timestamp'}selected{/if}>Целое число (Unix timestamp)</option>
						{/if}
					</select>
				</div>
			</div>
			
			{if $report_param.control_type == 'input' || $report_param.control_type == ''}
				<div class="form-group">
					<label class="col-xs-4 control-label">Заполнитель</label>
					<div class="col-xs-8">
						<input name="report_param[placeholder]" type="text" class="form-control"
						value="{$report_param.placeholder|escape}"
						>
					</div>
				</div>

				<div class="form-group">
					<label class="col-xs-4 control-label">Знач. &quot;по умолчанию&quot;</label>
					<div class="col-xs-8">
						<input name="report_param[default_value]" type="text" class="form-control"
						value="{$report_param.default_value|escape}"
						>
					</div>
				</div>
			{/if}
			
			{if $report_param.control_type == 'date'}
				<div class="form-group">
					<label class="col-xs-4 control-label">Знач. &quot;по умолчанию&quot;</label>
					<div class="col-xs-8">
						<select name="report_param[default_date]" class="form-control">
							<option value="">Не задано</option>
							<option value="current_date" {if $report_param.default_date == 'current_date'}selected{/if}>Текущая дата</option>
							<option value="current_month_first" {if $report_param.default_date == 'current_month_first'}selected{/if}>Первое число текущего месяца</option>
							<option value="current_month_last" {if $report_param.default_date == 'current_month_last'}selected{/if}>Последнее число текущего месяца</option>
							<option value="previous_month_first" {if $report_param.default_date == 'previous_month_first'}selected{/if}>Первое число предыдущего месяца</option>
							<option value="previous_month_last" {if $report_param.default_date == 'previous_month_last'}selected{/if}>Последнее число предыдущего месяца</option>
						</select>
					</div>
				</div>
			{/if}
			
			{if $report_param.control_type == 'select' || $report_param.control_type == 'multiselect'}
				<div class="form-group">
					<label class="col-xs-4 control-label">Источник данных</label>
					<div class="col-xs-8">
						<select name="report_param[data_source]" class="form-control">
							<option value="json_data" {if $report_param.data_source == 'json_data'}selected{/if}>JSON</option>
							<option value="sql_request" {if $report_param.data_source == 'sql_request'}selected{/if}>SQL запрос</option>
						</select>
					</div>
				</div>
			{/if}

		</div>

		<div class="col-lg-6 col-md-12">
			<div class="form-group">
				<label class="col-xs-4 control-label">Описание</label>
				<div class="col-xs-8">
					<textarea name="report_param[info]" 
					rows="7"
					class="form-control">{$report_param.info|escape}</textarea>
				</div>
			</div>
		</div>
		
		{if $report_param.control_type == 'select' || $report_param.control_type == 'multiselect'}
		<div json_data class="col-xs-12" {if $report_param.data_source == 'json_data' || $report_param.data_source == ''}{else}style="visible:none"{/if}>
			<div class="form-group">
				<label class="col-xs-2 control-label">JSON</label>
				<div class="col-xs-10">
					<textarea class="form-control" style="margin-bottom:15px;" rows="6" name="report_param[json_data]">{$report_param.json_data}{if $report_param_index == ''}[["1","aaa"], ["2","bbb"], ["3","ccc"]]{/if}</textarea>
				</div>
			</div>
		</div>

		<div sql_request class="col-xs-12" {if $report_param.data_source == 'sql_request'}{else}style="visible:none"{/if}>
			<div class="form-group">
				<label class="col-xs-2 control-label">SQL запрос</label>
				<div class="col-xs-10">
					<textarea class="form-control" style="margin-bottom:15px;" rows="6" name="report_param[sql_request]">{$report_param.sql_request}</textarea>
				</div>
			</div>
		</div>
		{/if}

		<div class="col-lg-6 col-md-12">
			{if $report_param.control_type == 'select'}
				<div class="form-group">
					<label class="col-xs-4 control-label">Выбор &quot;по умолчанию&quot;</label>
					<div class="col-xs-8">
						<select name="report_param[default_value]" class="form-control">
							<option value="">Не задан</option>
							{foreach $report_params_data as $rpd}
								{foreach $rpd as $d}
									<option value="{$d[0]}" {if $report_param.default_value == $d[0]}selected{/if}>{$d[1]|escape}</option>
								{/foreach}
							{/foreach}
						</select>
					</div>
				</div>
			{/if}

			{if $report_param.control_type == 'multiselect'}
				<div class="form-group">
					<label class="col-xs-4 control-label">Выбор &quot;по умолчанию&quot;</label>
					<div class="col-xs-8">
						<select name="report_param[default_value][]" multiple="multiple" class="form-control multiselect" {if $report_param.placeholder}data-placeholder="{$report_param.placeholder|escape}"{/if}>
							{foreach $report_params_data as $rpd}
								{foreach $rpd as $d}
									<option value="{$d[0]}" {if in_array($d[0], $report_param.default_value)}selected{/if}>{$d[1]|escape}</option>
								{/foreach}
							{/foreach}
						</select>
					</div>
				</div>
			{/if}
		</div>
		
		{if $report_param.control_type == 'multiselect'}
		<div class="col-lg-6 col-md-12">
			<div class="form-group">
				<label class="col-xs-4 control-label">Заполнитель</label>
				<div class="col-xs-8">
					<input name="report_param[placeholder]" type="text" class="form-control"
					value="{$report_param.placeholder|escape}"
					>
				</div>
			</div>
		</div>
		{/if}

		
	</div>

		


