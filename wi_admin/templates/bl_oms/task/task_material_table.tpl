{include file='common/i18n/i18n.tpl'}

<div class="row">
	<div class="col-sm-12">
		<div class="catalog-section-header">
			Список учитываемых расходных материалов
		</div>
	</div>
</div>

<div class="row">
	<div class="col-xs-12">
	{if $task_material}
		<table class="table table-frame">
			<thead>
			<tr>
				<td >Название</td>
				<td style="width:1px">
				<a name="del_task_material" 
						task_id="{$task.id}" task_material_id="0" class="pull-right"
						confirm="Вы действительно хотите очистить весь список типов расходных материалов ?"
						><i class="fa fa-remove"></i></a>
				</td>
			</tr>
			</thead>
			<tbody name="material_table_container">
				{foreach $task_material as $tm}
					<tr>
						<td>{$tm.material.name} <i class="comment">{$tm.material.comment}</i></td>
						<td><a name="del_task_material" 
						task_id="{$task.id}" task_material_id="{$tm.id}" class="pull-right"
						confirm="Вы действительно хотите удалить выбранный тип расходных материалов из списка ?"
						><i class="fa fa-remove"></i></a></td>
					</tr>
				{/foreach}
			</tbody>
		</table>
	{/if}
	</div>
</div>
