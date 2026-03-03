<div class="window" ctl="sorm_registry_edit_form">

	<div class="modal-dialog modal-md2">
		<div class="modal-content">
		<form name="fm_registry_edit" enctype="multipart/form-data" >
			<input name="__trim_input" type="hidden" value="1" />

			<input name="registry[id]" type="hidden" value="{$registry.id}" >
			<input name="registry[registry_id]" type="hidden" value="{$registry.registry_id}" >
			<input name="registry[system_id]" type="hidden" value="{$registry.system_id}" >

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $registry.id}
				Редатирование записи справочника &laquo;{$registry_settings.name}&raquo;
				{else}
				Добавление новой записи в справочник &laquo;{$registry_settings.name}&raquo;
				{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal">				
				<div class="row form-inner-lrt">
					<div class="col-sm-12">

						{foreach $registry_settings.fields as $f}
						<div class="form-group">
							<label class="col-xs-2 control-label">{$f.name}{if $f.required}<span style="color: red">*</span>{/if}</label>
							<div class="col-xs-3">
								<input class="form-control" type="text" 
									   name="registry[data][]" 
									   value="{$registry.data[$f@index]|escape}"
									   {if $f.required}validate="non-empty"{/if}>
            				</div>
							<div class="col-xs-6">
								<i class="comment">{$f.descr}</i>
							</div>
						</div>
						{/foreach}
						{if $registry_settings.metafields}
							{foreach $registry_settings.metafields as $f}
							<div class="form-group">
								<div class="col-xs-2"></div>
								<div class="col-xs-10"><i class="comment" style="margin-left:0;margin-bottom:5px;">{$f.descr}</i></div>
								
								<label class="col-xs-2 control-label">{$f.name}<span style="color: blue">*{if $f.required}<span style="color: red">*</span>{/if}</label>
								<div class="col-xs-10">
									<input class="form-control" type="text" 
										   name="registry[metadata][]" 
										   value="{$registry.metadata[$f@index]|escape}"
										   {if $f.required}validate="non-empty"{/if}>
								</div>
							</div>
							{/foreach}
						{/if}
					</div>
					<div class="col-sm-12" style="padding:15px;">
						<span style="color: red">*</span> - поле обязательно к заполнению
						{if $registry_settings.metafields}
							<span style="color: blue; padding-left: 20px;">*</span> - метаданные
						{/if}
					</div>
				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						{if $registry.id}
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данную запись из справочника ?" class="btn btn-link btn-delete" value="Удалить" />
						</div>
						{/if}
						<div class="pull-right">
							{if !$registry.id}
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="Добавить" />
							{else}
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="OK" />
							{/if}
							<input name="btn_close" type="button" class="btn btn-close" value="Отмена" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
