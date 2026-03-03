<div class="window" ctl="service_phone_service_pricelist_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $service_pricelist.id}
				Изменение таблицы тарификации в списке
				{else}
				Добавление таблицы тарификации в список
				{/if}
				</h4>
			</div>

			<div class="modal-body">
				<div class="form-horizontal">
					<div class="row form-inner">
						<div class="col-md-12 col-sm-12">

							<form name="fm_service_pricelist">
								<input name="service_pricelist[id]" type="hidden" value="{$service_pricelist.id}" />
								<input name="service_pricelist[service_id]" type="hidden" value="{$service_pricelist.service_id}" />
								<input name="__trim_input" type="hidden" value="1" />

								<div class="form-group">
									<label class="col-xs-4 control-label">Тип вызовов</label>
									<div class="col-xs-8">
										<select name="service_pricelist[call_direction]" class="form-control">
											{foreach $call_direction as $id => $cd}
											<option value="{$id}"
												{if $id == $service_pricelist.call_direction}selected{/if}>{$cd}
											</option>
											{/foreach}
										</select>
									</div>
								</div>

								<div class="form-group">
									<label class="col-xs-4 control-label">Таблица тарификации</label>
									<div class="col-xs-8">
										<select name="service_pricelist[pricelist_id]" class="form-control">
											{foreach $pricelist as $p}
											<option value="{$p.id}" 
												{if $p.id == $service_pricelist.pricelist_id}selected{/if}>{$p.name}{if $p.comment} ({$p.comment}){/if}
											</option>
											{/foreach}
											<option value="0"{if $service_pricelist.pricelist_id == 0} selected{/if}>Не тарифицировать</option>
										</select>
									</div>
								</div>

							</form>

						</div>

					</div><!-- /form-inner -->
								
				</div><!-- /form-horizontal -->		
			</div><!-- /modal-body -->
		
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" 
							confirm="Вы действительно хотите удалить таблицу тарификации из списка ?" 
							class="btn btn-link btn-delete" value="Удалить" />
						</div>
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="OK" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div><!-- /modal-footer -->
		</div><!-- /modal-content -->
	</div><!-- /modal-dialog -->
</div><!-- /modal -->

