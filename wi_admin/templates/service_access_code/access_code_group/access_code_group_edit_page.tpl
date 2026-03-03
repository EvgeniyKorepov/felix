{include file="common/i18n/i18n.tpl"}

<form name="fm_access_code_group" class="form-horizontal" style="max-width: 1000px;" >
	<input name="access_code_group[id]" type="hidden" value="{$access_code_group.id}" />
	<input name="__trim_input" type="hidden" value="1"  />

	<div class="catalog-page-header">
		{if $access_code_group.id}
			Группа кодов доступа &laquo;<span name="label_access_code_group_name">{$access_code_group.name|escape}</span>&raquo;
		{else}
			Добавление новой группы кодов доступа
		{/if}
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="access_code_group[name]" type="text" class="form-control" value="{$access_code_group.name|escape}">
		</div>
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<input name="access_code_group[comment]" type="text" class="form-control" value="{$access_code_group.comment|escape}">
		</div>
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">Всего кодов доступа</label>
		<div class="col-xs-2">
			<input type="text" class="form-control" value="{$access_code_stat.total.count-0}" readonly>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Доступно кодов доступа</label>
		<div class="col-xs-2">
			<input type="text" class="form-control" value="{$access_code_stat.total.count-$access_code_stat.total.issued}" readonly>
		</div>
	</div>

	<div class="catalog-section-header">Наборы кодов доступа</div>
	
	<table class="table table-frame table-hover" >
		<thead>
		<tr>
			<td style="width:350px">Описание</td>
			<td>Дата добавления</td>
			<td>Всего кодов</td>
			<td>Доступно кодов</td>
			<td>Блокировка</td>
			<td width="1px"></td>
		</tr>
		</thead>
		<tbody name="settings_table_container">
			{foreach $access_code_set as $s}
			<tr>
				<td>
					{$s.comment|escape}
				</td>
				<td>{$s.date_add|date_format:$i18n.date_format.date}
						<sup>{$s.date_add|date_format:$i18n.date_format.time}</sup></td>
				<td>{$access_code_stat.set[$s.id].count-0}</td>
				<td>{$access_code_stat.set[$s.id].count-$access_code_stat.set[$s.id].issued}</td>
				<td>{if $s.block}Да{else}-{/if}</td>
				<td><a name="edit_access_code_set" class="btn-link" access_code_set_id="{$s.id}"><i class="fa fa-pencil"></i></a></td>
			</tr>
			{/foreach}
		</tbody>
	</table>
	
	
	<a name="add_access_code_set" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить набор кодов доступа</a>

	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $access_code_group.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$access_code_group.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данную группу кодов доступа ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>
	

</form>
	