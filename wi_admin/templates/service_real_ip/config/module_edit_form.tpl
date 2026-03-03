{if !$ip_pool}{$ip_pool=[]}{/if}
<div class="window" ctl="service_real_ip_module_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					{if $ip_pool}
					Редактирование пула IP-адресов
					{else}
					Добавление пула IP-адресов
					{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-xs-4 control-label">Локальные IP-адреса</label>
								<div class="col-xs-8">
                                	<textarea rows="6" name="ip_pool[local_ip]" class="form-control"
                                    validate="ip-ranges"
                                    >{if $ip_pool.local_ip}{$ip_pool.local_ip}{else}0.0.0.0/0{/if}</textarea>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Внешние IP-адреса</label>
								<div class="col-xs-8">
                                	<textarea rows="6" name="ip_pool[real_ip]" class="form-control"
                                    validate="non-empty, ip-ranges"
                                    >{$ip_pool.real_ip}</textarea>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Комментарий</label>
								<div class="col-xs-8">
                                	<input name="ip_pool[comment]" class="form-control" value="{$ip_pool.comment}">
								</div>
							</div>

						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный пул IP-адресов ?" class="btn btn-link btn-delete" value="Удалить" />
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
