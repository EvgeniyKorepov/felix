{capture name=report_fields}

{$next_report_id= $report.next_report_id}
{function name=report_tree}
	{foreach $report as $t}
	<option value="{$t.id}" {if $t.id == $next_report_id}selected{/if}>{$t.name}</option>
	{/foreach}
	{foreach $group|@sortby:"name" as $g}
	<optgroup label="{$g.name|escape}">
		{call name=report_tree group=$g.report_group report=$g.report}
	</optgroup>
	{/foreach}
{/function}
		

	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">

			<div class="form-group">
				<label class="col-xs-4 control-label">Название</label>
				<div class="col-xs-8">
					<input name="report[name]" type="text" class="form-control" value="{$report.name|escape}">
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Группа отчетов</label>
				<div class="col-xs-8">
					<select name="report[report_group_id]" class="form-control">
						<option></option>
						{foreach $report_group as $g}
						<option value="{$g.id}" {if $report.report_group_id == $g.id}selected{/if}>{$g.name|escape}</option>
						{/foreach}
					</select>
				</div>
			</div>

		</div>
		<div class="col-lg-6 col-md-8 col-sm-12">
			<div class="form-group">
				<label class="col-xs-4 control-label">Комментарий</label>
				<div class="col-xs-8">
					<input name="report[comment]" type="text" class="form-control" value="{$report.comment|escape}">
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Описание отчета</label>
				<div class="col-xs-8">
					<a name="report_info_expand" class="form-control btn-link info">
					<span>
					{if $report.info}
						{$report.info|escape|truncate:40:"...":true}
					{else}
						Добавить
					{/if}
					</span>
					<i class="fa fa-pencil"></i></a>
					<textarea name="report[info]" rows="10" type="text" class="form-control" style="display:none" >{$report.info}</textarea>
					<a name="report_info_collapse" style="display:none"><i class="fa fa-chevron-circle-up"></i></a>
				</div>
			</div>
		</div>
	</div>


	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-section-header2" style="padding-bottom: 15px;">SQL запрос получения данных</div>
		</div>
	</div>

	<div class="row">
		<div class="col-sm-12">
			<textarea class="form-control" style="margin-bottom:15px;" rows="6" name="report[code][sql_request]">{$report.code.sql_request}</textarea>
		</div>
	</div>

	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-section-header2" style="padding-bottom: 15px;">Параметры отчета</div>

                <table class="table table-frame table-hover" >
                    <thead>
                    <tr>
                        <td>Название</td>
						<td>Тип</td>
						<td>Переменная</td>
                        <td>Описание</td>
						<td>Размещение</td>
                        <td width="1px"></td>
                    </tr>
                    </thead>
                    <tbody name="report_params_table_container">
                        {foreach $report.params.params as $p}
                        <tr>
                            <td>{$p.label|escape}</td>
							<td>{$p.control_type}</td>
                            <td>{$p.name|escape}</td>
							<td>{$p.info|escape}</td>
							<td>
								{if $p.column == 'A1'}1й основной столбец
								{else if $p.column == 'A2'}2й основной столбец
								{else if $p.column == 'B1'}1й дополнительный столбец
								{else if $p.column == 'B2'}2й дополнительный столбец
								{/if}
							</td>
                            <td><a name="edit_report_param" class="btn-link" index="{$p@index}"><i class="fa fa-pencil"></i></a></td>
                        </tr>
                        {/foreach}
                    </tbody>
                </table>


			<a name="add_report_param" class="btn-link {if !$report.id}disabled{/if}">
				<i class="fa fa-plus fa-green"></i>Добавить параметр отчета
			</a>
		</div>
	</div>

	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-section-header2" style="padding-bottom: 15px;">Заголовки столбцов отчета</div>

                <table class="table table-frame table-hover" >
                    <thead>
                    <tr>
						<td>Имя SQL столбца</td>
                        <td>Заголовок</td>
						<td>Отображение в отчете</td>
                        <td width="1px"></td>
                    </tr>
                    </thead>
                    <tbody name="report_columns_table_container">
                        {foreach $report.columns.columns as $c}
                        <tr>
                            <td>{$c.name|escape}</td>
                            <td>{$c.label|escape}</td>
							<td>{if $c.visible == '1' || $c.visible == ''}Отображать
								{else if $c.visible == '0'}Не отображать
								{/if}
							</td>
                            <td><a name="edit_report_column" class="btn-link" index="{$c@index}"><i class="fa fa-pencil"></i></a></td>
                        </tr>
                        {/foreach}
                    </tbody>
                </table>
			
			<a name="add_report_column" class="btn-link {if !$report.id}disabled{/if}">
				<i class="fa fa-plus fa-green"></i>Добавить столбец отчета
			</a>
		</div>
	</div>

{/capture}


<form name="fm_report" class="form-horizontal" style="max-width:1300px;">
	<input name="report[id]" type="hidden" value="{$report.id}" />
	<input name="__trim_input" type="hidden" value="1" />

	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-page-header" style="display: inline-block;">
				{if $report.id}
					Отчет &laquo;<span name="label_report_name">{$report.name|escape}</span>&raquo;
					<div style="font-size:14px; color: #999; position: absolute">ID: {$report.id}</div>
				{else}
					Добавление нового отчета
				{/if}
			</div>
			{if $report.id}
			<a name="btn_view_report" style="margin-left:60px"><i class="fa fa-table" style="margin-right:8px;"></i>Режим отчета</a>
			{/if}
			<span name="report_admin_count">{include file="report_builder/report/report_admin_count.tpl"}</span>
		</div>
	</div>

	{$smarty.capture.report_fields}

	<hr />

	<div class="row">
		<div class="col-lg-6 col-md-6 col-sm-6">
			
			<div class="form-group">
				<div class="col-md-offset-4 col-sm-offset-0 col-xs-8">
					<nobr>
					{if $report.id}
					<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
					{else}
					<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
					{/if}
		
		
					<a name="btn_delete" class="btn-delete {if !$report.id}disabled{/if}"
						confirm="Вы действительно хотите удалить данный отчет ?" >
					<i class="fa fa-remove"></i>Удалить 
					</a>
					</nobr>
				</div>
			</div>
		
		</div>
		<div class="col-lg-6 col-md-6 col-sm-6">
			<div class="form-group">
				<div class="pull-right">
					<a name="btn_copy" type="button" 
					copy_suffix=" (Копия)"
					confirm="Вы действительно хотите добавить копию данного отчета ?"
					class="btn btn-link {if !$report.id}disabled{/if}"><i class="fa fa-copy" style="margin-right: 8px"></i>Добавить копию отчета</a>
				</div>
			</div>			
		</div>
	</div>
</form>

