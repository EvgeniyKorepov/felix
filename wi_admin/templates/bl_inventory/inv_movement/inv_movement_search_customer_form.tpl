{include file="common/i18n/i18n.tpl"}

<div id="{$win_id}" class="window" ctl="inv_movement_search_customer_form" >
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
		<form name="fm_movement_customer" class="form-horizontal">
			<input name="__trim_input" type="hidden" value="1" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Поиск абонента
				</h4>
			</div>

			<div class="modal-body" >
				<div class="row form-inner-lr" style="padding:0 15px;">
					<div class="col-xs-12">
					
						<div class="form-group">
							<div class="input-group">
								<select class="form-control" style="width:40%">
									<option>Номер лицевого счета</option>
								</select>
								<input name="customer_search[personal_account_num]" class="form-control" style="width:60%">
								<span class="input-group-addon btn-default" style="cursor: pointer;padding:0 30px" name="search_customer">
									Найти
								</span>
							</div>						
						</div>

					</div>
				</div>
				<div customer_search_result class="row form-inner-lr" style="display:none;padding:0 15px;" >
					<div class="customer_search_result">
							<input type="hidden" name="customer_search[customer_id]" value="">
							<div style="padding: 10px;">
								<div class="form-group">
									<label class="col-xs-4 control-label">Абонент</label>
									<div class="col-xs-8" >
										<label class="control-label" style="font-weight: bold !important;" customer_name></label>
									</div>
								</div>
								<div class="form-group">
									<label class="col-xs-4 control-label">Адрес подключения</label>
									<div class="col-xs-8" >
										<label class="control-label" style="font-weight: bold !important;" customer_address></label>
									</div>
								</div>
						</div>
					</div>
				</div>
			</div>

		</form>
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" disabled />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>