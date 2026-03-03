<form name="fm_ippool_group" class="form-horizontal">
	<input name="ippool_group[id]" type="hidden" value="{$ippool_group.id}" />

	<div class="catalog-page-header">
		{if $ippool_group.id}
			Группа &laquo;<span name="label_ippool_group_name">{$ippool_group.name|escape}</span>&raquo;
		{else}
			Добавление новой группы пулов IP-адресов
		{/if}
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">ID</label>
		<div class="col-xs-2">
			<input type="text" class="form-control" value="{if $ippool_group.id}{$ippool_group.id}{/if}" disabled>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Родительская группа</label>
		<div class="col-xs-8">
			<select name="ippool_group[parent_id]" class="form-control">
				<option>&nbsp;</option>
				{foreach $ippool_group_ as $g}
				<option value="{$g.id}" {if $ippool_group.parent_id == $g.id}selected{/if}>{$g.name|escape}</option>
				{/foreach}
			</select>
		</div>
	</div>
	<!-- &nbsp;&#10095;&nbsp; -->
	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="ippool_group[name]" type="text" class="form-control" value="{$ippool_group.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<textarea name="ippool_group[comment]" type="text" class="form-control">{$ippool_group.comment|escape}</textarea>
		</div>
	</div>

	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $ippool_group.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$ippool_group.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данную группу пулов IP-адресов ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
