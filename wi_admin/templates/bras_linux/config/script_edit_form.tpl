<div class="window" ctl="bras_linux_script_edit_form">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="script" type="hidden" value="{$script}" />
				<input name="filename" type="hidden" value="{$filename}" />

				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
						Дополнительный скрипт &laquo;{$filename}&raquo;
					</h4>
				</div>
	
				<div class="modal-body">
	
					<div class="row form-inner-lr form-horizontal">
						<div class="col-sm-12">
							<div class="form-group">
								<textarea name="config_template" class="form-control">{$config_template}</textarea>
							</div>
						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
							<div class="pull-left form-inline" style="margin-left: 30px">
								<label class="control-label">Статус: </label>
								<select name="script_usage" class="form-control">
									<option value="0" {if !$script_usage}selected{/if}>Не используется</option>
									<option value="1" {if $script_usage}selected{/if}>Используется</option>
								</select>
								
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
