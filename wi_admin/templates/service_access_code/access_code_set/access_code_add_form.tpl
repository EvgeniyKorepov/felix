{include file="common/i18n/i18n.tpl"}

<div class="window" ctl="service_access_code_add_form">

	<div class="modal-dialog modal-md3">
		<div class="modal-content">
		<form name="fm_access_code_add" enctype="multipart/form-data" >
			<input name="__trim_input" type="hidden" value="1" />

			<input name="access_code_set[id]" type="hidden" value="{$access_code_set.id}" >

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Добавление кодов доступа
				</h4>
			</div>

			<div class="modal-body form-horizontal">				
				<div class="form-inner">
					<div class="row">

						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-xs-2 control-label">Коды доступа<br><i class="comment">(построчно)</i></label>
								<div class="col-xs-10">
								
									<textarea rows="15" class="form-control" name="access_code_set[entry]"></textarea>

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
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="Добавить" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
