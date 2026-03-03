<form name="fm_admin_group" class="form-horizontal">
	<input name="admin_group[id]" type="hidden" value="{$admin_group.id}" />

	<div class="catalog-page-header">
		{if $admin_group.id}
			Группа &laquo;<span name="label_admin_group_name">{$admin_group.name|escape}</span>&raquo;
		{else}
			Добавление новой группы администраторов
		{/if}
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Родительская группа</label>
		<div class="col-xs-8">
			<select name="admin_group[parent_id]" class="form-control">
				<option>&nbsp;</option>
				{foreach $admin_group_ as $g}
				<option value="{$g.id}" {if $admin_group.parent_id == $g.id}selected{/if}>{$g.name|escape}</option>
				{/foreach}
			</select>
		</div>
	</div>
	<!-- &nbsp;&#10095;&nbsp; -->
	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="admin_group[name]" type="text" class="form-control" value="{$admin_group.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<textarea name="admin_group[comment]" type="text" class="form-control">{$admin_group.comment|escape}</textarea>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label"></label>
		<div class="col-xs-8">
			<div class="checkbox">
				<label>
					<input name="admin_group[hidden]" type="hidden" value="0">
					<input name="admin_group[hidden]" type="checkbox" value="1" {if $admin_group.hidden}checked{/if}>Скрытая группа
				</label>
			</div>
		</div>
	</div>

	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $admin_group.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$admin_group.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данную группу администраторов ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
