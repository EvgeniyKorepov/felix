<form name="fm_material" class="form-horizontal">
	<input name="material[id]" type="hidden" value="{$material.id}" />

	<div class="catalog-page-header">
		{if $material.id}
			Тип расходных материалов &laquo;<span name="label_material_name">{$material.name|escape}</span>&raquo;
		{else}
			Добавление нового типа расходных материалов
		{/if}
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Группа</label>
		<div class="col-xs-8">
			<select name="material[material_group_id]" class="form-control">
				<option>&nbsp;</option>
				{foreach $material_group as $g}
				<option value="{$g.id}" {if $material.material_group_id == $g.id}selected{/if}>{$g.name|escape}</option>
				{/foreach}
			</select>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="material[name]" type="text" class="form-control" value="{$material.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<textarea name="material[comment]" type="text" class="form-control">{$material.comment|escape}</textarea>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Единица измерения</label>
		<div class="col-xs-4">
			<input name="material[unit]" type="text" class="form-control" value="{$material.unit}">
		</div>
	</div>


	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $material.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$material.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данный тип расходных материалов ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
