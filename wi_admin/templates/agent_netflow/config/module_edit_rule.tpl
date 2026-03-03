{if !$rule}{$rule=[]}{/if}
<div class="window" ctl="agent_netflow_module_edit_rule">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Редактирование правила классификации трафика
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">

							<div class="form-group">
								<label class="col-xs-4 control-label">Класс трафика</label>
								<div class="col-xs-8">
                                	<select name="rule[traffic_class_id]" class="form-control">
	                                    <option value="0" {if $rule.traffic_class_id == 0}selected{/if}>Неучитываемый трафик</option>
                                    {foreach $service_inet_traffic_class as $id => $tc}
                                    	<option value="{$id}" {if $rule.traffic_class_id == $id}selected{/if}>{$tc.name}</option>
                                    {/foreach}
                                    </select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Комментарий</label>
								<div class="col-xs-8">
                                	<input name="rule[comment]" class="form-control" value="{$rule.comment}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">IP-адрес источника</label>
								<div class="col-xs-8">
                                	<textarea rows="6" name="rule[src_ip_range]" class="form-control"
                                    validate="non-empty, ip-ranges"
                                    >{$rule.src_ip_range|replace:' ':"\n"}</textarea>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">IP-адрес приемника</label>
								<div class="col-xs-8">
                                	<textarea rows="6" name="rule[dst_ip_range]" class="form-control"
                                    validate="non-empty, ip-ranges"
                                    >{$rule.dst_ip_range|replace:' ':"\n"}</textarea>
								</div>
							</div>

						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данное правило классификации трафика ?" class="btn btn-link btn-delete" value="Удалить" />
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
