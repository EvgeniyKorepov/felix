{include file='common/i18n/i18n.tpl'}

<div class="row">
	<div class="col-sm-12">
		<div class="catalog-section-header">
			Список работ включенных в заявку &laquo;по умолчанию&raquo;
		</div>
	</div>
</div>

<div class="row">
	<div class="col-xs-12">
	{if $order_type_task}
		<table class="table table-frame">
			<thead>
			<tr>
				<!--td style="width:20px"></td>
				<td style="width:20px"></td-->
				<td >Название</td>
				<td style="width:1px">
				<a name="del_order_type_task" 
						order_type_id="{$order_type.id}" order_type_task_id="0" class="pull-right"
						confirm="Вы действительно хотите очистить весь список работ ?"
						><i class="fa fa-remove"></i></a>
				</td>
			</tr>
			</thead>
			<tbody name="task_table_container">
				{foreach $order_type_task as $ott}
					<tr>
						<!--td><a move_up><i class="fa fa-caret-up"></i></a></td>
						<td><a move_down><i class="fa fa-caret-down"></i></a></td-->
						<td>{$ott.task.name} <i class="comment">{$ott.task.comment}</i></td>
						<td><a name="del_order_type_task" 
						order_type_id="{$order_type.id}" order_type_task_id="{$ott.id}" class="pull-right"
						confirm="Вы действительно хотите удалить выбранную работу из списка работ ?"
						><i class="fa fa-remove"></i></a></td>
					</tr>
				{/foreach}
			</tbody>
		</table>
	{/if}
	</div>
</div>
