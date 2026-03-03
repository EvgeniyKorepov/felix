{if !$pbx}{$pbx=[]}{/if}
<div class="window" ctl="call_center_module_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Редактирование параметров коннектора к АТС колл-центра
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">
							<div class="form-group">
                            	{assign var="listen" value=":"|explode:$pbx.listen}
								<label class="col-xs-4 control-label">IP-адрес</label>
								<div class="col-xs-4">
									<input name="pbx_ip" type="text" class="form-control" value="{if $listen[0]}{$listen[0]}{else}0.0.0.0{/if}"
									validate="non-empty,ip-address"
									>
								</div>
								<label class="col-xs-1 control-label">порт</label>
								<div class="col-xs-3">
									<input name="pbx_port" type="text" class="form-control" value="{$listen[1]}"
									placeholder="8100"
                                    validate="min:1,max:65535"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Описание</label>
								<div class="col-xs-8">
									<input name="pbx[info]" type="text" class="form-control" value="{$pbx.info|escape}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Протокол</label>
								<div class="col-xs-8">
									<select name="pbx[protocol]" class="form-control">
                                    	<option value="http" {if $pbx.protocol == 'http'}selected{/if}>HTTP</option>
                                        <option value="https" {if $pbx.protocol == 'https'}selected{/if}>HTTPS</option>
                                    </select>
								</div>
							</div>
							{if $pbx.protocol != 'https'}{$disabled= 1}{/if}
							<div class="form-group" style="{if $disabled}display:none{/if}">
								<label class="col-xs-4 control-label">Протокол шифрования</label>
								<div class="col-xs-8">
									<select name="pbx[security_protocol]" class="form-control">
                                   		{$sp=$pbx.security_protocol}
                                    	<option value="" {if $sp == '' || $sp == 'TLS'}selected{/if}>Автоопределение (TLS 1.0-1.3)</option>
                                        <option value="TLS 1.2" {if $sp == 'TLS 1.2'}selected{/if}>TLS 1.2</option>
                                        <option value="TLS 1.1" {if $sp == 'TLS 1.1'}selected{/if}>TLS 1.1</option>
                                        <option value="TLS 1.0" {if $sp == 'TLS 1.0' || $sp == 'TLS 1'}selected{/if}>TLS 1.0</option>
                                    </select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Разрешенные IP-адреса</label>
								<div class="col-xs-8">
									<input name="pbx[allow_from]" type="text" class="form-control" value="{$pbx.allow_from}"
									placeholder="любые"
									validate="ip-ranges"
									>
								</div>
							</div>
							<div class="form-group" >
								<label class="col-xs-4 control-label">Тип АТС</label>
								<div class="col-xs-8">
									<select name="pbx[type]" class="form-control">
                                   		{$t=$pbx.type}
                                    	<option value="custom" {if $t == '' || $t == 'custom'}selected{/if}>Asterisk/Custom</option>
                                        <option value="mango-office" {if $t == 'mango-office'}selected{/if}>Mango-Office</option>
                                    </select>
								</div>
							</div>

						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный коннектор к АТС ?" class="btn btn-link btn-delete" value="Удалить"  {if !$pbx}disabled{/if}/>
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
