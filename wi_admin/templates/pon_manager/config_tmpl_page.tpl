<form name="fm_config_tmpl" class="form-horizontal" style="max-width:none;">
	<input name="config_tmpl[id]" type="hidden" value="{$config_tmpl.id}" />
	<input name="config_tmpl[pon_device_id]" type="hidden" value="{$config_tmpl.pon_device_id}" />
	<input name="config_tmpl[config_tmpl_type]" type="hidden" value="1" />
	
	<input name="__trim_input" type="hidden" value="1"  />

	<div class="catalog-page-header2" style="margin-left:30px;">
		{if $config_tmpl.id}
			Шаблон конфигурации ONU &laquo;<span name="label_config_tmpl_name">{$config_tmpl.name|escape}</span>&raquo;
		{else}
			Добавление нового шаблона конфигурации ONU
		{/if}
	</div>

	<div class="col-lg-6 col-md-12 ">

		<div class="form-group">
			<label class="col-xs-4 control-label">Название</label>
			<div class="col-xs-8">
				<input name="config_tmpl[name]" type="text" class="form-control" value="{$config_tmpl.name|escape}">
			</div>
		</div>
	
		<div class="form-group">
			<label class="col-xs-4 control-label">Комментарий</label>
			<div class="col-xs-8">
				<input name="config_tmpl[comment]" type="text" class="form-control" value="{$config_tmpl.comment|escape}">
			</div>
		</div>

	</div>

	<div class="col-lg-6 col-md-12 ">

		<div class="form-group">
			<div class="col-xs-8 col-xs-offset-4">
				<div class="checkbox">
					<input name="config_tmpl[f_default]" type="hidden" value="0" >
					<label><input name="config_tmpl[f_default]" type="checkbox" value="1" 
					{if $config_tmpl.f_default}checked{/if}> Выбирать шаблон "по умолчанию"</label>
				</div>
			</div>
		</div>

	</div>

	<div class="col-xs-12">

		<div class="form-group">
			<label class="col-lg-2 control-label"style="margin-bottom:10px">Шаблон конфигурации</label>
			<div class="col-lg-10">
				<textarea class="form-control" name="config_tmpl[data]" >{$config_tmpl.data|escape}</textarea>
			</div>
		</div>

	</div>


	<div style="height:30px;"></div>

	<div class="col-xs-12">		
		<div class="form-group">
			<div class="col-lg-offset-2 col-md-offset-1 col-xs-8">
				<nobr>
				{if $config_tmpl.id}
					<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
					<a name="btn_delete" class="btn-delete"
						confirm="Вы действительно хотите удалить данный шаблон конфигурации ?" >
					<i class="fa fa-remove"></i>Удалить 
					</a>
				{else}
					<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
				{/if}
				</nobr>
			</div>
		</div>
	</div>
		


</form>