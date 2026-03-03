<div class="window" ctl="subnet_bind_edit_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
		<form name="fm_subnet_bind">
			<input name="subnet_bind[id]" type="hidden" value="{$subnet_bind.id}" />
			<input name="subnet_bind[subnet_id]" type="hidden" value="{$subnet_bind.subnet_id}" />
			<input name="building_id" type="hidden" value="{$subnet_bind.building.id}" />
			<input name="street_id" type="hidden" value="{$subnet_bind.street.id}" />
			<input name="city_id" type="hidden" value="{$subnet_bind.city.id}" />
			<input name="subnet_bind[check_merge]" type="hidden" value="1"
				   confirm="Новый диапазон адресов перекрывает существующие привязки к адресам для подсети. Объединить привязки к адресам ?" />
			<input name="subnet_bind[do_merge]" type="hidden" value="0" />

			
			
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $subnet_bind.id}
				Редактирование привязки к адресу подключения
				{else}
				Новая привязка
				{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row form-inner-lrb">
					<div class="col-md-12 col-sm-12">
						<div class="form-section-name2">Адрес подключения</div>
						<div class="form-group">
							<label class="col-xs-3 control-label">Город</label>
							<div class="col-xs-9">
								<select name="subnet_bind[city_id]" address="city" class="form-control addresspicker">
									<option value="0">любой</option>
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-3 control-label">Улица</label>
							<div class="col-xs-9">
								<select name="subnet_bind[street_id]" address="street" class="form-control addresspicker">
									<option value="0">любая</option>
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-3 control-label">Дом</label>
							<div class="col-xs-9">
								<select name="subnet_bind[building_id]" address="building" class="form-control addresspicker">
									<option value="0">любой</option>
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-3 control-label">Квартиры</label>
							<div class="col-xs-9">
								<input name="subnet_bind[number_range]" class="form-control" placeholder="любые" value="{$subnet_bind.number_range}" validate="integer-ranges" >
							</div>
						</div>
					</div>
				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данную привязку к адресу подключения ?" class="btn btn-link btn-delete" value="Удалить" />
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
