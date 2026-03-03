{if !$modal_form}
<div id="{$win_id}" class="window modal-fullscreen" ctl="address_catalog_form" >

	<div class="modal-dialog modal-lg">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Справочник адресов</h4>
				
			</div>

			<div class="modal-body" >
				<div class="form-horizontal">
					<div class="form-inline" >
						<div class="input-group">
							<span class="input-group-addon">
								<i class="fa fa-search"></i>
							</span>						  
							<input name="search" type="text" class="form-control search-text">
							<span class="input-group-addon" name="reset_search">
								<i class="fa fa-trash-o"></i>
							</span>
						</div>
						<div class="btn-group btn-group-sm">
							<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" style="line-height:1.3;margin-left:10px;">
							  <span style="font-size:14px;"><i class="fa fa-plus fa-green"></i> Добавить </span>&nbsp;<span class="caret"></span>
							</button>
							<ul class="dropdown-menu">
							  <li name="add_city"><a>Добавить город</a></li>
							  <li name="add_street"><a>Добавить улицу</a></li>
							  <li name="add_building"><a>Добавить дом</a></li>
							</ul>
						</div>
					</div>

					<div class="form-group">
						<div name="tree" {if !$modal_form}class="fancytree-fullscreen-height"{/if}>
							<ul id="treeData" style="display:none;">
								<li id="root-0" data-root_id="0" class="folder">Все адреса

									<ul>
										{foreach $address_tree.city as $city}
										<li id="city_id-{$city.id}" data-city_id="{$city.id}" class="folder">{$city.name}
											{if $city.comment} <i>{$city.comment|escape}</i>{/if}
											{if $city.street}
												<ul>
												{foreach $city.street as $street}
												<li id="street_id-{$street.id}" data-street_id="{$street.id}" class="folder">{$street.name}
													{if $street.comment} <i>{$street.comment|escape}</i>{/if}
													{if $street.building}
														<ul>
															{foreach $street.building as $building}
																<li id="building_id-{$building.id}" data-icon="fancytree-icon-{if $building.connected}on{else}off{/if}" data-building_id="{$building.id}" >{$building.name}
																{if $building.comment} <i>{$building.comment|escape}</i>{/if}
																</li>											
															{/foreach}
														</ul>
													{/if}
												</li>
												{/foreach}
												</ul>
											{/if}
										</li>
										{/foreach}
									</ul>

								</li>
							</ul>
						</div>
					</div>

				</div>

				<!-- splitter will be here -->

				<div name="edit_page_container" >
				</div>
			</div>	<!-- /modal-body -->

		</div>  <!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>



{else}
<div id="{$win_id}" class="window" ctl="address_catalog_form" >

	<div class="modal-dialog modal-md3">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Справочник адресов</h4>
				
			</div>

			<div class="modal-body" style="min-height:540px; position: relative"
				add_building_to_street_id="{$add_building_to_street_id}" >
							
				<div class="form-horizontal" style="position: relative">
					<div class="form-inline" >
						<div class="input-group">
							<span class="input-group-addon">
								<i class="fa fa-search"></i>
							</span>						  
							<input name="search" type="text" class="form-control search-text">
							<span class="input-group-addon" name="reset_search">
								<i class="fa fa-trash-o"></i>
							</span>
						</div>
						<div class="btn-group btn-group-sm">
							<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" style="line-height:1.3;margin-left:10px;">
							  <span style="font-size:14px;"><i class="fa fa-plus fa-green"></i> Добавить </span>&nbsp;<span class="caret"></span>
							</button>
							<ul class="dropdown-menu">
							  <li name="add_city"><a>Добавить город</a></li>
							  <li name="add_street"><a>Добавить улицу</a></li>
							  <li name="add_building"><a>Добавить дом</a></li>
							</ul>
						</div>
					</div>

					<div class="form-group" style="overflow-y: auto;height:580px;margin-right: 25px;margin-top: 10px;">
						<div name="tree" {if !$modal_form}class="fancytree-fullscreen-height"{/if}>
							<ul id="treeData" style="display:none;">
								<li id="root-0" data-root_id="0" class="folder">Все адреса

									<ul>
										{foreach $address_tree.city as $city}
										<li id="city_id-{$city.id}" data-city_id="{$city.id}" class="folder">{$city.name}
											{if $city.comment} <i>{$city.comment|escape}</i>{/if}
											{if $city.street}
												<ul>
												{foreach $city.street as $street}
												<li id="street_id-{$street.id}" data-street_id="{$street.id}" class="folder">{$street.name}
													{if $street.comment} <i>{$street.comment|escape}</i>{/if}
													{if $street.building}
														<ul>
															{foreach $street.building as $building}
																<li id="building_id-{$building.id}" data-icon="fancytree-icon-{if $building.connected}on{else}off{/if}" data-building_id="{$building.id}" >{$building.name}
																{if $building.comment} <i>{$building.comment|escape}</i>{/if}
																</li>											
															{/foreach}
														</ul>
													{/if}
												</li>
												{/foreach}
												</ul>
											{/if}
										</li>
										{/foreach}
									</ul>

								</li>
							</ul>
						</div>
					</div>

				</div>

				<!-- splitter will be here -->

				<div name="edit_page_container" style="margin-top:0;right: 0;top:0;padding:15px 15px 0 0;height: 100%;position: absolute;overflow-y: auto">
				</div>
			</div>	<!-- /modal-body -->

		</div>  <!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>



{/if}
