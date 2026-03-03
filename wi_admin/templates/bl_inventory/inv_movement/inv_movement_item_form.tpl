<div id="{$win_id}" class="window" ctl="inv_movement_item_form" style="visibility: hidden">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
		<form name="fm_inv_movement_item" class="form-vertical">
			<input name="serial_item" type="hidden" value="1" />
			<input name="inv_movement_id" type="hidden" value="{$inv_movement_id}" />
			<input name="inv_movement_item_id" type="hidden" value="" />
			<input name="__trim_input" type="hidden" value="1" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $position != ''}
				Редактирование позиции ТМЦ
				{else}
				Добавление позиции ТМЦ
				{/if}
				</h4>
			</div>

			<div class="modal-body" style="padding:30px 0 15px 0">
				<div class="row form-inner-lr">
					<div class="col-xs-12">

						<div class="form-group" style="padding: 0 5px;">
							<label class="control-label">Тип ТМЦ</label>
							<div class="input-group">
								<input type="hidden" name="inv_item_type_id"/>
								<input type="hidden" name="inv_item_type_unit"/>
								<input type="text" name="inv_item_type_name"
									placeholder="Выберите тип добавляемых ТМЦ"
									class="form-control readonly" readonly />
								<span class="input-group-addon" style="cursor: pointer" name="select_inv_item_type"  >
									<i class="fa fa-ellipsis-h"></i>
								</span>
							</div>
						</div>
						
						
						<div serial_item="0" style="display: none">
							<div class="form-group col-xs-4" style="padding: 0 5px;">
								<label class="control-label">Количество</label>
								<div class="input-group">
									<input type="text" name="inv_item_quantity" class="form-control">
									<span class="input-group-addon" name="unit" ></span>
								</div>
							</div>
							{*<div class="form-group col-xs-8" style="padding: 0 5px;">
								<label class="control-label">Доп. информация</label>
								<input type="text" name="inv_item_info" class="form-control">
							</div>*}
						</div>
						
						<div serial_item="1" style="display: none">
							<div class="form-group">
								<table name="input_table" class="table table-condensed table-numbered">
									<thead>
										<tr>
											{foreach $sn_type as $id => $st}
											<td sn_type="{$id}">{$st.name}</td>
											{/foreach}
											<td>Доп. информация</td>
										</tr>
									</thead>
									<tbody>
									</tbody>
									<tfoot style="display: none">
										<tr>
											{foreach $sn_type as $id => $st}
											<td sn_type="{$id}">
												<input class="form-control" type="text">
											</td>
											{/foreach}
											<td info >
												<input class="form-control" type="text">
												<a name="del_input_line" class="gray-link"><i class="fa fa-remove"></i></a>
											</td>
										</tr>
									</tfoot>
								</table>
								{if $position == ''}
								<a name="add_new_input_line" class="link-btn"><i class="fa fa-plus fa-green"></i>Добавить строку</a>
								{/if}
							</div>
						</div>
									
					</div>
				</div>
		
			</div>

		</form>
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данную позицию ТМЦ ?" class="btn btn-link btn-delete" value="Удалить" style="margin-right: 8px" />
						</div>
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="OK" disabled />
							<input name="btn_close" type="button" class="btn btn-close" value="Отмена" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>