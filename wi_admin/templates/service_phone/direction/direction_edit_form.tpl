<div class="window" ctl="service_phone_direction_edit_form">

	<div class="modal-dialog modal-md3">
		<div class="modal-content">
		<form name="fm_direction_edit" enctype="multipart/form-data" >
			<input name="__trim_input" type="hidden" value="1" />

			<input name="direction[id]" type="hidden" value="{if $direction.id}-1{else}0{/if}" >
			<input name="direction[pricelist_id]" type="hidden" value="{$direction.pricelist_id}" >
			<input name="direction[old_numbers]" type="hidden" value="" >

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $direction.id}
				Редатирование телефонного направления
				{else}
				Новое телефонное направление
				{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal">				
				<div class="form-inner">
					<div class="row">
						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-xs-2 control-label">Название направления</label>
								<div class="col-xs-10">
									<input class="form-control" type="text" name="direction[name]" value="{$direction.name|escape}">
								</div>
							</div>
						</div>
						<div class="col-sm-6">
							<div class="form-group">
								<label class="col-xs-4 control-label">Тарифная зона</label>
								<div class="col-xs-8">
									<select class="form-control" name="direction[zone_id]">
										<option value="0"></option>
										{foreach $zone as $z}
										<option value="{$z.id}" {if $z.id == $direction.zone_id}selected{/if}>{$z.name}</option>
										{/foreach}
									</select>
								</div>
							</div>

							<div class="form-group">
								<label class="col-xs-4 control-label">Стоимость (за 1 мин)</label>
								<div class="col-xs-8">
									<input class="form-control" type="text" name="direction[price]" value="{$direction.price}" placeholder="0">
								</div>
							</div>
						</div>
						<div class="col-sm-6">
							<div class="form-group">
								<label class="col-xs-4 control-label">Мин. длина номера</label>
								<div class="col-xs-8">
									<input class="form-control" type="text" name="direction[min_length]" value="{if $direction.min_length}{$direction.min_length}{/if}" placeholder="не задана">
								</div>
							</div>

							<div class="form-group">
								<label class="col-xs-4 control-label">Макс. длина номера</label>
								<div class="col-xs-8">
									<input class="form-control" type="text" name="direction[max_length]" value="{if $direction.max_length}{$direction.max_length}{/if}" placeholder="не задана">
								</div>
							</div>
						</div>
						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-xs-2 control-label">Телефонные коды</label>
								<div class="col-xs-10">
									<textarea rows="15" class="form-control" name="direction[numbers]"></textarea>
								</div>
							</div>
						</div>

					</div>
				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						{if $direction.id}
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данное направление ?" class="btn btn-link btn-delete" value="Удалить">
						</div>
						{/if}
						<div class="pull-right">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="{if $direction.id}Изменить{else}Добавить{/if}" />
							<input name="btn_close" type="button" class="btn btn-close" value="Отмена" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
