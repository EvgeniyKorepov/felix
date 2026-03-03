<form name="fm_city" class="form-horizontal" >
	<input name="city[id]" type="hidden" value="{$city.id}" />
	<input name="__trim_input" type="hidden" value="1" />

	<div class="catalog-page-header">
		{if $city.id}
			<span name="label_city_name">{$city.name|escape}</span>
		{else}
			Добавление нового города
		{/if}
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="city[name]" type="text" class="form-control" value="{$city.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<textarea name="city[comment]" type="text" class="form-control">{$city.comment}</textarea>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Область</label>
		<div class="col-xs-8">
			<input name="city[region]" type="text" class="form-control" value="{$city.region|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Район, Муниципальный округ</label>
		<div class="col-xs-8">
			<input name="city[zone]" type="text" class="form-control" value="{$city.zone|escape}">
		</div>
	</div>

	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $city.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$city.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данный город ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
	