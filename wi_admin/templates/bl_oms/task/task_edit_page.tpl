<form name="fm_task" class="form-horizontal">
	<input name="task[id]" type="hidden" value="{$task.id}" />

	<div class="catalog-page-header">
		{if $task.id}
			Тип работ &laquo;<span name="label_task_name">{$task.name|escape}</span>&raquo;
		{else}
			Добавление нового типа работ
		{/if}
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Группа</label>
		<div class="col-xs-8">
			<select name="task[task_group_id]" class="form-control">
				<option>&nbsp;</option>
				{foreach $task_group as $g}
				<option value="{$g.id}" {if $task.task_group_id == $g.id}selected{/if}>{$g.name|escape}</option>
				{/foreach}
			</select>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="task[name]" type="text" class="form-control" value="{$task.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<textarea name="task[comment]" type="text" class="form-control">{$task.comment|escape}</textarea>
		</div>
	</div>
	<div class="form-group">
		<input name="task[params][duration]" type="hidden" value="{$task.params.duration}">
		<label class="col-xs-4 control-label">Плановая длительность работ</label>
		<div class="col-lg-4 col-xs-4">
			<div class="input-group" >
				<input name="task_duration_h" type="text" class="form-control" value='{($task.params.duration/3600)|string_format:"%d"}' placeholder="0">
				<span class="input-group-addon" >
					ч
				</span>
			</div>
		</div>
		<div class="col-lg-4 col-xs-4">
			<div class="input-group" >
				<input name="task_duration_m" type="text" class="form-control" value="{($task.params.duration%3600)/60}" placeholder="0">
				<span class="input-group-addon" >
					мин
				</span>
			</div>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Позиция в списке работ</label>
		<div class="col-xs-4">
			<input name="task[position]" type="text" class="form-control" value="{$task.position}" validate="integer" placeholder="0">
		</div>
	</div>

	<div name="order_type_task" style="padding-top:30px;">

		{include file="bl_oms/task/task_material_table.tpl"}

	</div>

	<div class="row">
		<div class="col-sm-12">

			<a name="add_task_material" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить расходные материалы</a>

		</div>
	</div>

	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $task.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$task.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данный тип работ ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
