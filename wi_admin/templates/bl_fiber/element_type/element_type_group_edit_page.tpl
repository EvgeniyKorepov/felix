<form name="fm_element_type_group" class="form-horizontal">
	<input name="element_type_group[id]" type="hidden" value="{$element_type_group.id}" />

	<div class="catalog-page-header">
		{if $element_type_group.id}
			Группа &laquo;<span name="label_element_type_group_name">{$element_type_group.name|escape}</span>&raquo;
		{else}
			Добавление новой группы типов элементов ВОЛС
		{/if}
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="element_type_group[name]" type="text" class="form-control" value="{$element_type_group.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<textarea name="element_type_group[comment]" type="text" class="form-control">{$element_type_group.comment|escape}</textarea>
		</div>
	</div>

	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $element_type_group.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$element_type_group.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данную группу типов элементов ВОЛС ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
