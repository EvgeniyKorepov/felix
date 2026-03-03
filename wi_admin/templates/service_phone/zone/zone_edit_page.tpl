<form name="fm_zone" class="form-horizontal" >
	<input name="zone[id]" type="hidden" value="{$zone.id}" />
	<input name="__trim_input" type="hidden" value="1"  />

	<div class="catalog-page-header">
		{if $zone.id}
			Тарифная зона &laquo;<span name="label_zone_name">{$zone.name|escape}</span>&raquo;
		{else}
			Добавление новой тарифной зоны
		{/if}
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">ID тарифной зоны</label>
		<div class="col-xs-2">
			<input name="" type="text" class="form-control" disabled value="{$zone.id}">
		</div>
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="zone[name]" type="text" class="form-control" value="{$zone.name|escape}">
		</div>
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<input name="zone[comment]" type="text" class="form-control" value="{$zone.comment|escape}">
		</div>
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">Вид услуг связи</label>
		<div class="col-xs-8">
			<select name="zone[service_type]" class="form-control">
				{foreach $service_type as $id => $st}
				<option value="{$id}" {if $zone.service_type == $id}selected{/if}>{$st.name}</option>
				{/foreach}
			</select>
		</div>
	</div>


	<hr />




	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $zone.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$zone.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данную тарифную зону ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
