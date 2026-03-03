
<div class="window" ctl="connection_edit_form" style="visibility: hidden">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
		<form name="fm_connection">
			<input name="connection[id]" type="hidden" value="{$connection.id}" />
			<input name="connection[customer_id]" type="hidden" value="{$connection.customer_id}" />
			<input name="address_building_id" type="hidden" value="{$connection.address.building_id}" />
			<input name="__trim_input" type="hidden" value="1" />
		</form>

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $connection.id}
				Редактирование подключения
				{else}
				Новое подключение
				{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal form-inner-tb">

				<div class="row">
					<div class="col-md-6 col-sm-12 form-section">
						<div class="form-group">
							<label class="col-xs-5 control-label">Статус</label>
							<div class="col-xs-7">
								<select name="connection[connection_status]" class="form-control" class_="form-control connection-status-">
									{foreach $connection_status as $id => $cs}
										{if ($connection.id || $id <= 1) }
										{$selected= $connection.connection_status == $id}
										<option value="{$id}" {if $selected}selected{/if}>
											{$cs}
										</option>
										{/if}
									{/foreach}
								</select>
							</div>
						</div>
					</div>

					<div class="col-md-6 col-sm-12 form-section">
						<div class="form-group">
							<label class="col-xs-5 control-label">Тип подключения</label>
							<div class="col-xs-7">
								<select name="connection[connection_type]" class="form-control">
									<option>&nbsp;</option>
									{foreach $connection_type as $id => $ct}
										{$selected= $connection.connection_type == $id || ($connection.id == 0 && $ct.default)}
										{if $ct.active || $selected}
										<option	value="{$id}" {if $selected}selected{/if}>
											{$ct.name}
										</option>
										{/if}
									{/foreach}
								</select>
							</div>
						</div>
					</div>

				</div>
				
                
                
				<div class="row">
                	{if $module['cat_address']}
					<div class="col-md-6 col-sm-12 form-section" name="conn_common">
	
						<div class="form-section-name2">Адрес подключения</div>
						<div class="form-group">
							<label class="col-xs-5 control-label">Город</label>
							<div class="col-xs-7">
								<select address="city" class="form-control addresspicker">
									<option value="0"></option>
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-5 control-label">Улица</label>
							<div class="col-xs-7">
								<select address="street" class="form-control addresspicker">
									<option value="0"></option>
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-5 control-label"><a name="add_building"><i class="fa fa-plus fa-green"></i></a>Дом</label>
							<div class="col-xs-7">
								<select name="connection[address][building_id]" address="building" class="form-control addresspicker">
									<option value="0"></option>
								</select>
							</div>
						</div>
						<div class="form-group">					
							<div class="col-xs-offset-5 col-xs-4">
								<select name="connection[address][address_type]" class="form-control">
									<option>&nbsp;</option>
									{foreach $address_type as $id => $at}
										{$selected= $connection.address.address_type == $id || ($connection.id == 0 && $at.default)}
										{if $at.active || $selected}
										<option value="{$id}" {if $selected}selected{/if}>{$at.name}</option>
										{/if}
									{/foreach}
								</select>
							</div>
							<div class="col-xs-3">
								<input name="connection[address][number]" type="text" class="form-control" value="{$connection.address.number}">
							
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-5 control-label"></label>
							<div class="col-xs-7">
								<div class="row">
									<label class="col-sm-3 col-md-6 col-lg-3 control-label">Подъезд</label>
									<div class="col-sm-3 col-md-6 col-lg-3">
										<input name="connection[address][entrance]" type="text" class="form-control" value="{$connection.address.entrance}">
									</div>
									<div class="col-md-12 visible-md-block" style="height:15px;"></div>
									<label class="col-sm-3 col-md-6 col-lg-3 control-label">Этаж</label>
									<div class="col-sm-3 col-md-6 col-lg-3">
										<input name="connection[address][floor]" type="text" class="form-control" value="{if $connection.address.floor}{$connection.address.floor}{/if}">
									</div>
								</div>
							</div>
						</div>

					</div>
                    {/if}

					

					<div class="col-md-6 col-sm-12 form-section">
	
						<div class="form-section-name2">Оборудование оператора</div>					
						
						<div name="connection_params">
							{include file="cat_connection/connection_params.tpl"}
						</div>

						{if $module['bl_inventory']}
						<div class="form-section-name2">Абонентское оборудование</div>
						<input name="customer_name" type="hidden" value="{$customer.name}" />
						
							<div name="connection_inv_item_table">
								{include file="cat_connection/connection_inv_item_table.tpl"}
							</div>
							
							<a name="add_inv_item" style="padding-bottom: 20px; margin-top: -10px;"><i class="fa fa-plus fa-green"></i>Добавить абонентское оборудование</a>
						

						{/if}

	
					</div>
				</div>

			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данное подключение ?" class="btn btn-link btn-delete" value="Удалить" />
						</div>
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>