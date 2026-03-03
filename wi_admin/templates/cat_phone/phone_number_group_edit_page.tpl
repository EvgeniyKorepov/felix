<form name="fm_phone_number_group" class="form-horizontal" style="max-width:1300px;">
	<input name="phone_number_group[id]" type="hidden" value="{$phone_number_group.id}" />

	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-page-header">
				{if $phone_number_group.id}
					Группа &laquo;<span name="label_phone_number_group_name">{$phone_number_group.name|escape}</span>&raquo;
				{else}
					Добавление новой группы телефонных номеров
				{/if}
			</div>
		</div>
	</div>
	
	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">

			<div class="form-group">
				<label class="col-xs-4 control-label">Название</label>
				<div class="col-xs-8">
					<input name="phone_number_group[name]" type="text" class="form-control" 
					value="{$phone_number_group.name|escape}">
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Комментарий</label>
				<div class="col-xs-8">
					<input name="phone_number_group[comment]" type="text" class="form-control" 
					value="{$phone_number_group.comment|escape}" >
				</div>
			</div>

		</div>
	</div>


	<div name="phone_number_table">

		{include file="cat_phone/phone_number_table.tpl"}

	</div>


	<div class="row">
		<div class="col-sm-12">

			<a name="add_phone_number" class="btn-link">
				<i class="fa fa-plus fa-green"></i>Добавить
			</a>

		</div>
	</div>


	<hr />
	
	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">
			
			<div class="form-group">
				<div class="col-xs-offset-4 col-xs-8">
					<nobr>
					{if $phone_number_group.id}
					<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
					{else}
					<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
					{/if}
		
		
					<a name="btn_delete" class="btn-delete {if !$phone_number_group.id}disabled{/if}"
						confirm="Вы действительно хотите удалить данную группу телефонных номеров ?" >
					<i class="fa fa-remove"></i>Удалить 
					</a>
					</nobr>
				</div>
			</div>
		
		</div>
	</div>

</form>
