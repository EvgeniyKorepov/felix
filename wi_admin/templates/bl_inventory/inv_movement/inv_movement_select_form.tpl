{function name=inv_location}
		<div class="form-group" location_type="1" style="display: none">
			<label class="col-xs-5 control-label">Склад</label>
			<div class="col-xs-7">
				<select name="inv_movement_select[{$direction}_location_id]" class="form-control">
					<option value="0">любой</option>
					{foreach $inv_store as $s}
					<option value="{$s.id}">{$s.name} {if $s.comment}( {$s.comment} ){/if}
					</option>
					{/foreach}
				</select>
			</div>
		</div>

		<div class="form-group" location_type="2" style="display: none">
			<label class="col-xs-5 control-label">Сотрудник</label>
			<div class="col-xs-7">
				
				<select name="inv_movement_select[{$direction}_location_id]" class="form-control" >
					<option value="0">любой</option>
					{foreach $admin as $a}
						<option value="{$a.id}" >
							{if !empty($a.name)}{$a.name}{else}{$a.login}{/if}
						</option>
					{/foreach}
					{foreach $admin_group as $ag}
						<optgroup label="{$ag.name}">
						{foreach $ag.admin as $a}
							<option value="{$a.id}" >
								{if !empty($a.name)}{$a.name}{else}{$a.login}{/if}
							</option>
						{/foreach}
						</optgroup>
					{/foreach}
				</select>					
				
			</div>
		</div>


		<div location_type="11" style="display: none">

			<div class="form-group">
				<label class="col-xs-5 control-label">Город</label>
				<div class="col-xs-7">
					<select name="inv_movement_select[{$direction}_address_city_id]" address="city" class="form-control addresspicker">
						<option value="0">любой</option>
					</select>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-5 control-label">Улица</label>
				<div class="col-xs-7">
					<select name="inv_movement_select[{$direction}_address_street_id]" address="street" class="form-control addresspicker">
						<option value="0">любая</option>
					</select>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-5 control-label"><a name="search_{$direction}_address" class="btn-link" style="margin-right:8px;"><i class="fa fa-search"></i></a>Дом</label>
				<div class="col-xs-7">
					<select name="inv_movement_select[{$direction}_address_building_id]" address="building" class="form-control addresspicker">
						<option value="0">любой</option>
					</select>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-5 control-label" style="padding-left:0;"><nobr>
					Точка монтажа оборудования</nobr></label>
				<div class="col-xs-7">
					<select name="inv_movement_select[{$direction}_location_id]" address="address" class="form-control addresspicker" >
						<option value="0">любая</option>
					</select>
				</div>
			</div>
			
				
		</div>




		<div class="form-group" location_type="12" style="display: none">
			<label class="col-xs-5 control-label">Абонент</label>
			<div class="col-xs-7">
				<div class="input-group">
					<input type="hidden" name="inv_movement_select[{$direction}_location_id]"/>
					<input type="text" name="inv_movement_select_{$direction}_location_name"
						value=""
						placeholder= "любой"
						class="form-control readonly" readonly />
					<span class="input-group-addon" style="cursor: pointer; border-left: none;" name="select_{$direction}_customer" >
						<i class="fa fa-ellipsis-h"></i>
					</span>
					<span class="input-group-addon" style="cursor: pointer" name="clear_{$direction}_customer"  >
						<i class="fa fa-remove"></i>
					</span>
				</div>
			</div>
		</div>

{/function}


	

