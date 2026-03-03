{if !$sorm_system}{$sorm_system=[]}{/if}
<div class="window" id="{$win_id}" ctl="sorm_module_edit_form">
	<div class="modal-dialog modal-md2">
		<div class="modal-content">
			<form name="fm_sorm_system">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
						{if !$sorm_system}
							Новое подключение к ИС СОРМ-3
						{else}
							Редактирование подключения к ИС СОРМ-3
						{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">

					<ul class="nav nav-tabs" name="sorm_system_tabs">
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_common]">Общие настройки</a></li>
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_extra]">Дополнительные настройки</a></li>
					</ul>

					<div class="tab-content tab-content-frame" style="overflow: visible;">
						<div class="tab-pane" name="tab_common">								
							<div class="row form-inner-lr">
								<div class="col-md-10 col-sm-12">


									<div class="form-group" >
										<label class="col-xs-4 control-label">Название</label>
										<div class="col-xs-8">
											<input name="sorm_system[name]" class="form-control" value="{$sorm_system.name|escape}"
												   placeholder="ИС СОРМ-3"
												   >
										</div>
									</div>

									<div class="form-group" >
										<label class="col-xs-4 control-label">Тип оборудования</label>
										<div class="col-xs-8">
											<select name="sorm_system[system_type]" class="form-control">
												<option value=""></option>
												{foreach $sorm_system_type as $id => $st}
												<option value="{$id}" {if $id == $sorm_system.system_type}selected{/if} 			default_region_id="{$st.default_region_id}">{$st.name}</option>
												{/foreach}
											</select>
										</div>
									</div>

									<input name="sorm_system[upload_method]" type="hidden" value="{$sorm_system.upload_method}">

									<div class="form-group" >
										<label class="col-xs-4 control-label"></label>
										<div class="checkbox col-xs-8">
											<label>                    	
												<input name="upload_method_1" type="checkbox" value="1" {if $sorm_system.upload_method & 1}checked{/if}>
												Выгружать данные на FTP-сервер
											</label>
										</div>
									</div>

									<div upload_method="1" {if !($sorm_system.upload_method & 1)}style="display:none"{/if}>
										<div class="form-group">
											<label class="col-xs-4 control-label">IP-адрес FTP сервера</label>
											<div class="col-xs-3">
												<input name="sorm_system[hostname]" type="text" class="form-control" value="{$sorm_system.hostname}"
												validate="ip-address"
												placeholder="127.0.0.1"
												>
											</div>
											<label class="col-xs-2 control-label">порт</label>
											<div class="col-xs-3">
												<input name="sorm_system[port]" type="text" class="form-control" value="{$sorm_system.port}"
												placeholder="21"
												validate="min:1,max:65535"
												>
											</div>
										</div>

										<div class="form-group" >
											<label class="col-xs-4 control-label">Авторизация</label>
											<div class="col-xs-8">
												<select name="auth_type" class="form-control">
													<option value="" {if $sorm_system.username == ''}selected{/if}>без авторизации</option>
													<option value="login_password" {if $sorm_system.username != ''}selected{/if}>логин / пароль</option>
												</select>
											</div>
										</div>

										<div class="form-group" auth_type="login_password" {if $sorm_system.username == ''}style="display: none"{/if}>
											<label class="col-xs-4 control-label">Логин</label>
											<div class="col-xs-3">
												<input name="sorm_system[username]" type="text" class="form-control" value="{$sorm_system.username}"
												>
											</div>
											<label class="col-xs-2 control-label">Пароль</label>
											<div class="col-xs-3">
												<input name="sorm_system[password]" type="password" class="form-control" value="{$sorm_system.password}"
												>
											</div>
										</div>
										
										<div class="form-group">
											<label class="col-xs-4 control-label">Корневая директория</label>
											<div class="col-xs-8">
												<input name="sorm_system[ftp_root_dir]" type="text" class="form-control" value="{$sorm_system.ftp_root_dir}"
												placeholder="/"
												>
											</div>
										</div>

									</div>


									<div class="form-group" >
										<label class="col-xs-4 control-label"></label>
										<div class="checkbox col-xs-8">
											<label>                    	
												<input name="upload_method_2" type="checkbox" value="1" {if $sorm_system.upload_method & 2}checked{/if}>
												Выгружать данные на диск
											</label>
										</div>
									</div>

									<div upload_method="2" {if !($sorm_system.upload_method & 2)}style="display:none"{/if} >
										<div class="form-group">
											<label class="col-xs-4 control-label">Директория для выгрузки</label>
											<div class="col-xs-8">
												<input name="sorm_system[upload_dir]" type="text" class="form-control" value="{$sorm_system.upload_dir}"
												placeholder="/tmp/felix_sorm"
												>
											</div>
										</div>
									</div>


									<div class="catalog-page-header" style="padding-bottom:15px;">
										Выгружаемые данные
									</div>

									<div class="form-group">
										<input name="sorm_system[upload_mode]" type="hidden" value="{$sorm_system.upload_mode}">

										<label class="col-xs-2 control-label"></label>
										<div class="checkbox col-md-5 col-xs-10">
											<label>                    	
												<input name="upload_mode_1" type="checkbox" value="1" {if $sorm_system.upload_mode & 1}checked{/if}>
												Интернет-провайдер (ШПД, GPRS, LTE)
											</label>
										</div>
										<div class="checkbox col-md-5 col-xs-10 col-md-offset-0 col-xs-offset-2">
										<label> 
											<input name="upload_mode_2" type="checkbox" value="1" {if $sorm_system.upload_mode & 2}checked{/if}>Голосовая связь (ТфОП, VoIP)
										</label>
										</div>
									</div>				

									<div class="catalog-page-header" style="padding-bottom:15px;">
										Автоматическая выгрузка данных
									</div>

									<input name="sorm_system[data_upload_time]" type="hidden" value="{$sorm_system.data_upload_time}">
									<input name="sorm_system[cdr_upload_period]" type="hidden" value="{$sorm_system.cdr_upload_period}">
									<input name="sorm_system[auto_upload]" type="hidden" value="0">

									<div class="form-group" >
										<label class="col-xs-4 control-label"></label>
										<div class="checkbox col-xs-8">
											<label>                    	
												<input name="sorm_system[auto_upload]" type="checkbox" value="1" {if $sorm_system.auto_upload != '0'}checked{/if}>
												Выгружать данные в автоматическом режиме
											</label>
										</div>
									</div>
									
									<div auto_upload {if $sorm_system.auto_upload == '0'}style="display:none"{/if} >
									
										<div class="form-group">
											<label class="col-xs-4 control-label">Время ежедневной выгрузки</label>
											<div class="col-xs-3">
												<div class="input-group">
													<input name="data_upload_time" type="text" class="form-control" value="" validate="non-empty">
													<span class="input-group-addon" >
														<i name="data_upload_time_btn" class="fa fa-clock-o"></i>
													</span>
												</div>
											</div>
										</div>

										<div class="form-group">
											<label class="col-xs-4 control-label">Периодичность выгрузки CDR (мин)</label>
											<div class="col-xs-3">
												<input name="cdr_upload_period" type="text" class="form-control" value="{if $sorm_system.cdr_upload_period}{$sorm_system.cdr_upload_period/60}{/if}"
													   placeholder="10"
													   validate="positive"
												>
											</div>
										</div>
										
									</div>


								</div>
							</div>
						</div>
						<div class="tab-pane" name="tab_extra">								
							<div class="row form-inner-lr">
									<div class="form-group" >
										<label class="col-xs-4 control-label">Идентификатор оператора связи или филиала</label>
										<div class="col-xs-4">
											<input name="sorm_system[region_id]" class="form-control" placeholder=""
												   value="{$sorm_system.region_id}"
												   >
										</div>
									</div>
									<div class="form-group" >
										<label class="col-xs-4 control-label">Выгружаемые группы абонентов</label>
										<div class="col-xs-8">
											{$cg=[]}
											{if $sorm_system.customer_group}
											{foreach $sorm_system.customer_group as $id}{$cg[$id-0]=1}{/foreach}
											{/if}
											<select name="sorm_system[customer_group]" multiple="multiple" class="form-control multiselect"
													data-placeholder="Все группы абонентов"
													>
												<option value="0" {if $cg[0]}selected{/if}>Без группы</option>
												{foreach $customer_group as $g}
												<option value="{$g.id}" {if $cg[$g.id]}selected{/if}>{$g.name|escape}</option>
												{/foreach}
											</select>
										</div>
									</div>
									<div class="form-group" >
										<label class="col-xs-4 control-label">Диапазоны IP-адресов выгружаемых абонентов</label>
										<div class="col-xs-8">
											<textarea name="sorm_system[upload_ip_ranges]" class="form-control" placeholder="Все IP-адреса" validate="ip-ranges">{$sorm_system.upload_ip_ranges|escape}</textarea>
										</div>
									</div>
									<div class="form-group" >
										<label class="col-xs-4 control-label">Режим выгрузки справочника услуг (ДВО)</label>
										<div class="col-xs-4">
											<select name="sorm_system[supplementary_service_mode]" class="form-control">
												<option value="0" {if $sorm_system.supplementary_service_mode == 0}selected{/if}
												>Выгружать названия услуг</option>
												<option value="1" {if $sorm_system.supplementary_service_mode == 1}selected{/if}
												>Выгружать названия классов услуг</option>
											</select>
										</div>
									</div>
									<div class="form-group" >
										<label class="col-xs-4 control-label">Префикс к имени выгружаемых файлов</label>
										<div class="col-xs-4">
											<input name="sorm_system[filename_prefix]" class="form-control" placeholder="не добавлять"
												   value="{$sorm_system.filename_prefix}"
												   >
										</div>
									</div>


							</div>
						</div>
					</div>
				</div>
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данное подключение к ИС СОРМ-3 ?" class="btn btn-link btn-delete" value="Удалить"  {if !$sorm_system}disabled{/if}/>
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
