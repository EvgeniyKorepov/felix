<form name="fm_inv_item_type_group" class="form-horizontal">
	<input name="inv_item_type_group[id]" type="hidden" value="{$inv_item_type_group.id}" />
	<input name="__trim_input" type="hidden" value="1" />

	<div class="catalog-page-header">
		{if $inv_item_type_group.id}
			Группа &laquo;<span name="label_inv_item_type_group_name">{$inv_item_type_group.name|escape}</span>&raquo;
		{else}
			Добавление новой группы типов ТМЦ
		{/if}
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Родительская группа</label>
		<div class="col-xs-8">
			<select name="inv_item_type_group[parent_id]" class="form-control">
				<option>&nbsp;</option>
				{foreach $inv_item_type_group_ as $g}
				<option value="{$g.id}" {if $inv_item_type_group.parent_id == $g.id}selected{/if}>{$g.name|escape}</option>
				{/foreach}
			</select>
		</div>
	</div>
	<!-- &nbsp;&#10095;&nbsp; -->
	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="inv_item_type_group[name]" type="text" class="form-control" value="{$inv_item_type_group.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<textarea name="inv_item_type_group[comment]" type="text" class="form-control">{$inv_item_type_group.comment}</textarea>
		</div>
	</div>
	
	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $inv_item_type_group.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$inv_item_type_group.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данную группу типов ТМЦ ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
