<div class="window" ctl="phone_select_form">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
		<form name="fm_phone_select">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Выбор свободного телефонного номера
				</h4>
			</div>

			<div class="modal-body form-horizontal">				

				<div class="row form-inner">		
					<div class="col-lg-6 col-md-8 col-sm-12">

						<div class="form-group">
							<label class="col-sm-3 control-label">Группа номеров</label>
							<div class="col-sm-9">
								<select name="phone_number[phone_number_group_id]" class="form-control">
									{foreach $phone_number_group as $g}
									<option value="{$g.id}" 
										{if $phone_number_group_id == $g.id}selected{/if}>{$g.name|escape}</option>
									{/foreach}
								</select>
							</div>
						</div>
					</div>
				</div>

				<div name="phone_number_table" class="row form-inner-lr">

					{include file="service_phone/account_params/phone_number_table.tpl"}
				
				</div>

			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
