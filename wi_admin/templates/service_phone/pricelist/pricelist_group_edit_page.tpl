<form name="fm_pricelist_group" class="form-horizontal">
	<input name="pricelist_group[id]" type="hidden" value="{$pricelist_group.id}" />

	<div class="catalog-page-header">
		{if $pricelist_group.id}
			Группа &laquo;<span name="label_pricelist_group_name">{$pricelist_group.name|escape}</span>&raquo;
		{else}
			Добавление новой группы таблиц тарификации
		{/if}
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Родительская группа</label>
		<div class="col-xs-8">
			<select name="pricelist_group[parent_id]" class="form-control">
				<option>&nbsp;</option>
				{foreach $pricelist_group_ as $g}
				<option value="{$g.id}" {if $pricelist_group.parent_id == $g.id}selected{/if}>{$g.name|escape}</option>
				{/foreach}
			</select>
		</div>
	</div>
	<!-- &nbsp;&#10095;&nbsp; -->
	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="pricelist_group[name]" type="text" class="form-control" value="{$pricelist_group.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<textarea name="pricelist_group[comment]" type="text" class="form-control">{$pricelist_group.comment|escape}</textarea>
		</div>
	</div>

	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $pricelist_group.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$pricelist_group.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данную группу таблиц тарификации ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
