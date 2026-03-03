<form name="fm_discount_group">
	<input name="discount_group[id]" type="hidden" value="{$discount_group.id}" />
	<input name="__trim_input" type="hidden" value="1" />

	<div class="catalog-page-header">
		{if $discount_group.id}
			Группа &laquo;<span name="label_discount_group_name">{$discount_group.name|escape}</span>&raquo;
		{else}
			Добавление новой группы скидок
		{/if}
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Родительская группа</label>
		<div class="col-xs-8">
			<select name="discount_group[parent_id]" class="form-control">
				<option>&nbsp;</option>
				{foreach $discount_group_ as $g}
				<option value="{$g.id}" {if $discount_group.parent_id == $g.id}selected{/if}>{$g.name|escape}</option>
				{/foreach}
			</select>
		</div>
	</div>
	<!-- &nbsp;&#10095;&nbsp; -->
	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="discount_group[name]" type="text" class="form-control" value="{$discount_group.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<textarea name="discount_group[comment]" type="text" class="form-control">{$discount_group.comment}</textarea>
		</div>
	</div>

	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $discount_group.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$discount_group.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данную группу скидок ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
