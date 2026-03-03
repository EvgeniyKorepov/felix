<div id="{$win_id}" class="window" ctl="contract_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
		<form name="fm_contract">
			<input name="contract[id]" type="hidden" value="{$contract.id}" />
			<input name="contract[customer_id]" type="hidden" value="{$contract.customer_id}" />
			<input name="contract[invoice_method]" type="hidden" value="{$contract.invoice_method}" />
			<input name="contract[invoice_type][]" type="hidden" value="0" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
					{if $contract.id}
					Договор № <span name="title_contract_number">{$contract.num}</span>
					{else}
					Новый договор
					{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal">

				<div class="row form-inner-lrt">
					<div class="col-sm-12">

						<div class="form-group">
							<label class="col-xs-4 control-label">Базовый договор</label>
							<div class="col-xs-8">
								<select name="contract[basic_contract_id]" type="text" class="form-control">
									{foreach $basic_contract as $bc}
										{if $bc.data.customer_type[$customer.customer_type]}
										<option value="{$bc.id}" 
											num_format="{$bc.data.num_format}"
											num_format_list='{if $bc.data.num_format_list}{$bc.data.num_format_list|@json_encode nofilter}{/if}'
										{if $contract.basic_contract_id == $bc.id || (!$contract.id && $bc.data.default)}selected{/if}>{$bc.num}</option>
										{/if}
									{/foreach}
								</select>
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-4 control-label">Номер договора</label>
							<div class="{if $contract.customer_id}col-xs-4{else}col-xs-8{/if}">
								<div class="input-group dropdown">
									<input name="contract[num]" type="text" class="form-control" value="{$contract.num}"
									{*if $contract.id}disabled{/if*}
									>
									<span name="num_format_list_btn" class="input-group-addon disabled" style="cursor: pointer;border-left: none;" data-toggle="dropdown">
										<i class="fa fa-caret-down" style="padding: 0 3px 0 2px;"></i>
									</span>
									<ul name="num_format_list" class="dropdown-menu dropdown-menu-right">
										
									</ul>

								</div>
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-4 control-label">Дата заключения договора</label>
							<input name="contract[contract_date]" type="hidden" value="{$contract.contract_date}" >
							<div class="col-xs-4">
								<div name="datepicker_contract_date" class='input-group date'>
									<input type="text" class="form-control" value="">
									<span class="input-group-addon">
										<i class="fa fa-calendar"></i>
									</span>
								</div>
							</div>
						</div>

						<div name="datepicker_termination_date_" class="form-group {if $contract.contract_status != 2}hidden{/if}">
							<label class="col-xs-4 control-label">Дата расторжения договора</label>
							<input name="contract[termination_date]" type="hidden" value="{$contract.termination_date}" >
							<div class="col-xs-4">
								<div name="datepicker_termination_date" class='input-group date'>
									<input type="text" class="form-control" value="">
									<span class="input-group-addon">
										<span class="glyphicon glyphicon-calendar"></span>
									</span>
								</div>
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-4 control-label">Статус</label>
							<div class="col-xs-8">
								<select name="contract[contract_status]" type="text" class="form-control" class_="form-control contract-status-">
									{foreach $contract_status as $id => $cs}
										{if ($contract.id == 0 || $contract.contract_status == 0) && $id == 2}{continue}{/if}
										{if $contract.id != 0 && $contract.contract_status != 0 && $id == 0}{continue}{/if}
									<option value="{$id}" {if $id == $contract.contract_status}selected{/if}>{$cs}</option>
									{/foreach}
								</select>
							</div>
						</div>

						<div name="contract_invoice_type_template" class="form-group" style="display: none">
							<label class="col-xs-4 control-label"><a name="del_invoice_type"><i class="fa fa-minus fa-gray"></i></a>Платежные документы</label>
							<div class="col-xs-8">
								<select name="contract[invoice_type][]" class="form-control" disabled>
									{foreach $invoice_type as $it}
										<option value="{$it.id}">{$it.name|escape}</option>
									{/foreach}
								</select>
							</div>
						</div>

						<div name="contract_invoice_type_list">
							{foreach $contract.invoice_type as $cit name=cit}
								<div class="form-group">
									<label class="col-xs-4 control-label">
										{if $smarty.foreach.cit.first}
										<a name="add_invoice_type"><i class="fa fa-plus fa-green"></i></a>
										{else}
										<a name="del_invoice_type"><i class="fa fa-minus fa-gray"></i></a>
										{/if}
										Платежные документы</label>
									<div class="col-xs-8">
										<select name="contract[invoice_type][]" class="form-control" cit="{$cit}">
											{if $smarty.foreach.cit.first}
												<option value="basic">В соответствии с базовым договором</option>
												<option value="none">Не формировать</option>
											{/if}
											{foreach $invoice_type as $it}
												<option value="{$it.id}" {if $it.id == $cit}selected{/if}>{$it.name|escape}</option>
											{/foreach}
										</select>
									</div>
								</div>
							{foreachelse}
								<div class="form-group">
									<label class="col-xs-4 control-label"><a name="add_invoice_type"><i class="fa fa-plus fa-green"></i></a>Платежные документы</label>
									<div class="col-xs-8">
										<select name="contract[invoice_type][]" class="form-control">
											<option value="basic" {if $contract.invoice_method == 0}selected{/if}>В соответствии с базовым договором</option>
											<option value="none" {if $contract.invoice_method == 1}selected{/if}>Не формировать</option>
												{foreach $invoice_type as $id => $it}
													<option value="{$it.id}">{$it.name|escape}</option>
												{/foreach}
										</select>
									</div>
								</div>
							{/foreach}
						</div>

						<div class="form-group">
							<label class="col-xs-4 control-label">Комментарий</label>
							<div class="col-xs-8">
								<input name="contract[comment]" type="text" class="form-control" value="{$contract.comment}">
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-4 control-label">Внутренний идентификатор</label>
							<div class="{if $contract.customer_id}col-xs-4{else}col-xs-8{/if}">
								<input type="text" class="form-control" value="{if $contract.id}{$contract.id}{/if}" disabled	>
							</div>
						</div>


						<div name="contract_pricelist_container" >
							{include file='bl_billing/contract/contract_pricelist_table.tpl'}
						</div>

					</div>
				</div>
			
			</div>	<!-- /modal-body -->
				
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный договор ?" class="btn btn-link btn-delete" value="Удалить" />
						</div>
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
							<input name="btn_save" type="button" class="btn" value="Записать" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>