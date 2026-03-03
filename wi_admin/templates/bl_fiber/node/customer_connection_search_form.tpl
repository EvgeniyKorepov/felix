<div class="window" ctl="customer_connection_search_form">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
			<form name="fm_customer_connection_search">

				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Поиск подключения абонента
					</h4>
				</div>
	
				<div class="modal-body">
	
						<input type="hidden" name="customer_search[customer_list]" value="1" />
						<input type="hidden" name="customer_search[get_total]" value="1" />
						<input type="hidden" name="customer_search[sort]" value="customer.id" />
						<input type="hidden" name="customer_search[sort_desc]" value="1" />
						<input name="__trim_input" type="hidden" value="1" />

						<div name="search_params">

							<div class="form-horizontal form-inner-lr2">
								<div class="row">

									{if $module['cat_address']}
									<div class="col-lg-3 col-md-6 col-sm-12">
										<div class="form-group">
											<label class="col-xs-3 control-label">Город</label>
											<div class="col-xs-9">
												<select name="customer_search[address_city_id]" address="city" class="form-control addresspicker">
													<option value="0">любой</option>
													{foreach $city as $c}
													<option value="{$c.id}" {if $connection.city_id == $c.id}selected{/if}>{$c.name}</option>
													{/foreach}
												</select>
											</div>
										</div>
									</div>
									<div class="col-lg-3 col-md-6 col-sm-12">
										<div class="form-group">
											<label class="col-xs-3 control-label"><a name="search_address" class="btn-link" style="padding-right:8px"><i class="fa fa-search"></i></a>Улица</label>
											<div class="col-xs-9">
												<select name="customer_search[address_street_id]" address="street" class="form-control addresspicker">
													<option value="0">любая</option>
													{foreach $street as $s}
													<option value="{$s.id}" {if $connection.street_id == $s.id}selected{/if}>{$s.name}</option>
													{/foreach}
												</select>
											</div>
										</div>
									</div>
									<div class="col-lg-2 col-md-6 col-sm-12">
										<div class="form-group">
											<label class="col-xs-3 control-label">Дом</label>
											<div class="col-xs-9">
												<select name="customer_search[address_building_id]" address="building" class="form-control addresspicker">
													<option value="0">любой</option>
													{foreach $building as $b}
													<option value="{$b.id}" {if $connection.building_id == $b.id}selected{/if}>{$b.name}</option>
													{/foreach}
												</select>
											</div>
										</div>
									</div>
									<div class="col-lg-2 col-md-6 col-sm-12">
										<div class="form-group">
											<label class="col-lg-6 col-sm-3 control-label">Квартира</label>				
											<div class="col-lg-6 col-sm-9">
												<input name="customer_search[address_number]" type="text" class="form-control" value=""  placeholder="любая">

											</div>
										</div>
									</div>
									<div class="col-lg-2 col-sm-12">
										<div class="form-group">
											<div class="col-xs-12">
												<input name="btn_search" type="button" class="btn btn-ok pull-right" value="Найти" style="line-height: 1.3;" />
											</div>
										</div>
									</div>

									{/if}

									<div class="col-xs-12">
										<div style="border-bottom:1px solid #e5e5e5; height:0px;margin-left:-15px;margin-right:-15px;margin-bottom:15px">&nbsp;</div>
									</div>									
									
								</div>
							</div>

						</div>

						<div name="search_result" style="min-height:100px"></div>

				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
							{if $connection_id}
							<div class="pull-left panel-std-btn">
								<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить связку с подключением абонента ?" class="btn btn-link btn-delete" value="Удалить связку" />
							</div>
							{/if}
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
