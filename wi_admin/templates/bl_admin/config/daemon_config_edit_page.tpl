<form name="fm_config_edit" class="form-horizontal" >
	<input name="daemon_name" type="hidden" value="{$daemon_name}">
	<input name="__trim_input" type="hidden" value="1" />

	<div class="catalog-page-header">
		{if $daemon_name}
			Конфигурация демона &laquo;<span name="label_daemon_name">{$daemon_name}</span>&raquo;
		{else}
			Добавление нового демона в конфигурацию
		{/if}
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">Имя демона</label>
		<div class="col-xs-8">
			<input name="daemon_config[name]" type="text" class="form-control" value="{$daemon_config.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<input name="daemon_config[comment]" type="text" class="form-control" value="{$daemon_config.comment|escape}">
		</div>
	</div>

	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			<nobr>
				{if $daemon_name}
					<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
					<a name="btn_delete" class="btn-delete"
						confirm="Вы действительно хотите удалить данного демона из конфигурации ?" >
					<i class="fa fa-remove"></i>Удалить 
					</a>
				{else}
					<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
				{/if}
			</nobr>
		</div>
	</div>

</form>

	