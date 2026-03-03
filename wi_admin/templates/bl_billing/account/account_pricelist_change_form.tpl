<div id="{$win_id}" class="window" ctl="account_pricelist_change_form" >

	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Изменение прайс-листов для выбранных абонентов
				</h4>
			</div>

			<div class="modal-body">
				<form name="fm_account_pricelist_change">

					<div class="form-horizontal form-inner-lr">

						<div class="row">
							<div class="col-xs-12">
								<table class="table table-frame table-hover table-first-column">
									<thead>
									<tr>
										<td>Базовый договор</td><td>Прайс-лист</td><td>Изменить на</td>
									</tr>
									</thead>
									<tbody>
									{$basic_contract_id= 0}
									{$pricelist_id= -1}
									{$accounts= []}
									{foreach $account as $a}
										
										{if $a.contract.basic_contract.id == 0}{continue}{/if}
										{$new_basic_contract= $basic_contract_id != $a.contract.basic_contract.id}
										{if $pricelist_id != $a.pricelist_id || $new_basic_contract}
											{if $basic_contract_id && $pricelist_id >= 0}
											<input type="hidden" name="account_pricelist"
												basic_contract_id="{$basic_contract_id}" 
												pricelist_id="{$pricelist_id}"
												accounts="{$accounts|json_encode}" >
											{/if}
											{$accounts= []}
											<tr>
												{if $new_basic_contract}<td>{$a.contract.basic_contract.num}</td>
												{else}<td style="border-top:0;"></td>{/if}
												<td>{$a.pricelist.name}</td>
												<td>
													{foreach $contract as $c}
													{if $c.id == $a.contract.basic_contract.id}
													<select name="account_pricelist_change" class="form-control">
														<option value="0">Не изменять</option>
														{foreach $c.pricelist as $p}
															{if $p.id == $a.pricelist.id}{continue}{/if}
															<option 
																basic_contract_id="{$a.contract.basic_contract.id}" 
																pricelist_id="{$a.pricelist_id}"
																value="{$p.id}"
															>
															{$p.name}</option>
														{/foreach}
													</select>
													{break}
													{/if}
													{/foreach}
												</td>
											</tr>
											{$accounts[]=$a.id-0}
										{else}
											{$accounts[]=$a.id-0}
										{/if}
										{$basic_contract_id= $a.contract.basic_contract.id}
										{$pricelist_id= $a.pricelist_id}
									{/foreach}
									
									{if $basic_contract_id && $pricelist_id}
									<input type="hidden" name="account_pricelist"
										basic_contract_id="{$basic_contract_id}" 
										pricelist_id="{$pricelist_id}"
										accounts="{$accounts|json_encode}" >
									{/if}
									</tbody>
								</table>
							</div>
						</div>

				</form>

			</div><!-- /.modal-body -->
		
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<div name="account_progress" style="display:none">Обработано <span name="account_done"></span> из <span name="account_total"></span> абонентов</div>
						</div>
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" disabled value="Изменить" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div><!-- /.modal-footer -->

		</div><!-- /.modal-content -->
	</div><!-- /.modal-dialog -->
</div>
