
<div id={$win_id} class="window" ctl="account_edit_form">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $account.id}
				Редактирование данных учетной записи
				{else}
				Новая учетная запись
				{/if}
				</h4>
			</div>

			<div class="modal-body">

				<ul name="account_tablist" class="nav nav-tabs">
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_account]">Общие данные</a></li>
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_account_tariff]">Тарифный план</a></li>
					<li name="edit_account_name" class="pull-right"><a class="btn btn-link"><i class="fa fa-pencil"></i>Название</a></li>
				</ul>
	
				<div class="tab-content tab-content-frame">
	
					<div class="tab-pane" name="tab_account">
						<div class="form-horizontal form-inner" >
							<div class="row">
		
								<form name="fm_account">
			
									<input name="account[id]" type="hidden" value="{$account.id}" />
									<input name="account[customer_id]" type="hidden" value="{$account.customer_id}" />
		
									{if $module.cat_connection}
									<div class="col-md-12">
										<div class="form-group">
											<label class="col-md-2 col-sm-4 control-label">Подключение</label>
											<div class="col-md-10 col-sm-8">
												<select name="account[connection_id]" class="form-control">
													<option value="0"></option>
													{foreach $connection as $c}
													<option value="{$c.id}" {if $account.connection_id == $c.id}selected{/if}>
														{$c.address.name}{if $c.connection_type} &nbsp;&nbsp;({$connection_type[$c.connection_type].name}){/if}
													</option>
													{/foreach}
												</select>
											</div>
										</div>
									</div>
									{/if}
									<div class="col-md-6 col-sm-12">
										<div class="form-group">
											<label class="col-xs-4 control-label">Договор</label>
											<div class="col-xs-8">
												<select name="account[contract_id]" class="form-control">
													<option value="0"></option>
													{foreach $contract as $c}
													<option value="{$c.id}" 
														account_type='{$c.basic_contract.data.account_type|json_encode}' 
														pricelist='{$c.basic_contract.pricelist|json_encode}' 
														{if $c.pricelist}personal_pricelist='{$c.pricelist|json_encode}'{/if}
														{if $account.contract_id == $c.id}selected{/if}>
													{$c.num} &nbsp;&nbsp;({$c.basic_contract.num}{if $c.contract_status != 1} - {$contract_status[$c.contract_status]}{/if})
													</option>
													{/foreach}
												</select>
											</div>
										</div>
									</div>
									<div class="col-md-6 col-sm-12">
										<div class="form-group">
											<label class="col-xs-4 control-label">Лицевой счет</label>
											<div class="col-xs-8">
												<select name="account[personal_account_id]" class="form-control">
													<option value="0"></option>
													{foreach $personal_account as $pa}
													<option value="{$pa.id}" {if $account.personal_account_id == $pa.id}selected{/if}>{$pa.num}{if $pa.comment} / {$pa.comment}{/if}</option>
													{/foreach}
												</select>
											</div>
										</div>
									</div>
									<div class="col-md-6 col-sm-12">
										<div class="form-group">
											<label class="col-xs-4 control-label">Тип учетной записи</label>
											<div class="col-xs-8">
												<select name="account[account_type]" class="form-control">
													<option value="0"></option>
													{foreach $account_type as $id => $at}
													{$selected=0}
													{if ($account.id != 0 && $account.account_type == $id) ||
													($account.id == 0 && $at.default != '')
													}{$selected=1}{/if}
													<option value="{$id}" {if $selected}selected{/if}>{$at.name}</option>
													{/foreach}
												</select>
											</div>
										</div>
									</div>
									<div class="col-md-6 col-sm-12">
										<div class="form-group">
											<label class="col-xs-4 control-label">Прайс-лист</label>
											<div class="col-xs-8">
												<input type="hidden" name="account[pricelist_id]" value="0">
												<input type="hidden" name="account[_pricelist_id]" value="{$account.pricelist_id}">
												<select name="account[pricelist_id]" class="form-control">
													{foreach $pricelist as $pl}
													<option value="{$pl.id}" 
													{if $account.pricelist_id == $pl.id}selected{/if}>{$pl.name}</option>
													{/foreach}
													{foreach $personal_pricelist as $pl}
													<option value="{$pl.id}" 
													contract_id="{$pl.contract_id}" 
													{if $account.pricelist_id == $pl.id}selected{/if}>{$pl.name}</option>
													{/foreach}
												</select>
											</div>
										</div>
									</div>
									<div class="col-md-6 col-sm-12">
										<div class="form-group">
											<label class="col-xs-4 control-label">Дополнительная информация</label>
											<div class="col-xs-8">
												<a name="account_info_expand" class="form-control btn-link info">
												<span>
												{if $account.info}
													{$account.info|truncate:40:"...":true}
												{else}
													Добавить
												{/if}
												</span>
												<i class="fa fa-pencil"></i></a>
												<textarea name="account[info]" rows="10" type="text" class="form-control" style="display:none" >{$account.info}</textarea>
												<a name="account_info_collapse" style="display:none"><i class="fa fa-chevron-circle-up"></i></a>
											</div>
										</div>
									</div>
									<div class="col-md-6 col-sm-12">
										<div class="form-group">
											<label class="col-xs-4 control-label">Статус</label>
											<div class="col-xs-8">
												<select name="account[block]" class="form-control" class_="form-control account-block-">
													{foreach $account_block_type as $id => $abt}
													<option value="{$id}" {if $account.block == $id}selected{/if}>{$abt}</option>
													{/foreach}
												</select>
											</div>
										</div>
									</div>

								</form>
										
							</div>	<!-- /row -->
										
						</div>	<!-- /form-horizontal -->
						
						<div name="account_params_container">

							<!-- таблица параметров подключения к услугам -->
							
							<ul name="account_params_tablist" class="nav nav-tabs" style="/*margin: 0 -10px;*/">
								<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_account_params]">Параметры подключения к услугам</a></li>
							</ul>
						
							<div class="tab-content">
								<div class="tab-pane" name="tab_account_params">
									<div class="form-horizontal form-inner">
										<div class="row">

											<div class="col-sm-12">								
												<table class="table table-frame">
													<thead>
													<tr>
														<td>Тип услуги</td><td>Параметры подключения</td><td>Схема подключения</td><td></td>
													</tr>
													</thead>
													<tbody name="account_params_table_container">
													{include file="bl_billing/account/account_params_table_view.tpl"}
													</tbody>
												</table>
											</div>
											<div class="col-sm-12">
												<a name="add_account_params"><i class="fa fa-plus fa-green"></i>Добавить</a>
											</div>
										
										</div>
									</div>
								</div>
							</div>

						</div>
	
	
					</div>	<!-- /tab-pane -->
	
	
					<div class="tab-pane" name="tab_account_tariff">
						{include file="bl_billing/account/account_tariff_view.tpl"}
					</div>	<!-- /tab-pane -->
	
	
				</div>	<!-- /tab-content -->
			
			</div>	<!-- /modal-body -->
		
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" 
							confirm="Вы действительно хотите удалить данную учетную запись ?" 
							class="btn btn-link btn-delete" value="Удалить" />
						</div>
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
							<input name="btn_save" type="button" class="btn btn-save2" value="Записать" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>

