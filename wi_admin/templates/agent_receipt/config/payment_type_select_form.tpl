<div class="window" ctl="agent_receipt_payment_type_select_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
						{if $payment_type_id}
						Редактирование типа платежа
						{else}
						Добавление типа платежа
						{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">

					<div class="row form-inner">		
						<div class="col-sm-12">

							<div class="form-group">
								<label class="col-xs-3 control-label">Тип платежа</label>
								<div class="col-xs-9">
									<select class="form-control" name="payment_type">
										<option></option>
										{foreach $payment_type as $pt}
											{$in_use=0}
											{foreach $used_payment_type as $upt}
												{if $upt==$pt.id}{$in_use=1}{break}{/if}
											{/foreach}
											{if $in_use && $payment_type_id != $pt.id}{continue}{/if}
										{if !$pt.virtual_money}
										<option value="{$pt.id}" {if $payment_type_id == $pt.id}selected{/if}>{$pt.name}</option>
										{/if}
										{/foreach}
									</select>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-xs-3 control-label">Тип лицевого счета</label>
								<div class="col-xs-9">
									<select class="form-control" name="personal_account_type">
										<option value="0">любой</option>
										{foreach $personal_account_type as $id => $pat}
											{$selected= $id == $personal_account_type_id}
											{if $pat.active || $selected}
												<option value="{$id}" {if $selected}selected{/if}>{$pat.name}</option>
											{/if}
										{/foreach}
									</select>
								</div>
							</div>
							
							
						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
							{if $payment_type_id}
							<div class="pull-left panel-std-btn">
								<input name="btn_delete" type="button" 
								confirm="Вы действительно хотите удалить данный тип платежа из списка ?" 
								class="btn btn-link btn-delete" value="Удалить" />
							</div>
							{/if}
							<div class="pull-right panel-std-btn">
								<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" disabled />
								<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
							</div>
						</div>
					</div>
				</div>	<!-- /modal-footer -->
	
			</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
