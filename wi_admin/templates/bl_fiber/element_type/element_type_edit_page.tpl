<form name="fm_element_type" class="form-horizontal">
	<input name="element_type[id]" type="hidden" value="{$element_type.id}" />

	<div class="catalog-page-header">
		{if $element_type.id}
			Тип элемента ВОЛС &laquo;<span name="label_element_type_name">{$element_type.name|escape}</span>&raquo;
		{else}
			Добавление нового типа элемента ВОЛС
		{/if}
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Группа</label>
		<div class="col-xs-8">
			<select name="element_type[element_type_group_id]" class="form-control">
				<option>&nbsp;</option>
				{foreach $element_type_group as $g}
				<option value="{$g.id}" {if $element_type.element_type_group_id == $g.id}selected{/if}>{$g.name|escape}</option>
				{/foreach}
			</select>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="element_type[name]" type="text" class="form-control" value="{$element_type.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Обозначение</label>
		<div class="col-xs-8">
			<input name="element_type[label]" type="text" class="form-control" value="{$element_type.label|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<textarea name="element_type[comment]" type="text" class="form-control">{$element_type.comment|escape}</textarea>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Класс элемента</label>
		<div class="col-xs-8">
			<select name="element_type[element_class_id]" class="form-control">
				{foreach $element_class as $id => $ec}
				<option value="{$id}" {if $element_type.element_class_id == $id}selected{/if}>{$ec.name}</option>
				{/foreach}
			</select>
		</div>
	</div>

	<div class="catalog-section-header">Конфигурация элемента ВОЛС</div>

	<div class="row">
		<div class="col-sm-12">
			{include file="bl_fiber/element_type/element_type_table.tpl"}
		</div>		
	</div>
	
	
	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $element_type.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$element_type.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данный тип элемента ВОЛС ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
			
			<div class="pull-right">
				<a name="btn_copy" type="button" 
				copy_suffix=" (Копия)"
				confirm="Вы действительно хотите добавить копию данного типа элемента ВОЛС ?"
				class="btn btn-link {if !$element_type.id}disabled{/if}"><i class="fa fa-copy" style="margin-right: 8px"></i>Добавить копию</a>
			</div>
			
		</div>
	</div>

</form>
