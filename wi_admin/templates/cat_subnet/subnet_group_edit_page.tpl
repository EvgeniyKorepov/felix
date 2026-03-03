<form name="fm_subnet_group" class="form-horizontal">
	<input name="subnet_group[id]" type="hidden" value="{$subnet_group.id}" />

	<div class="catalog-page-header">
		{if $subnet_group.id}
			Группа &laquo;<span name="label_subnet_group_name">{$subnet_group.name|escape}</span>&raquo;
		{else}
			Добавление новой группы подсетей
		{/if}
	</div>
	
	<div class="form-group">
		<label class="col-xs-4 control-label">ID</label>
		<div class="col-xs-2">
			<input type="text" class="form-control" value="{if $subnet_group.id}{$subnet_group.id}{/if}" disabled>
		</div>
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">Родительская группа</label>
		<div class="col-xs-8">
			<select name="subnet_group[parent_id]" class="form-control">
				<option>&nbsp;</option>
				{foreach $subnet_group_ as $g}
				<option value="{$g.id}" {if $subnet_group.parent_id == $g.id}selected{/if}>{$g.name|escape}</option>
				{/foreach}
			</select>
		</div>
	</div>
	<!-- &nbsp;&#10095;&nbsp; -->
	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="subnet_group[name]" type="text" class="form-control" value="{$subnet_group.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<textarea name="subnet_group[comment]" type="text" class="form-control">{$subnet_group.comment|escape}</textarea>
		</div>
	</div>

	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $subnet_group.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$subnet_group.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данную группу подсетей ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
