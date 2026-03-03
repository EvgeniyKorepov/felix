<div class="window" ctl="phone_number_edit_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
			<form name="fm_phone_number">
				<input name="phone_number[id]" type="hidden" value="{$phone_number.id}" />
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					{if $phone_number.id}
					Редактирование телефонного номера
					{else}
					Добавление телефонного номера (или диапазона)
					{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		

						<div class="col-sm-12">

							<div class="form-group">
								<label class="col-xs-3 control-label">Группа номеров</label>
								<div class="col-xs-9">
									<select name="phone_number[phone_number_group_id]" class="form-control">
										{foreach $phone_number_group as $g}
										<option value="{$g.id}" 
											{if $phone_number.phone_number_group_id == $g.id}selected{/if}>{$g.name|escape}</option>
										{/foreach}
									</select>
								</div>
							</div>

							<div class="form-group">
								
								{if $phone_number.id}
								<label class="col-xs-3 control-label">
								Номер
								</label>
								{else}
								<div class="col-xs-3" style="padding-right:0;">
								<select name="phone_number[range_mode]" class="form-control" style="text-align:right">								
									<option value="0">Номер</option>
									<option value="1">Диапазон</option>
								</select>
								</div>
								{/if}
								
								<div class="col-xs-9" range_mode="0" >
									<input name="phone_number[phone_number]" type="text" class="form-control" 
									value="{$phone_number.phone_number|escape}"
									>
								</div>

								<div class="col-xs-9" range_mode="1" style="display:none" >
									<div class="input-group">
										<span class="input-group-addon">с</span>
										<input name="phone_number[phone_number_range][first]"
											type="text" class="form-control" disabled>
										<span class="input-group-addon">по</span>
										<input name="phone_number[phone_number_range][last]"
											type="text" class="form-control" disabled>
										</span>
									</div>
								</div>


							</div>
							<div class="form-group">
								<label class="col-xs-3 control-label">Комментарий</label>
								<div class="col-xs-9">
									<input name="phone_number[comment]" type="text" class="form-control" value="{$phone_number.comment|escape}">
								</div>
							</div>
						</div>
					</div>
			
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный номер ?" class="btn btn-link btn-delete" value="Удалить" />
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
