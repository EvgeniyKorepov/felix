<form name="fm_customer_group" class="form-horizontal" >
	<input name="customer_group[id]" type="hidden" value="{$customer_group.id}" />
	<input name="__trim_input" type="hidden" value="1"  />

	<div class="catalog-page-header">
		{if $customer_group.id}
			Группа абонентов &laquo;<span name="label_customer_group_name">{$customer_group.name|escape}</span>&raquo;
		{else}
			Добавление новой группы абонентов
		{/if}
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="customer_group[name]" type="text" class="form-control" value="{$customer_group.name|escape}">
		</div>
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<input name="customer_group[comment]" type="text" class="form-control" value="{$customer_group.comment|escape}">
		</div>
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">Тип</label>
		<div class="col-xs-8">
			<select name="customer_group[extra_group]" class="form-control">
				<option value="0" {if !$customer_group.extra_group}selected{/if}>Основная группа</option>
				<option value="1" {if $customer_group.extra_group}selected{/if}>Дополнительная группа</option>
			</select>
		</div>
	</div>
	
	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $customer_group.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$customer_group.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данную группу абонентов ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
	