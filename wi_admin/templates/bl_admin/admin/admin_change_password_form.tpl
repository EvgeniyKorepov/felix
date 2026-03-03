<div id="{$win_id}" class="window" ctl="admin_change_password_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">


<form name="fm_admin_change_password" autocomplete="off">
	<input name="admin[id]" type="hidden" value="{$admin.id}" />


			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Смена пароля администратора
				</h4>
			</div>

			<div class="modal-body">

				<div class="form-horizontal form-inner">
					<div class="form-group">
						<label class="col-xs-4 control-label">Новый пароль</label>
						<div class="col-xs-8">
							<!-- disables autocomplete --><input type="password" style="display:none">
							<input name="admin[password]" type="password" class="form-control" value="" autocomplete="off" >
						</div>
					</div>
					<div class="form-group">
						<label class="col-xs-4 control-label">Подтверждение</label>
						<div class="col-xs-8">
							<!-- disables autocomplete --><input type="password" style="display:none">
							<input name="_admin[password]" type="password" class="form-control" value="" autocomplete="off"
								errstr="Пароли не совпадают."
							>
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