{if !$snat}{$snat=[]}{/if}
<div class="window" ctl="bras_linux_module_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Редактирование правила SNAT
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">

							<div class="form-group">
								<label class="col-xs-4 control-label">Локальные IP-адреса</label>
								<div class="col-xs-8">
									<input name="snat[addresses]" type="text" class="form-control" value="{$snat.addresses|escape}"
									validate="ip-subnets,non-empty">
								</div>
							</div>

							<div class="form-group">
								<label class="col-xs-4 control-label">Внешний IP-адрес</label>
								<div class="col-xs-8">
									<input name="snat[to_source]" type="text" class="form-control" value="{$snat.to_source|escape}"
									validate="ip,non-empty"
								</div>
							</div>
							
						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данное правило SNAT ?" class="btn btn-link btn-delete" value="Удалить"  {if !$snat}disabled{/if}/>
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
