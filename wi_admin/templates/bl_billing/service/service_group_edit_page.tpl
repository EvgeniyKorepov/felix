<form name="fm_service_group">
	<input name="service_group[id]" type="hidden" value="{$service_group.id}" />
	<input name="__trim_input" type="hidden" value="1" />

	<div class="catalog-page-header">
		{if $service_group.id}
			Группа &laquo;<span name="label_service_group_name">{$service_group.name|escape}</span>&raquo;
		{else}
			Добавление новой группы услуг
		{/if}
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Родительская группа</label>
		<div class="col-xs-8">
			<select name="service_group[parent_id]" class="form-control">
				<option>&nbsp;</option>
				{foreach $service_group_ as $g}
				<option value="{$g.id}" {if $service_group.parent_id == $g.id}selected{/if}>{$g.name|escape}</option>
				{/foreach}
			</select>
		</div>
	</div>
	<!-- &nbsp;&#10095;&nbsp; -->
	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="service_group[name]" type="text" class="form-control" value="{$service_group.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<textarea name="service_group[comment]" type="text" class="form-control">{$service_group.comment}</textarea>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label"></label>
		<div class="col-xs-8">
			<input name="service_group[tariff_service_group]" type="hidden" value="0" >
			<div class="checkbox">
				<label><input name="service_group[tariff_service_group]" type="checkbox" value="1"
				{if $service_group.tariff_service_group == 1}checked{/if}
				>Отображать группу услуг в тарифном плане</label>
			</div>
		</div>							
	</div>
	<div name="tariff_service_group" {if $service_group.tariff_service_group != 1}style="display:none"{/if}>
		<div class="form-group">
			<label class="col-xs-4 control-label">Название в тарифном плане</label>
			<div class="col-xs-8">
				<input name="service_group[tariff_service_name]" type="text" class="form-control" value="{$service_group.tariff_service_name|escape}"
				placeholder="{$service_group.name|escape}"
				>
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label"></label>
			<div class="col-xs-8">
				<input name="service_group[tariff_service_auto_add]" type="hidden" value="0" >
				<div class="checkbox">
					<label><input name="service_group[tariff_service_auto_add]" type="checkbox" value="1"
					{if $service_group.tariff_service_auto_add == 1}checked{/if}
					>Добавлять услуги в тарифный план при добавлении в группу</label>
				</div>
			</div>							
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label"></label>
			<div class="col-xs-8">
				<input name="service_group[tariff_service_auto_del]" type="hidden" value="0" >
				<div class="checkbox">
					<label><input name="service_group[tariff_service_auto_del]" type="checkbox" value="1"
					{if $service_group.tariff_service_auto_del == 1}checked{/if}
					>Удалять услуги из тарифного плана при удалении из группы</label>
				</div>
			</div>							
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Позиция в списке групп</label>
			<div class="col-xs-2">
				<input name="service_group[position]" type="text" class="form-control" value="{$service_group.position}">
			</div>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label"></label>
		<div class="col-xs-8">
			<input name="service_group[hidden]" type="hidden" value="0" >
			<div class="checkbox">
				<label><input name="service_group[hidden]" type="checkbox" value="1"
				{if $service_group.hidden == 1}checked{/if}
				>Скрытая группа услуг</label>
			</div>
		</div>							
	</div>

	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $service_group.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$service_group.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данную группу услуг ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
