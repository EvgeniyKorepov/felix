<div class="window" ctl="account_name_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_account_name">
				<input name="account[id]" type="hidden" value="{$account.id}" />
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Редактирование названия учетной записи
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-xs-4 control-label">Название</label>
								<div class="col-xs-8">
									<input name="account[name]" type="text" class="form-control" value="{$account.name|escape}"
									placeholder="{$account_type[$account.account_type].name}"
	
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Комментарий</label>
								<div class="col-xs-8">
									<input name="account[comment]" type="text" class="form-control" value="{$account.comment|escape}">
								</div>
							</div>
						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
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
