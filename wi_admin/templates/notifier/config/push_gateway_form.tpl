{if !$push_gateway}{$push_gateway=[]}{/if}
<div class="window" ctl="notifier_push_gateway_form">
	<div class="modal-dialog modal-md2">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Параметры шлюза для рассылки Push уведомлений
					</h4>
				</div>
	
				<div class="modal-body form-horizontal form-inner" style="padding-bottom: 0">

					<div class="row">
						
						<div class="col-sm-12" >					
							<div class="row">
								<div class="col-md-6 col-sm-12">								
									<div class="form-group">
										<label class="col-xs-4 control-label">Название шлюза</label>
										<div class="col-xs-8">
											<input name="push_gateway[name]" type="text" class="form-control" value="{$push_gateway.name|escape}"
											validate="non-empty" >
										</div>
									</div>
								</div>
								<div class="col-md-6 col-sm-12">								
									<div class="form-group">
										<label class="col-xs-4 control-label">Описание</label>
										<div class="col-xs-8">
											<input name="push_gateway[info]" type="text" class="form-control" value="{$push_gateway.info|escape}"
											>
										</div>
									</div>
								</div>
							</div>					
						</div>

						<div class="col-sm-12">					
							<div class="row">
								<div class="col-md-6 col-sm-12">								
									<div class="form-group">
										<label class="col-xs-4 control-label">Тип шлюза</label>
										<div class="col-xs-8">
											<select name="push_gateway[type]" class="form-control">
												<option value="fcm">Firebase Cloud Messaging</option>
											</select>
										</div>
									</div>
								</div>
								<div class="col-md-6 col-sm-12">
									
								</div>
							</div>					
							<div class="row">
								<div class="col-md-12 col-sm-12">								
									<div class="form-group">
										<label class="col-xs-2 control-label"></label>
										<div class="checkbox col-xs-8">
											<label>                    	
												<input name="push_gateway[oauth2_default]" type="hidden" value="0">
												<input name="push_gateway[oauth2_default]" type="checkbox" value="1" {if $push_gateway.oauth2_default != '0'}checked{/if}>
												Параметры OAuth2 авторизации &quot;по умолчанию&quot;
											</label>
										</div>
									</div>
								</div>
							</div>					
						</div>
					</div>
						
					<div name="oauth2_custom" class="row"  style="margin-bottom: 30px;{if $push_gateway.oauth2_default!='0'}display:none{/if}" >						
						<div class="col-sm-12">
							<div class="form-group">
								<div class="catalog-page-header2" style="padding-bottom:15px;padding-left:15px;">
									Параметры OAuth2 авторизации
									<input name="btn_load_from_file" type="button" class="btn btn-link pull-right" value="Загрузить параметры OAuth2 авторизации из JSON файла">
								</div>
								
							</div>						
						</div>
						<div class="col-sm-12">
							{if !$push_gateway.fcm}{$push_gateway.fcm=[]}{/if}
							<div class="form-group">
								<label class="col-xs-2 control-label">project_id</label>
								<div class="col-xs-7">
									<input name="push_gateway[fcm][project_id]" type="text" class="form-control"
									value="{$push_gateway.fcm.project_id|escape}"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-2 control-label">client_email</label>
								<div class="col-xs-7">
									<input name="push_gateway[fcm][client_email]" type="text" class="form-control"
									value="{$push_gateway.fcm.client_email|escape}"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-2 control-label">token_uri</label>
								<div class="col-xs-7">
									<input name="push_gateway[fcm][token_uri]" type="text" class="form-control"
									value="{$push_gateway.fcm.token_uri|escape}"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-2 control-label">private_key</label>
								<div class="col-xs-7">
									<textarea rows="10" name="push_gateway[fcm][private_key]" type="text" class="form-control"
											  style='font-family: "Consolas", "Lucida Console", monospace;'
											  >{$push_gateway.fcm.private_key|escape}</textarea>
								</div>
							</div>
						</div>

					</div>
				
					<div class="row">

						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-xs-2 control-label"></label>
								<!--div class="checkbox col-xs-10">
									<label>                    	
										<input name="push_gateway[default]" type="hidden" value="0">
										<input name="push_gateway[default]" type="checkbox" value="1" {if $push_gateway.default}checked{/if}>
										Использовать как шлюз для Push-уведомлений &quot;по умолчанию&quot;
									</label>
								</div-->
							</div>
						</div>
						
						
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный шлюз для рассылки Push уведомлений ?" class="btn btn-link btn-delete" value="Удалить"  {if !$push_gateway}disabled{/if}/>
								
                            </div>
							<div class="pull-right panel-std-btn">
								<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
								<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
							</div>
						</div>
					</div>
				</div>	<!-- /modal-footer -->
	
			</form>
			<form name="fm_json" enctype="multipart/form-data" method="post">				
				<input name="json" style="display: none;" type="file" accept=".json">
			</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
