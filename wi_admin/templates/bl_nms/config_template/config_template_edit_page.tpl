<form name="fm_config_template" class="form-horizontal" style="max-width:1400px" >
	<input name="config_template[id]" type="hidden" value="{$config_template.id}" />
	<input name="__trim_input" type="hidden" value="1"  />

	<div class="catalog-page-header">
		{if $config_template.id}
			Шаблон конфигурации оборудования &laquo;<span name="label_config_template_name">{$config_template.name|escape}</span>&raquo;
		{else}
			Добавление нового шаблона конфигурации оборудования
		{/if}
	</div>

	<div class="row">
		<div class="col-md-12 col-lg-6">

			<div class="form-group">
				<label class="col-xs-4 control-label">Группа</label>
				<div class="col-xs-8">
					<select name="config_template[config_template_group_id]" class="form-control">
						<option></option>
						{foreach $config_template_group as $g}
						<option value="{$g.id}" {if $config_template.config_template_group_id == $g.id}selected{/if}>{$g.name|escape}</option>
						{/foreach}
					</select>
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Название</label>
				<div class="col-xs-8">
					<input name="config_template[name]" type="text" class="form-control" value="{$config_template.name|escape}">
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Комментарий</label>
				<div class="col-xs-8">
					<input name="config_template[comment]" type="text" class="form-control" value="{$config_template.comment|escape}">
				</div>
			</div>

		</div>
	</div>
	<div class="row">
		<div class="col-md-12 col-lg-6">
			<hr />

			<div class="form-group">
				<div class="col-xs-offset-4 col-xs-8">
					{if $config_template.id}
					<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
					{else}
					<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
					{/if}


					<a name="btn_delete" class="btn-delete {if !$config_template.id}disabled{/if}"
						confirm="Вы действительно хотите удалить данный тип ТМЦ ?" >
					<i class="fa fa-remove"></i>Удалить 
					</a>
				</div>
			</div>

		</div>
	</div>

</form>
	