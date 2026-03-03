{if !$nas}{$nas=[]}{/if}
<div class="window" ctl="agent_rpc_module_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Редактирование параметров модуля BRAS
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">

							<div class="form-group">
								<label class="col-xs-4 control-label">Имя модуля</label>
								<div class="col-xs-8">
									<input name="nas[module]" type="text" class="form-control"
                                    value="{$nas.module}"
                                    placeholder="bras_linux"
									>
								</div>
							</div>

							<div class="form-group">
								<label class="col-xs-4 control-label">Обрабатываемые IP-адреса</label>
								<div class="col-xs-8">
									<input name="nas[managed_addresses]" type="text" class="form-control"
                                    value="{$nas.managed_addresses}"
                                    validate="ip-ranges"
									placeholder="0.0.0.0/0"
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
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный модуль BRAS ?" class="btn btn-link btn-delete" value="Удалить" />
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
