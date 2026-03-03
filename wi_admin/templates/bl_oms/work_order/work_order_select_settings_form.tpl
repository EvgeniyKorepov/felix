
{assign var=column value=$admin_settings.work_order_select.column}

{assign var=columns
value=[
	'work_order.date_add' => 'Дата создания',
	'work_order.date_start' => 'Дата работ',
	'work_order.id' => 'ID',
	'work_order.work_order_status.name' => 'Статус',
	'work_order.task_list' => 'Тип работ',
	'work_order.address.name' => 'Адрес проведения работ',
	'work_order.report' => 'Отчет',
	'work_order.material_list' => 'Расходные материалы',
	'work_order.worker.name' => 'Ответственный'
	
]}

<div class="window" ctl="work_order_select_settings_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
		<form name="fm_settings">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Настройки отображения результатов
				</h4>
			</div>


			<div class="modal-body form-horizontal">				

				<div class="row">
					<div class="col-xs-12">
						<div class="form-group">
							<label class="col-xs-4 control-label">Отображаемые столбцы</label>
							<div class="col-xs-7">
								<div class="panel panel-default form-control" style="height:auto;margin-bottom:0">
									<div class="panel-body">
										{foreach $columns as $id => $name}
											<div class="checkbox">
												<label>
													<input name="work_order_select[column][{$id}]" 
													type="checkbox" value="1" {if $column[$id]}checked="checked"{/if}>{$name}
												</label>
											</div>
										{/foreach}
									</div>
								</div>
							</div>
						</div>
					</div>

					<div class="col-xs-12">

						<div class="collapse-ctl" expanded="0">
							<a>Параметры &laquo;по умолчанию&raquo;<i class="fa fa-chevron-down"></i></a>
						</div>
						<div class="collapse-data" style="padding-top:25px;">

							<div class="form-group">
								<label class="col-xs-4 control-label">Заявок на странице</label>
								<div class="col-xs-7">
									<select name="work_order_select[default_limit_rows]" class="form-control">
										{foreach array(10,20,100,200,500) as $i}
											<option value="{$i}" 
												{if $i == $admin_settings.work_order_select.default_limit_rows}selected{/if} >
												{if $i}{$i}{else}все заявки{/if}
											</option>
										{/foreach}
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Сортировка по столбцу</label>
								<div class="col-xs-7">
									<select name="work_order_select[default_sort]" class="form-control">
										{foreach $columns as $id => $name}
											<option value="{$id}" 
												{if $id == $admin_settings.work_order_select.default_sort}selected{/if} >
												{$name}
											</option>
										{/foreach}
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Направление сортировки</label>
								<div class="col-xs-7">
									<select name="work_order_select[default_sort_desc]" class="form-control">
										<option value="0" 
											{if $admin_settings.work_order_select.default_sort_desc == 0}selected{/if}>
											По возрастанию
										</option>
										<option value="1"
										{if $admin_settings.work_order_select.default_sort_desc == 1}selected{/if}>
											По убыванию
										</option>
									</select>
								</div>
							</div>
						
						</div>
					</div>
				</div>


			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="OK" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>