<div id="{$win_id}" class="window window-bg-dark modal-fullscreen" ctl="inv_movement_select_form">

	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">История перемещений ТМЦ</h4>
			</div>

			<div class="modal-body">
				<form name="fm_inv_movement_select" >
					<input type="hidden" name="inv_movement_select[get_total]" value="1" />
					<input type="hidden" name="inv_movement_select[sort]" value="{$admin_settings.inv_movement_select.default_sort}" />
					<input type="hidden" name="inv_movement_select[sort_desc]" value="{$admin_settings.inv_movement_select.default_sort_desc}" />
					<input name="inv_movement_select[limit_offset]" type="hidden" value="0" />
					<input name="inv_movement_select[limit_rows]" type="hidden" value="{$admin_settings.inv_movement_select.default_limit_rows}" />

					<div name="select_params">
						<div name="top_line" 
						style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
						>Параметры выборки перемещений ТМЦ
							<a name="settings" class="btn btn-link pull-right" 
								style="margin-top: -6px; padding: 0; margin-right: 6px;">
								<i class="fa fa-gear" style="margin-right: 6px;color: #ccc;"></i>Настройки
							</a>
						</div>
	
						<div class="form-horizontal form-inner-lrt2">
							<div class="row">

								<div class="col-lg-5 col-md-6 col-sm-12 form-section" >
															
									<div class="form-group">
										<label class="col-xs-5 control-label">Откуда (тип размещения)</label>
										<div class="col-xs-7">
											<select name="inv_movement_select[src_location_type]" class="form-control">
												<option value="">любой</option>
												<option value="0">Новое поступление ТМЦ</option>
												{foreach $location_type as $id => $lt}
												<option value="{$id}">{$lt.name}</option>
												{/foreach}
											</select>
										</div>
									</div>

									<div class="form-group row">
										<label class="col-xs-5 control-label">Период</label>
										<input name="inv_movement_select[period_from]" type="hidden" value="" >
										<input name="inv_movement_select[period_to]" type="hidden" value="" >
										<div class="col-xs-7">
											<div name="datepicker_period" class="input-group input-daterange">
												<input name="period_from" type="text" class="form-control" value="">
												<span class="input-group-addon">по</span>
												<input name="period_to" type="text" class="form-control" value="">
											</div>
										</div>
									</div>
																																	
								</div>	
	
							
								<div class="col-lg-5 col-md-6 col-sm-12 form-section" >						
	
									<div class="form-group">
										<label class="col-xs-5 control-label">Куда (тип размещения)</label>
										<div class="col-xs-7">
											<select name="inv_movement_select[dst_location_type]" class="form-control">
												<option value="">любой</option>
												{foreach $location_type as $id => $lt}
												<option value="{$id}">{$lt.name}</option>
												{/foreach}
											</select>
										</div>
									</div>
									
									<div class="form-group">
										<label class="col-xs-5 control-label">Тип ТМЦ</label>
										<div class="col-xs-7">
											<div class="input-group">
												<input type="hidden" class="form-control" name="inv_movement_select[inv_item_type_id]"/>
												<input type="hidden" class="form-control" name="inv_movement_select[inv_item_type_group_id]"/>
												<input type="text" 
													name="inv_item_type_name"
													value=""
													placeholder="любой"
													class="form-control readonly" readonly />
												<span class="input-group-addon" style="cursor: pointer; border-left: none;" name="select_inv_item_type"  >
													<i class="fa fa-ellipsis-h"></i>
												</span>
												<span class="input-group-addon" style="cursor: pointer" name="clear_inv_item_type"  >
													<i class="fa fa-remove"></i>
												</span>
											</div>
										</div>
									</div>
												
								</div>
		
							
	
								<div class="col-xs-12">
									<div class="collapse-ctl" expanded="0">
										<a>Дополнительные параметры<i class="fa fa-chevron-down"></i></a>
									</div>
									<div class="collapse-data">
										<div class="row">
											<div class="col-lg-5 col-md-6 col-sm-12 form-section" >
												<div src_location>
													{call name=inv_location direction="src"}
												</div>
											</div>
											<div class="col-lg-5 col-md-6 col-sm-12 form-section" >
												<div dst_location>
													{call name=inv_location direction="dst"}
												</div>
											</div>
										</div>
									</div>
									<div style="border-bottom: 1px solid #d7d7d7;float: right;margin-top: -25px;position: absolute;left: 245px;right: -15px;"></div>
								</div>
	
	
								<div class="col-lg-10 col-md-12 col-sm-12 form-section">
									<div class="form-inline">
										<input name="btn_select" type="button" style="margin-top:2px;" class="btn btn-ok pull-right" value="Выбрать" />
										<a name="select_reset" class="btn btn-link pull-right" style="margin-right: 180px; margin-top: 1px;">
											<i class="fa fa-eraser"></i>Очистить
										</a>

									</div>
								</div>
	
							</div>
		
						</div>
					</div>
	
	
					<div name="select_result"></div>
				</form>
			</div>	<!-- /modal-body -->

		</div>  <!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
