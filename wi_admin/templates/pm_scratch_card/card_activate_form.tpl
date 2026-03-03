<div class="window" ctl="card_activate_form">

	<div class="modal-dialog modal-sm">
		<div class="modal-content">
		<form name="fm_card" >
			<input name="__trim_input" type="hidden" value="1" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Активация карты оплаты со стираемым слоем
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row form-inner">
					<div class="col-sm-12">

						<div class="form-group">
							<label class="col-xs-3 control-label">Лицевой счет</label>
							<div class="col-xs-9">
								<select name="card[personal_account_id]" class="form-control" >
									{foreach $personal_account as $pa}
									<option value="{$pa.id}" {if $personal_account_id == $pa.id || 
										$personal_account_id == $pa.id}selected{/if}
										>{$pa.num}{if $pa.comment} / {$pa.comment}{/if}</option>
									{/foreach}
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-3 control-label">Номер карты</label>
							<div class="col-xs-9">
								<input name="card[num]" type="text" class="form-control" type="number" >
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-3 control-label">PIN-код</label>
							<div class="col-xs-9">
								<input name="card[pin]" type="text" class="form-control" type="number" >
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-3 control-label"></label>
							<div class="col-xs-9">
								<div class="checkbox">
								<label>
									<input name="card[ignore_pin]" type="checkbox" value="1">
									Активировать со стертым PIN-кодом
								</label>
								</div>
							</div>
						</div>

					</div>
				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">

						<div class="pull-right">
							<button name="btn_ok" class="btn btn-primary btn-ok" type="button">
							Активировать
							</button>
							
							<input name="btn_close" type="button" class="btn btn-close" value="Отмена" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
