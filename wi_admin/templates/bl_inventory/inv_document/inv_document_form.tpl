<div id="{$win_id}" class="window" ctl="inv_document_form" style="visibility: hidden" >
	<div class="modal-dialog modal-md">
		<div class="modal-content">
		<form name="fm_inv_document" class="form-horizontal">
			<input name="inv_movement_id" type="hidden" value="{$inv_movement_id}" />
			<input name="inv_document[id]" type="hidden" value="">
			<input name="__trim_input" type="hidden" value="1" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				<span oper="edit" style="display: none">
				Изменение документа
				</span>
				<span oper="add" style="display: none">
				Добавление документа
				</span>
				</h4>
			</div>

			<div class="modal-body" style="padding:30px 0 15px 0">
				<div class="row form-inner-lr">
					<div class="col-xs-12">

						<div class="form-group">
							<label class="col-xs-3 control-label">Тип документа</label>
							<div class="col-xs-8">
								<select name="inv_document[inv_document_type]" class="form-control">
									{foreach $inv_document_type as $id => $dt}
										{$selected=0}
										{if $inv_document.id}
											{$selected= $inv_document.id == $id}
										{else}
											{if $dt.default}{$selected=1}{/if}
										{/if}
										{if $dt.active || $selected}
										<option value="{$id}" {if $selected}selected{/if}>{$dt.name}</option>
										{/if}
									{/foreach}
								</select>
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-3 control-label">Номер</label>
							<div class="col-xs-8">
								<input name="inv_document[num]" class="form-control" type="text">
							</div>
						</div>
												
						<div class="form-group">
							<label class="col-xs-3 control-label">Дата</label>
							<div class="col-xs-8">
								<input type="hidden" name="inv_document[date_document]" value="{$inv_document.date_document}">
								<div class="input-group" name="inv_document_date" >
									<input type="text" class="form-control" >
									<span class="input-group-addon" >
										<i name="inv_document_date_btn" class="fa fa-calendar"></i>
									</span>
								</div>
							</div>
						</div>
							
								
						<div class="form-group">
							<label class="col-xs-3 control-label">Контрагент</label>
							<div class="col-xs-8">
								<input name="inv_document[contractor]" type="text" class="form-control">
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-3 control-label">Дополнительная информация</label>
							<div class="col-xs-8">
								<textarea name="inv_document[info]" class="form-control"></textarea>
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
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный документ из списка ?" class="btn btn-link btn-delete" value="Удалить" style="margin-right: 8px" />
						</div>
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="OK" />
							<input name="btn_close" type="button" class="btn btn-close" value="Отмена" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>