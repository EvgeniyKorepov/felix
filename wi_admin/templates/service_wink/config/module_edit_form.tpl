{if !$wink_config}{$wink_config=[]}{/if}
<div class="window" ctl="service_wink_module_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_wink_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
						{if $index}
							Редактирование параметров подключения к сервису Wink
						{else}
							Новое подключение к сервису Wink
						{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
					<div class="row">		
						<div class="col-md-11 col-sm-12">
							<div class="form-group" >
								<label class="col-xs-4 control-label">ID</label>
								<div class="col-xs-2">
									<input type="text" class="form-control" readonly
									value="{if $index}{$index-0}{/if}"
									>
								</div>
							</div>

							<div class="form-group" >
								<label class="col-xs-4 control-label">Описание подключения</label>
								<div class="col-xs-8">
									<input name="wink_config[name]" type="text" class="form-control"
									value="{$wink_config.name|escape}"
									>
								</div>
							</div>

							<div class="form-group" >
								<label class="col-xs-4 control-label">URL (API)</label>
								<div class="col-xs-8">
									<input name="wink_config[api_root]" type="text" class="form-control"
									value="{$wink_config.api_root}"
									validate="non-empty"
									>
								</div>
							</div>

							<div class="form-group" >
								<label class="col-xs-4 control-label">Логин (API)</label>
								<div class="col-xs-5">
									<input name="wink_config[api_login]" type="text" class="form-control"
									value="{$wink_config.api_login}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group" >
								<label class="col-xs-4 control-label">Пароль (API)</label>
								<div class="col-xs-5">
									<input name="wink_config[api_password]" type="password" class="form-control"
									value="{$wink_config.api_password}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group" >
								<label class="col-xs-4 control-label">Идентификатор партнера</label>
								<div class="col-xs-5">
									<input name="wink_config[partnership_id]" type="text" class="form-control"
									value="{$wink_config.partnership_id}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group" >
								<label class="col-xs-4 control-label">Идентификатор региона</label>
								<div class="col-xs-5">
									<input name="wink_config[region_id]" type="text" class="form-control"
									value="{$wink_config.region_id}"
									>
								</div>
							</div>
						</div>
					</div>
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данное подключение к сервису Wink ?" class="btn btn-link btn-delete" value="Удалить"  {if !$wink_config}disabled{/if}/>
                            </div>
							<div class="pull-right panel-std-btn">
								<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
								<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
							</div>
						</div>
					</div>
				</div>	<!-- /modal-footer -->
	
			</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
