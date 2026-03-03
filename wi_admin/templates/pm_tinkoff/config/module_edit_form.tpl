{if !$payment_service}{$payment_service=[]}{/if}
<div class="window" ctl="pm_tinkoff_module_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					{if $payment_service}
					Редактирование параметров сервиса приема платежей
					{else}
					Добавление сервиса приема платежей
					{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-xs-4 control-label">Тип платежа</label>
								<div class="col-xs-8">
									<select name="payment_service[payment_type_id]" class="form-control">
									{foreach $payment_type as $p}
										{$selected= $payment_service.payment_type_id == $p.id || (!$payment_service.payment_type_id && $p.id == 1007)}
										<option value="{$p.id}" {if $selected}selected{/if}
										>{$p.name}</option>
									{/foreach}
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Описание</label>
								<div class="col-xs-8">
									<input name="payment_service[info]" type="text" class="form-control" 
									value="{$payment_service.info|escape}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Terminal ID</label>
								<div class="col-xs-8">
									<input name="payment_service[terminal_key]" type="text" class="form-control" 
									value="{$payment_service.terminal_key}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Пароль</label>
								<div class="col-xs-8">
									<input name="payment_service[password]" type="text" class="form-control" 
									value="{$payment_service.password}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Описание оплаты для абонента</label>
								<div class="col-xs-8">
									<input name="payment_service[description]" type="text" class="form-control" 
									value="{$payment_service.description|escape}">
								</div>
							</div>
                            
							
							
							
							
							<div class="form-group">
								<div class="catalog-page-header" style="padding-bottom:0; padding-top:15px">
									Фискализация
								</div>
							</div>
															
							<div class="form-group">
								<input name="payment_service[send_fiscal_data]" type="hidden" value="">
								<label class="col-xs-4 control-label"></label>
								<div class="checkbox col-xs-8">
									<label>                    	
										<input name="payment_service[send_fiscal_data]" type="checkbox" value="1"
										{if $payment_service.send_fiscal_data}checked{/if}
										>Передавать данные для фискализации
									</label>
								</div>
							</div>
							
							<div name="send_fiscal_data" {if !$payment_service.send_fiscal_data}style="display:none"{/if}>
							
								
							<div class="form-group">
								<label class="col-xs-4 control-label">Описание товарной позиции</label>
								<div class="col-xs-8">
									<input name="payment_service[item_name]" type="text" class="form-control" 
									value="{$payment_service.item_name}" 
									placeholder="Услуги связи"
									>
								</div>
							</div>
								
							<div class="form-group">
								<label class="col-xs-4 control-label">Версия ФФД</label>
								<div class="col-xs-8">
									<select name="payment_service[ffd_version]" class="form-control">
										<option value="1.05" {if $payment_service.ffd_version == '1.05' || $payment_service.ffd_version == ''}selected{/if}>1.05</option>
									</select>
								</div>
							</div>
								
							<div class="form-group">
								<label class="col-xs-4 control-label">Система налогообложения</label>
								<div class="col-xs-8">
									<select name="payment_service[taxation]" class="form-control">
										<option value="osn" {if $payment_service.taxation == 'osn'}selected{/if}>общая СН</option>
										<option value="usn_income" {if $payment_service.taxation == 'usn_income' || $payment_service.taxation == ''}selected{/if}>упрощенная СН (доходы)</option>
										<option value="usn_income_outcome" {if $payment_service.taxation == 'usn_income_outcome'}selected{/if}>упрощенная СН (доходы минус расходы)</option>
										<option value="envd" {if $payment_service.taxation == 'envd'}selected{/if}>единый налог на вмененный доход</option>
										<option value="esn" {if $payment_service.taxation == 'esn'}selected{/if}>единый сельскохозяйственный налог</option>
										<option value="patent" {if $payment_service.taxation == 'patent'}selected{/if}>патентная СН</option>
									</select>
								</div>
							</div>

							<div class="form-group">
								<label class="col-xs-4 control-label">Ставка НДС</label>
								<div class="col-xs-8">
									<select name="payment_service[tax]" class="form-control">
										<option value="none" {if $payment_service.tax == 'none' || $payment_service.tax == ''}selected{/if}>Без НДС</option>
										<option value="vat0" {if $payment_service.tax == 'vat0'}selected{/if}>НДС по ставке 0%</option>
										<option value="vat5" {if $payment_service.tax == 'vat5'}selected{/if}>НДС по ставке 5%</option>
										<option value="vat7" {if $payment_service.tax == 'vat7'}selected{/if}>НДС по ставке 7%</option>
										<option value="vat10" {if $payment_service.tax == 'vat10'}selected{/if}>НДС по ставке 10%</option>
										<option value="vat20" {if $payment_service.tax == 'vat20'}selected{/if}>НДС по ставке 20%</option>
										<option value="vat105" {if $payment_service.tax == 'vat105'}selected{/if}>НДС чека по расчетной ставке 5/105</option>
										<option value="vat107" {if $payment_service.tax == 'vat107'}selected{/if}>НДС чека по расчетной ставке 7/107</option>
										<option value="vat110" {if $payment_service.tax == 'vat110'}selected{/if}>НДС чека по расчетной ставке 10/110</option>
										<option value="vat120" {if $payment_service.tax == 'vat120'}selected{/if}>НДС чека по расчетной ставке 20/120</option>
									</select>
								</div>
							</div>
								
							
							</div>
							
							
							
							
							
							
						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный сервис приема платежей ?" class="btn btn-link btn-delete" value="Удалить" {if !$payment_service}disabled{/if}/>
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
