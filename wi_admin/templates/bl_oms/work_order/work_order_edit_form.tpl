<div class="window" id="{$win_id}" ctl="work_order_edit_form" >
	<div class="modal-dialog modal-lg">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $work_order.id}
				Редактирование заказ-наряда № {$work_order.id}
				{else}
				Новый заказ-наряд
				{/if}
				</h4>
			</div>

			<div class="modal-body form-inner">
				
				<div class="row">
				
					<form name="fm_work_order">
						<input name="work_order[id]" type="hidden" value="{$work_order.id}" />
						<input name="work_order[order_id]" type="hidden" value="{$work_order.order_id}" />
						
						<input name="__trim_input" type="hidden" value="1" />

						<input name="work_order[date_start]" type="hidden" value="{$work_order.date_start}">
						<div class="form-group col-xs-3" >						
							<label class="control-label">Дата начала работ</label>
							<div class="input-group" name="work_order_date_start" >
								<input name="date_start" type="text" class="form-control" value="" validate="non-empty">
								<span class="input-group-addon" >
									<i name="work_order_date_start_btn" class="fa fa-calendar"></i>
								</span>
							</div>
						</div>

						<div class="form-group col-xs-3" >						
							<label class="control-label">Время начала работ</label>
							<div class="input-group" name="work_order_time_start" >
								<input name="time_start" type="text" class="form-control" value="" validate="non-empty">
								<span class="input-group-addon" >
									<i name="work_order_time_start_btn" class="fa fa-clock-o"></i>
								</span>
							</div>
						</div>

												
						{if !$work_order.id} {*рассчитываем плановую длительность работ для нового заказ-наряда*}
							{foreach $order_task as $ot}
								{foreach $task as $t}
									{if $t.id == $ot.task_id}{$work_order.duration=$work_order.duration+$t.params.duration}{break}{/if}
								{/foreach}
							{/foreach}
						{/if}
						<div class="form-group col-xs-3">
							<input name="work_order[duration]" type="hidden" value="{$work_order.duration}">
							<label class="control-label">Плановая длительность работ</label>
							<div class="input-group" >
								<input name="work_order_duration_h" type="text" class="form-control" value='{($work_order.duration/3600)|string_format:"%d"}' placeholder="0">
								<span class="input-group-addon" >
									ч
								</span>
								<span class="input-group-addon" style="border: none;background-color: transparent;"></span>
								<input name="work_order_duration_m" type="text" class="form-control" value="{($work_order.duration%3600)/60}" placeholder="0">
								<span class="input-group-addon" >
									мин
								</span>
							</div>
						</div>

						<div class="form-group col-xs-3">
							<label class="control-label">Ответственный</label>
							<select name="work_order[worker_id]" class="form-control">
								<option value="0"></option>
								{foreach $worker as $w}
									<option value="{$w.id}" {if $work_order.worker_id == $w.id}selected{/if}>{$w.name}</option>
								{/foreach}

								{foreach $worker_group as $wg}
									<optgroup label="{$wg.name}">
									{foreach $wg.worker as $w}
										<option value="{$w.id}" {if $work_order.worker_id == $w.id}selected{/if}>{$w.name}</option>
									{/foreach}
									</optgroup>
								{/foreach}
							</select>
						</div>

					</form>
					
				</div>

				<div class="row" style="display: none">
					
					<div class="col-md-6 col-sm-12 form-section">
					<div class="form-section-name2">Список работ</div>
						<div class="form-group">
							<div name="component_task_table" class="col-xs-12" >
								<table class="table table-bordered">
									<thead>
									<tr><td>Наименование работ</td></tr>
									</thead>
									<tbody name="order_task_table">
									{foreach $order_task as $ot}
										<tr>
											<td order_task_id="{$ot.id}">{$ot.name} <i class="comment">{$ot.comment}</i></td>
										</tr>
									{/foreach}
									{foreach $work_order_task as $wot}
										<tr>
											<td work_order_task_id="{$wot.id}">{$wot.task.name} <i class="comment">{$wot.task.comment}</i></td>
										</tr>
									{/foreach}

									</tbody>
								</table>
							</div>
						</div>
					</div>
				</div>
				
				<hr>

				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_work_calendar" type="button" class="btn btn-primary btn-ok" value="Календарь работ" />
						</div>
						<div class="pull-right panel-std-btn">

							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
							<input name="btn_save" type="button" class="btn btn-save2" value="Записать" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
				
											
			</div>


		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>