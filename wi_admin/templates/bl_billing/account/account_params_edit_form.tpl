<div class="window" ctl="account_params_edit_form" style="visibility: hidden">
	<div class="modal-dialog modal-md2">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $account_params_id}
				Редактирование параметров подключения
				{else}
				Новые параметры подключения
				{/if}
				</h4>
			</div>

			<div class="modal-body">
				<div class="form-horizontal form-inner">
					<div class="row">

						<input name="account_id" type="hidden" value="{$account_id}" />
						<input name="account_params_id" type="hidden" value="{$account_params_id}" />

						<div class="col-md-12">
							<div class="form-group">
								<label class="col-md-3 col-sm-4 control-label">Тип услуги</label>
								<div class="col-md-9 col-sm-8">
									<select name="service_class_id" type="text" class="form-control" 
										{if $account_params_id}disabled{/if}>
									{foreach $service_class as $sc}
										{if $account_type.service_class[$sc.module_name] || $account_params_id}
										<option module_name="{$sc.module_name}" 
										value="{$sc.id}" 
										{if $sc.module_name == $module_name}selected{/if}>{$sc.name}
										</option>
										{/if}
									{/foreach}
									</select>
								</div>
							</div>
						</div>

					</div><!-- /form-inner -->

					<div name="account_params_container">
					{if $account_params_id}
						{include file="`$module_name`/account_params/account_params.tpl"}
					{/if}
					</div>
								
				</div><!-- /form-horizontal -->		
				
			</div><!-- /modal-body -->
		
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" {if !$account_params_id}disabled{/if}
							confirm="Вы действительно хотите удалить данные параметры подключения ?" 
							class="btn btn-link btn-delete {if !$account_params_id}disabled{/if}" value="Удалить" />
						</div>						
						
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
							<input name="btn_save" type="hidden" class="btn btn-save" value="Записать" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div><!-- /modal-footer -->

		</div><!-- /modal-content -->
	</div><!-- /modal-dialog -->
</div><!-- /modal -->