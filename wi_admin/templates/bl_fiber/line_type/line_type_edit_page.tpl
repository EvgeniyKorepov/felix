<form name="fm_line_type" class="form-horizontal">
	<input name="line_type[id]" type="hidden" value="{$line_type.id}" />

	<div class="catalog-page-header">
		{if $line_type.id}
			Тип оптического кабеля &laquo;<span name="label_line_type_name">{$line_type.name|escape}</span>&raquo;
		{else}
			Добавление нового типа оптического кабеля
		{/if}
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Группа</label>
		<div class="col-xs-8">
			<select name="line_type[line_type_group_id]" class="form-control">
				<option>&nbsp;</option>
				{foreach $line_type_group as $g}
				<option value="{$g.id}" {if $line_type.line_type_group_id == $g.id}selected{/if}>{$g.name|escape}</option>
				{/foreach}
			</select>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="line_type[name]" type="text" class="form-control" value="{$line_type.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<textarea name="line_type[comment]" type="text" class="form-control">{$line_type.comment|escape}</textarea>
		</div>
	</div>

	<div class="catalog-section-header">Структура оптического кабеля</div>
	
	<div class="row">
		<div class="col-sm-12">
			{include file="bl_fiber/line_type/line_type_table.tpl"}
		</div>		
	</div>

	
	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $line_type.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$line_type.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данный тип оптического кабеля ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
			
			<div class="pull-right">
				<a name="btn_copy" type="button" 
				copy_suffix=" (Копия)"
				confirm="Вы действительно хотите добавить копию данного типа оптического кабеля ?"
				class="btn btn-link {if !$line_type.id}disabled{/if}"><i class="fa fa-copy" style="margin-right: 8px"></i>Добавить копию</a>
			</div>

		</div>
	</div>

</form>
