<div class="window" ctl="mountpoint_edit_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
		<form name="fm_mountpoint">
			<input name="address[id]" type="hidden" value="{$address.id}" />
			{if !$address.id || $select_building}
			<input name="address[building_id]" type="hidden" value="{$address.building_id}" />
			{/if}

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $address.id}
				Редактирование точки монтажа оборудования
				{else}
				Новая точка монтажа оборудования
				{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row" style="margin-top:15px">
					<div class="col-xs-12 form-section">
						
						{if $select_building}
							<div class="form-group">
								<label class="col-xs-3 control-label">Город</label>
								<div class="col-xs-8">
									<select name="address[city_id]" address="city" class="form-control addresspicker">
										<option value="0"></option>
										{foreach $city as $c}
										<option value="{$c.id}" {if $connection.city_id == $c.id}selected{/if}>{$c.name}</option>
										{/foreach}
									</select>
								</div>
							</div>
							<div class="form-group">

								<label class="col-xs-3 control-label">Улица</label>
								<div class="col-xs-8">
									<select name="address[street_id]" address="street" class="form-control addresspicker">
										<option value="0"></option>
										{foreach $street as $s}
										<option value="{$s.id}" {if $connection.street_id == $s.id}selected{/if}>{$s.name}</option>
										{/foreach}
									</select>

								</div>
								<div style="right:0; margin-top:5px;">
									<a name="search_address" class="btn-link" style="margin-right:18px"><i class="fa fa-search"></i></a>
								</div>
							</div>
							<div class="form-group" style="margin-bottom:30px">
								<label class="col-xs-3 control-label">Дом</label>
								<div class="col-xs-8">
									<select name="address[building_id]" address="building" class="form-control addresspicker">
										<option value="0"></option>
										{foreach $building as $b}
										<option value="{$b.id}" {if $connection.building_id == $b.id}selected{/if}>{$b.name}</option>
										{/foreach}
									</select>
								</div>
							</div>
						{/if}

						<div class="form-group">
							<label class="col-xs-3 control-label">Тип точки монтажа</label>					
							<div class="col-xs-8">
								<select name="address[address_type]" class="form-control" >
									{foreach $address_type as $id => $at}
									{if $at.mountpoint}
									<option value="{$id}" number_format="{$at.number_format}">
										{$at.name}
									</option>
									{/if}
									{/foreach}
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-3 control-label">Номер</label>					
							<div class="col-xs-4">
								<input name="address[number]" type="text" class="form-control" value="{$address.number}"
									   validate="non-empty"
								>
								<a style="position:absolute;width:0;right:-5px;top:5px;" name="make_number"><i class="fa fa-refresh fa-green"></i></a>
							</div>
						</div>


						<div class="form-group" style="margin-top:30px">
							<label class="col-xs-3 control-label">Подъезд</label>					
							<div class="col-xs-4">
								<input name="address[entrance]" type="text" class="form-control" value="{$address.entrance}">
							</div>
							<div class="col-xs-4">
								<select name="address[floor]" class="form-control">
									<option value="-2" {if $address.floor == -2}selected{/if}>чердак</option>
									<option value="-1" {if $address.floor == -1}selected{/if}>подвал</option>
									<option value="1" {if $address.floor > 0}selected{/if}>этаж</option>
								</select>
							</div>
						</div>
						<div class="form-group" {if $address.floor <= 0}style="display: none"{/if} >
							<label class="col-xs-3 control-label">Номер этажа</label>					
							<div class="col-xs-4">
								<input name="address[floor]" type="text" class="form-control" value="{$address.floor}">
							</div>
						</div>
						
						<!--div class="form-group">
							<label class="col-xs-3 control-label">Комментарий</label>
							<div class="col-xs-8">
								<textarea name="address[comment]" type="text" class="form-control">{$address.comment}</textarea>
							</div>
						</div-->

					</div>
				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данную точку монтажа оборудования ?" class="btn btn-link btn-delete" value="Удалить" />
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
