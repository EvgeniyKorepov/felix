<form name="fm_street" class="form-horizontal" >
	<input name="street[id]" type="hidden" value="{$street.id}" />
	<input name="__trim_input" type="hidden" value="1" />

	<div class="catalog-page-header">
		{if $street.id}
			{if $street.city.name}<span name="label_city_name">{$street.city.name|escape}</span>{/if}{if $street.name != ''
			}, <span name="label_street_name">{$street.name|escape}</span>{/if}

		{else}
			Добавление новой улицы
		{/if}
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Город</label>
		<div class="col-xs-8">
			<select name="street[city_id]" class="form-control">
				{foreach $city as $c}
				<option value="{$c.id}" {if $street.city_id == $c.id}selected{/if}>{$c.name}{if $c.comment} ({$c.comment}){/if}</option>
				{/foreach}
			</select>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="street[name]" type="text" class="form-control" value="{$street.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<textarea name="street[comment]" type="text" class="form-control">{$street.comment}</textarea>
		</div>
	</div>

	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $street.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$street.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данную улицу ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>



</form>
	