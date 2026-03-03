{if !$telegram_gateway}{$telegram_gateway=[]}{/if}
<div class="window" ctl="notifier_telegram_gateway_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Параметры Telegram-бота для рассылки уведомлений
					</h4>
				</div>
	
				<div class="modal-body form-horizontal form-inner" style="padding-bottom: 0">

					<div class="row">
						
						<div class="col-sm-12" style="margin-bottom: 30px;">
					
							<div class="form-group">
								<label class="col-xs-4 control-label">Имя бота</label>
								<div class="col-xs-8">
									<input name="telegram_gateway[name]" type="text" class="form-control" value="{$telegram_gateway.name|escape}"
									validate="non-empty" >
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Авторизационный&nbsp;токен</label>
								<div class="col-xs-8">
									<input name="telegram_gateway[token]" type="password" class="form-control" value="{$telegram_gateway.token|escape}"
									validate="non-empty" >
								</div>
							</div>
					
							<div class="form-group">
								<label class="col-xs-4 control-label">Описание</label>
								<div class="col-xs-8">
									<input name="telegram_gateway[info]" type="text" class="form-control" value="{$telegram_gateway.info|escape}"
									>
								</div>
							</div>
							
						
						</div>

						
						<div class="col-sm-12" style="margin-bottom: 30px;">
							<div class="form-group">
								<label class="col-xs-4 control-label"></label>
								<div class="checkbox col-xs-8">
									<label>                    	
										<input name="telegram_gateway[default]" type="hidden" value="0">
										<input name="telegram_gateway[default]" type="checkbox" value="1" {if $telegram_gateway.default}checked{/if}>
										Использовать как Telegram-бота &quot;по умолчанию&quot;
									</label>
								</div>
								<div class="checkbox col-xs-8 col-xs-offset-4">
									<label> 
										<input name="telegram_gateway[repeat_on_failure]" type="hidden" value="0">
										<input name="telegram_gateway[repeat_on_failure]" type="checkbox" value="1" {if $telegram_gateway.repeat_on_failure}checked{/if}>Повторять отправку уведомления при сбое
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
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данного Telegram-бота для рассылки уведомлений ?" class="btn btn-link btn-delete" value="Удалить"  {if !$telegram_gateway}disabled{/if}/>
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
