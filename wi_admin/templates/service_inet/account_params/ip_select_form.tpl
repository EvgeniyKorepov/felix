<div class="window" ctl="ip_select_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
		<form name="fm_ip_select">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Выбор свободного IP-адреса
				</h4>
			</div>

			<div class="modal-body form-horizontal">				
				<div class="row form-inner">
					<div class="col-md-12 col-sm-12">
						<div class="form-group">
							<label class="col-xs-3 control-label">Адрес подключения:</label>
							<div class="col-xs-9">
								<p class="form-control-static">{$account.connection.address.name}</p>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-3 control-label">Список подсетей:</label>
							<div class="col-xs-9">
								{foreach $subnet as $s}
									<div class="radio">
										<label><input type="radio" name="subnet_id" value="{$s.id}"> {$s.ip}/{$s.prefix} <i class="comment">{$s.comment}</i></label>
									</div>
								{/foreach}
							</div>
						</div>
					</div>
				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="Получить IP-адрес" {if !$subnet}disabled{/if} />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
