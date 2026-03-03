<form name="fm_worker_group" class="form-horizontal">
	<input name="worker_group[id]" type="hidden" value="{$worker_group.id}" />

	<div class="catalog-page-header">
		{if $worker_group.id}
			Группа &laquo;<span name="label_worker_group_name">{$worker_group.name|escape}</span>&raquo;
		{else}
			Добавление новой группы ответственных
		{/if}
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="worker_group[name]" type="text" class="form-control" value="{$worker_group.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<textarea name="worker_group[comment]" type="text" class="form-control">{$worker_group.comment|escape}</textarea>
		</div>
	</div>

	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $worker_group.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$worker_group.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данную группу ответственных ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
