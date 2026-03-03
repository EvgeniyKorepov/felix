<form name="fm_tariff_group" class="form-horizontal">
	<input name="tariff_group[id]" type="hidden" value="{$tariff_group.id}" />

	<div class="catalog-page-header">
		{if $tariff_group.id}
			Группа &laquo;<span name="label_tariff_group_name">{$tariff_group.name|escape}</span>&raquo;
		{else}
			Добавление новой группы тарифных планов
		{/if}
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Родительская группа</label>
		<div class="col-xs-8">
			<select name="tariff_group[parent_id]" class="form-control">
				<option>&nbsp;</option>
				{foreach $tariff_group_ as $g}
				<option value="{$g.id}" {if $tariff_group.parent_id == $g.id}selected{/if}>{$g.name|escape}</option>
				{/foreach}
			</select>
		</div>
	</div>
	<!-- &nbsp;&#10095;&nbsp; -->
	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="tariff_group[name]" type="text" class="form-control" value="{$tariff_group.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<textarea name="tariff_group[comment]" type="text" class="form-control">{$tariff_group.comment|escape}</textarea>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label"></label>
		<div class="col-xs-8">
			<input name="tariff_group[hidden]" type="hidden" value="0" >
			<div class="checkbox">
				<label><input name="tariff_group[hidden]" type="checkbox" value="1"
				{if $tariff_group.hidden == 1}checked{/if}
				>Скрытая группа тарифов</label>
			</div>
		</div>							
	</div>


	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $tariff_group.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$tariff_group.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данную группу тарифных планов ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
