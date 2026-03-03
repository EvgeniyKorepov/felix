
{assign var=column value=$admin_settings.message_history.column}

{assign var=columns
value=[
	'message.id' => 'ID уведомления',
	'message.date_add' => 'Дата создания',
	'message.date_send' => 'Дата отправки',
	'message.date_del' => 'Дата удаления',
	'message.delivery' => 'Тип доставки',
	'message.gateway' => 'Шлюз',
	'message.num' => 'Номер',	
	'message.message_type' => 'Тип уведомления',
	'message.customer.name' => 'Абонент',
	'message.message' => 'Текст уведомления',
	'message.initiator' => 'Инициатор',
	'message.send_status' => 'Статус'
]}

<div class="window" ctl="message_history_settings_form">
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
								<div class="panel panel-default form-control" style="height:auto;">
									<div class="panel-body">
										{foreach $columns as $id => $name}
											<div class="checkbox">
												<label>
													<input name="message_history[column][{$id}]" 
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
								<label class="col-xs-4 control-label">Записей на странице</label>
								<div class="col-xs-7">
									<select name="message_history[default_limit_rows]" class="form-control">
										{foreach array(10,20,100,200,500) as $i}
											<option value="{$i}" 
												{if $i == $admin_settings.message_history.default_limit_rows}selected{/if} >
												{if $i}{$i}{else}все записи{/if}
											</option>
										{/foreach}
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Сортировка по столбцу</label>
								<div class="col-xs-7">
									<select name="message_history[default_sort]" class="form-control">
										{foreach $columns as $id => $name}
											<option value="{$id}" 
												{if $id == $admin_settings.message_history.default_sort}selected{/if} >
												{$name}
											</option>
										{/foreach}
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Направление сортировки</label>
								<div class="col-xs-7">
									<select name="message_history[default_sort_desc]" class="form-control">
										<option value="0" 
											{if $admin_settings.message_history.default_sort_desc == 0}selected{/if}>
											По возрастанию
										</option>
										<option value="1"
										{if $admin_settings.message_history.default_sort_desc == 1}selected{/if}>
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