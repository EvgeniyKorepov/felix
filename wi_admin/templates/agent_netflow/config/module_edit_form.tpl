{if !$agent_netflow}{$agent_netflow=[]}{/if}
<div class="window" ctl="agent_netflow_module_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Редактирование параметров коллектора трафика
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">

							<div class="form-group">
                            	{assign var="listen" value=":"|explode:$rpc_server.listen}
								<label class="col-xs-4 control-label">IP-адрес</label>
								<div class="col-xs-4">
									<input name="agent_netflow_ip" type="text" class="form-control" value="{if $listen[0]}{$listen[0]}{else}127.0.0.1{/if}"
									validate="non-empty,ip-address"
									>
								</div>
								<label class="col-xs-1 control-label">порт</label>
								<div class="col-xs-3">
									<input name="agent_netflow_port" type="text" class="form-control" value="{$listen[1]}"
									placeholder="2055"
                                    validate="min:1,max:65535"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Протокол</label>
								<div class="col-xs-8">
									<select name="agent_netflow[protocol]" class="form-control">
                                    	<option value="netflow5" {if $agent_netflow.protocol == 'netflow5'}selected{/if}>Netflow 5</option>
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
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный коллектор трафика ?" class="btn btn-link btn-delete" value="Удалить" />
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
