{if !$sync_element}{$sync_element=[]}{/if}
<div class="window" ctl="agent_mikrotik_element_edit_form">
	<div class="modal-dialog modal-md2">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
						{if $sync_element}
						Редактирование элемента для синхронизации
						{else}
						Добавление элемента для синхронизации
						{/if}
					</h4>
				</div>

				<div class="modal-body form-horizontal">
	
					<div class="row form-inner-lrt">		
						<div class="col-sm-12">

							<div class="form-group">
								<label class="col-xs-2 control-label">Тип элемента</label>
								<div class="col-xs-10">
									<select name="sync_element[type]" class="form-control">
										{foreach $config_element_type as $id => $t}
										<option value="{$id}" fields='{$t.fields|@json_encode nofilter}' {if $sync_element.type==$id}selected{/if}>[ {$id|upper} ] - {$t.name}</option>
										{/foreach}
									</select>
								</div>
							</div>

							<div class="form-group" field="name" style="display:none">
								<label class="col-xs-2 control-label">Имя</label>
								<div class="col-xs-10">
									<input name="sync_element[params][name]" type="text" class="form-control"
                                    value="{$sync_element.params.name}"
                                    validate="non-empty"
									>
								</div>
							</div>
							
							<div class="form-group" field="dhcp_server" style="display:none">
								<label class="col-xs-2 control-label">DHCP сервер</label>
								<div class="col-xs-10">
									<input name="sync_element[params][dhcp_server]" type="text" class="form-control"
                                    value="{$sync_element.params.dhcp_server}"
                                    placeholder="любой"
									>
								</div>
							</div>

							<div class="form-group" field="interface" style="display:none">
								<label class="col-xs-2 control-label">Интерфейс</label>
								<div class="col-xs-10">
									<input name="sync_element[params][interface]" type="text" class="form-control"
                                    value="{$sync_element.params.interface}"
                                    validate="non-empty"
									>
								</div>
							</div>
							
							<div class="form-group" field="ip_range" style="display:none">
								<label class="col-xs-2 control-label">Диапазон IP-адресов</label>
								<div class="col-xs-10">
									<input name="sync_element[params][ip_range]" type="text" class="form-control"
                                    value="{$sync_element.params.ip_range}"
                                    validate="ip-range"
									placeholder="любой"
									>
								</div>
							</div>
							
							<div class="form-group" field="ppp_service" style="display:none">
								<label class="col-xs-2 control-label">PPP сервис</label>
								<div class="col-xs-10">
									{$s=$sync_element.params.ppp_service}
									<select name="sync_element[params][ppp_service]" class="form-control">
										<option value="any" {if $s=='any'}selected{/if}>любой</option>
										<option value="async" {if $s=='async'}selected{/if}>async</option>
										<option value="l2tp" {if $s=='l2tp'}selected{/if}>l2tp</option>
										<option value="ovpn" {if $s=='ovpn'}selected{/if}>ovpn</option>
										<option value="pppoe" {if $s=='pppoe'}selected{/if}>pppoe</option>
										<option value="pptp" {if $s=='pptp'}selected{/if}>pptp</option>
										<option value="sstp" {if $s=='sstp'}selected{/if}>sstp</option>
									</select>
								</div>
							</div>


							<div class="form-group" field="config">
								<label class="col-xs-2 control-label">Конфигурация</label>
								<div class="col-xs-10">
									<textarea rows="2" name="sync_element[config]" class="form-control">{$sync_element.config|escape}</textarea>
								</div>
							</div>
							
							<div class="form-group" field="comment">
								<label class="col-xs-2 control-label">Описание</label>
								<div class="col-xs-10">
									<input name="sync_element[comment]" class="form-control" value="{$sync_element.comment|escape}">
								</div>
							</div>
							
						</div>
					</div>
				
				</div>	<!-- /modal-body -->

				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный элемент из синхронизации ?" class="btn btn-link btn-delete" value="Удалить" {if !$sync_element}disabled{/if} />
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
