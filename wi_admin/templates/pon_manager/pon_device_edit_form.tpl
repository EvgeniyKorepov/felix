<div id="{$win_id}" class="window" ctl="pon_device_edit_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">


<form name="fm_pon_device_edit_form" autocomplete="off">
	<input name="pon_device[id]" type="hidden" value="{$pon_device.id}" />


			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $pon_device.id}
				Редактирование оборудования PON
				{else}
				Новое оборудование PON
				{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row form-inner">
					<div class="col-md-12 col-sm-12">
						<div class="form-group">
							<label class="col-xs-4 control-label">Модель оборудования</label>
							<div class="col-xs-8">
								<select name="pon_device[pon_device_model_id]" class="form-control">
									<option value="0"></option>
									{foreach $pon_device_model as $id => $m}
										{$selected= $pon_device.pon_device_model_id == $id}
										<option value="{$id}" {if $selected}selected{/if}>{$m.name}</option>
									{/foreach}
								</select>
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-4 control-label">Название</label>
							<div class="col-xs-8">
								<input name="pon_device[name]" type="text" class="form-control" value="{$pon_device.name|escape}" >
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-4 control-label">Комментарий</label>
							<div class="col-xs-8">
								<input name="pon_device[comment]" type="text" class="form-control" value="{$pon_device.comment|escape}" >
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-4 control-label">Внешний URL</label>
							<div class="col-xs-8">
								<input name="pon_device[url]" type="text" class="form-control" value="{$pon_device.url|escape}" >
							</div>
						</div>

						<div class="form-section-name2">Параметры подключения к оборудованию</div>

						<div class="form-group">
							<label class="col-xs-4 control-label">IP-адрес</label>
							<div class="col-xs-8">
								<input name="pon_device[ip]" type="text" class="form-control" value="{$pon_device.ip}" >
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-4 control-label">Протокол</label>
							<div class="col-xs-8">
								<select name="pon_device[protocol]" class="form-control">
									<option value="1" {if $pon_device.protocol == 1}selected{/if}>SSH</option>
									<option value="2" {if $pon_device.protocol == 2}selected{/if}>Telnet</option>
								</select>
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-4 control-label">Номер порта</label>
							<div class="col-xs-8">
								<!-- disables autocomplete --><input type="password" style="display:none">
								<input name="pon_device[port]" type="text" class="form-control" value="{if $pon_device.port}{$pon_device.port}{/if}"
									   placeholder="{if $pon_device.protocol == 2}23{else}22{/if}">
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-4 control-label">Логин</label>
							<div class="col-xs-8">
								<!-- disables autocomplete --><input type="password" style="display:none">
								<input name="pon_device[login]" type="text" class="form-control" value="{$pon_device.login}" >
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-4 control-label">Пароль</label>
							<div class="col-xs-8">
								<!-- disables autocomplete --><input type="password" style="display:none">
								<input name="pon_device[password]" type="password" class="form-control" value="{$pon_device.password}" autocomplete="off">
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-4 control-label"></label>
							<div class="checkbox col-xs-8">
								<label>                    	
									<input name="pon_device[snmp_profile][use_snmp_for_card]" type="hidden" value="0" >
									<input name="pon_device[snmp_profile][use_snmp_for_card]" type="checkbox" value="1" 
										   {if $pon_device.snmp_profile.use_snmp_for_card}checked{/if} >
									Использовать SNMP для получения карточки ONU
								</label>
							</div>
						</div>			
						
						<div class="form-group">
							<label class="col-xs-4 control-label"></label>
							<div class="checkbox col-xs-8">
								<label>                    	
									<input name="pon_device[snmp_profile][use_snmp]" type="hidden" value="0" >
									<input name="pon_device[snmp_profile][use_snmp]" type="checkbox" value="1" 
										   {if $pon_device.snmp_profile.use_snmp}checked{/if} >
									Использовать SNMP для получения списка ONU
								</label>
							</div>
						</div>			
						
						<div name="snmp_profile" {if !$pon_device.snmp_profile.use_snmp}style="display: none"{/if}>

							{$snmp_profile= $pon_device.snmp_profile}
							
							<div class="form-group">
								<label class="col-xs-4 control-label">Версия SNMP</label>
								<div class="col-xs-4">
									<select name="pon_device[snmp_profile][snmp_version]" class="form-control" >
											<option value="0">-</option>
										{foreach $snmp_version as $id => $name}
											<option value="{$id}" {if $snmp_profile.snmp_version == $id}selected{/if}>{$name}</option>
										{/foreach}
									</select>
								</div>
							</div>
							
							{$v=$snmp_profile.snmp_version}

							<div class="form-group" snmp="1,2,3" {if !$v|in_array:[1,2,3]}style="display:none"{/if} >
								<label class="col-xs-4 control-label">Порт</label>
								<div class="col-xs-4">
									<input name="pon_device[snmp_profile][port]" type="text" class="form-control" value="{$snmp_profile.port}" placeholder="161"
									validate="integer,max-value:65535,min-value:1"
									>
								</div>
							</div>

							<div class="form-group" snmp="1,2" {if !$v|in_array:[1,2]}style="display:none"{/if}>
								<label class="col-xs-4 control-label">Community</label>
								<div class="col-xs-4">
									<input name="pon_device[snmp_profile][community]" type="text" class="form-control" value="{$snmp_profile.community}" placeholder="public">
								</div>
							</div>

							<div snmp="3" {if !$v|in_array:[3]}style="display:none"{/if}>

								<div class="form-group" >
									<label class="col-xs-4 control-label">User Name</label>
									<div class="col-xs-4">
										<input name="pon_device[snmp_profile][user_name]" type="text" class="form-control" value="{$snmp_profile.user_name}" placeholder="public">
									</div>
								</div>

								<div class="form-group" snmp="3" >
									<label class="col-xs-4 control-label">Схема безопасности</label>
									<div class="col-xs-4">
										<select name="pon_device[snmp_profile][security]" class="form-control" >
												<option></option>
										</select>
									</div>
								</div>

							</div>

							<div class="form-group" style="height: 30px"></div>

							<div class="form-group" snmp="1,2,3" {if !$v|in_array:[1,2,3]}style="display:none"{/if} >
								<label class="col-xs-4 control-label">Таймаут [мс]</label>
								<div class="col-xs-4">
									<input name="pon_device[snmp_profile][timeout]" type="text" class="form-control" value="{$snmp_profile.timeout}" placeholder="3000"
									validate="integer,positive"
									>
								</div>
							</div>

							<div class="form-group" snmp="1,2,3" {if !$v|in_array:[1,2,3]}style="display:none"{/if} >
								<label class="col-xs-4 control-label">Число попыток</label>
								<div class="col-xs-4">
									<input name="pon_device[snmp_profile][retries]" type="text" class="form-control" value="{$snmp_profile.retries}" placeholder="3"
									validate="integer,positive"
									>
								</div>
							</div>
						
						</div>
						
						
						<div class="form-section-name2">Автоматическое конфигурирование ONU</div>

						<input name="pon_device[autoconfig]" type="hidden" value="{$pon_device.autoconfig}" >
						
						<div class="form-group">
							<label class="col-xs-1 control-label"></label>
							<div class="checkbox col-xs-11">
								<label>                    	
									<input name="_pon_device[autoconfig][1]" type="checkbox" value="1" 
										   {if $pon_device.autoconfig & 1}checked{/if} >
									Добавлять конфигурацию для новых ONU <i class="comment">(из шаблона "по умолчанию")</i>
								</label>
							</div>
						</div>	
						
						<div class="form-group">
							<label class="col-xs-2 control-label"></label>
							<div class="checkbox col-xs-10">
								<label>                    	
									<input name="_pon_device[autoconfig][2]" type="checkbox" value="2" 
										   {if $pon_device.autoconfig & 2 && $pon_device.autoconfig & 1}checked{/if} 
										   {if !($pon_device.autoconfig & 1)}disabled{/if}
									>
									Не добавлять конфигурацию если ONU уже зарегистрирована
								</label>
							</div>
						</div>
						
						<div class="form-group">
							<label class="col-xs-2 control-label"></label>
							<div class="checkbox col-xs-10">
								<label>                    	
									<input name="_pon_device[autoconfig][3]" type="checkbox" value="4" 
										   {if $pon_device.autoconfig & 4 && $pon_device.autoconfig & 1}checked{/if} 
										   {if !($pon_device.autoconfig & 1)}disabled{/if}
										   >
									Добавлять ONU только если найден соответствующий абонент
								</label>
							</div>
						</div>			
						
						
					</div>
				</div>
			</div>	<!-- /modal-body -->
				
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<a name="btn_delete" class="btn btn-link btn-delete"  style="margin-left:0"
								confirm="Вы действительно хотите удалить данное PON оборудование ?" >
							<i class="fa fa-remove"></i>Удалить 
							</a>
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