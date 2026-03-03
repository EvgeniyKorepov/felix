<div class="form-group">
	<div name="component_task_table" class="col-xs-12" >
		<table class="table table-bordered">
			{$all_task_status=0}
			{foreach $order_task as $ot}
				{if $ot.work_order_task.task_status_id == 0}{$all_task_status=1}{break}{/if}
			{/foreach}
			<thead>
			<tr><td style="width:40px;text-align: center"><input name="all_task" type="checkbox" {if !$all_task_status}disabled{/if}></td><td>Наименование работ</td><td>Статус</td><td>Заказ-наряд</td><td width="170px" style="border-right:0">Дата начала работ</td>
			<td style="border-left:0">
				<a name="del_order_task" 
				order_task_id="0" class="pull-right"
				confirm="Вы действительно хотите очистить весь список работ ?"
				><i class="fa fa-remove"></i></a>
			</td>
			</tr>
			</thead>
			<tbody name="component_task_table">
			{$task_status=[]}
			{foreach $order_task as $ot}
				{$sid= $task_status[$ot.id]-0}
				{if !$sid || $sid == 2}
					{$task_status[$ot.id]= $ot.work_order_task.task_status_id}
				{/if}
			{/foreach}
			{$order_task_id=0}
			{foreach $order_task as $ot}
				{$new_order_task=$order_task_id != $ot.id}
				<tr>
					{$sid=$task_status[$ot.id]}
					{$disabled= ($sid == 1 || $sid == 3 || $sid == 11 || $sid == 12 || $sid == 13) }
					{if $new_order_task}
					<td style="text-align: center;border-bottom:0;"><input name="order_task[]" value="{$ot.id}" type="checkbox" task_name="{$ot.task.name}" task_id="{$ot.task_id}" task_comment="{$ot.task.comment}" {if $disabled}disabled{/if} ></td>
					<td style="border-bottom:none;">{$ot.task.name} <i class="comment">{$ot.task.comment}</i></td>
					{else}
					<td style="border-bottom:none;border-top:none;"></td>
					<td style="border-bottom:none;border-top:none;"></td>
					{/if}

					<td><i class="fa fa-circle task-status-{if $ot.work_order_task.task_status_id}{$ot.work_order_task.task_status_id}{else}0{/if}"></i>{$ot.task_status.name}</td>
					<td>{if $ot.work_order_task.work_order_id}№ {$ot.work_order_task.work_order_id}{/if}</td>
					<td style="border-right:0">{$ot.work_order.date_start|date_format:$i18n.date_format.date} <sup>{$ot.work_order.date_start|date_format:$i18n.date_format.time}</sup></td>
					<td style="border-left:0"><a name="del_order_task" 
					order_task_id="{$ot.id}" class="pull-right"
					confirm="Вы действительно хотите удалить выбранную работу из списка работ ?"
					><i class="fa fa-remove"></i></a></td>
				</tr>
				{$order_task_id=$ot.id}
			{/foreach}
			</tbody>
		</table>
	</div>
	<div class="col-xs-12" >
		<a name="add_task" class="pull-left">
			<i class="fa fa-plus fa-green" style="margin-right:8px;"></i> Добавить работу
		</a>
		{$OS_CANCELLED= 3}  {* Заявка отменена *}
		{if $order.order_status_id != $OS_CANCELLED}
		<input name="btn_new_work_order" class="btn btn-ok pull-right" value="Новый заказ-наряд" type="button">
		{/if}
	</div>

</div>
