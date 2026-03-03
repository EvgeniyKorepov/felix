<form name="fm_inv_store" class="form-horizontal" >
	<input name="inv_store[id]" type="hidden" value="{$inv_store.id}" />
	<input name="__trim_input" type="hidden" value="1"  />

	<div class="catalog-page-header">
		{if $inv_store.id}
			Склад &laquo;<span name="label_inv_store_name">{$inv_store.name|escape}</span>&raquo;
		{else}
			Добавление нового склада
		{/if}
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="inv_store[name]" type="text" class="form-control" value="{$inv_store.name|escape}">
		</div>
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<input name="inv_store[comment]" type="text" class="form-control" value="{$inv_store.comment|escape}">
		</div>
	</div>

	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $inv_store.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$inv_store.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данный склад ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
	