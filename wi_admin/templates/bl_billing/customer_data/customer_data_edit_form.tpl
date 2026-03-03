{capture name="bank_fields"}
	<div class="col-sm-12">
		<div class="form-section-name2">Банковские реквизиты</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">БИК</label>
			<div class="col-xs-5">
				<input name="customer[data][bank_bik]" type="text" class="form-control" value="{$customer.data.bank_bik|escape}">	
			</div>
			<div class="col-xs-3">
				{if $autofill[2] && $autofill[2].active == '1'}
				<input name="autofill_bank" type="button" class="btn btn-close pull-right" style="padding: 4px 10px;" value="Заполнить по БИК">
				{/if}
			</div>

		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Банк</label>
			<div class="col-xs-8">
				<input name="customer[data][bank_name]" type="text" class="form-control" value="{$customer.data.bank_name|escape}">
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Корреспондентский счет</label>
			<div class="col-xs-8">
				<input name="customer[data][bank_corr_account]" type="text" class="form-control" value="{$customer.data.bank_corr_account|escape}">
			</div>
		</div>
		<div class="form-group">
			<label class="col-xs-4 control-label">Расчетный счет</label>
			<div class="col-xs-8">
				<input name="customer[data][bank_account]" type="text" class="form-control" value="{$customer.data.bank_account|escape}">
			</div>
		</div>
	</div>
{/capture}

{capture name="ur_address_structed"}
	<div class="form-section-name2">Структурированный юридический адрес</div>
	<div class="form-group" style="padding-left: 15px; padding-right: 15px;">
		<div class="row">
			<div class="col-md-4">
				<label class="control-label">Страна<i class="required">*</i></label>
				<input name="customer[data][ur_address_strana]" type="text" class="form-control" value="{if $customer.id==0}Россия{else}{$customer.data.ur_address_strana|escape}{/if}"					
				validate="non-empty">
			</div>
			<div class="col-md-4">
				<label class="control-label">Область</label>
				<input name="customer[data][ur_address_oblast]" type="text" class="form-control" value="{$customer.data.ur_address_oblast|escape}"
				>
			</div>
			<div class="col-md-4">
				<label class="control-label">Район, Муниципальный округ</label>
				<input name="customer[data][ur_address_okrug]" type="text" class="form-control" value="{$customer.data.ur_address_okrug|escape}"
				>
			</div>
		</div>
		<div class="row">
			<div class="col-md-3">
				<label class="control-label"><nobr>Город, поселок, деревня<i class="required">*</i></nobr></label>
				<input name="customer[data][ur_address_gorod]" type="text" class="form-control" value="{$customer.data.ur_address_gorod|escape}"					
				validate="non-empty">
			</div>
			<div class="col-md-3">
				<label class="control-label">Улица<i class="required">*</i></label>
				<input name="customer[data][ur_address_ulitsa]" type="text" class="form-control" value="{$customer.data.ur_address_ulitsa|escape}"
				validate="non-empty">
			</div>
			<div class="col-md-2">
				<label class="control-label"><nobr>Дом, строение<i class="required">*</i></nobr></label>
				<input name="customer[data][ur_address_dom]" type="text" class="form-control" value="{$customer.data.ur_address_dom|escape}"
				validate="non-empty">
			</div>
			<div class="col-md-2">
				<label class="control-label">Корпус</label>
				<input name="customer[data][ur_address_korpus]" type="text" class="form-control" value="{$customer.data.ur_address_korpus|escape}"
				>
			</div>
			<div class="col-md-2">
				<label class="control-label">Офис</label>
				<input name="customer[data][ur_address_kvartira]" type="text" class="form-control" value="{$customer.data.ur_address_kvartira|escape}"
				>
			</div>
		</div>
		<div class="row">
			<div class="col-md-4">
				<label class="control-label">Почтовый индекс</label>
				<input name="customer[data][ur_address_indeks]" type="text" class="form-control" value="{$customer.data.ur_address_indeks|escape}"
				>
			</div>
		</div>
	</div>

{/capture}

<div class="window" ctl="customer_data_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
		<form name="fm_customer_data">
			<input name="customer[id]" type="hidden" value="{$customer.id}" />
			<input name="customer[rebuild_name]" type="hidden" value="1" />
			<input name="__trim_input" type="hidden" value="1" />
		</form>

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $customer.id == 0}
				Новый абонент
				{else}
                Данные абонента
				{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal">

				<div class="row form-inner">		

					<div class="col-sm-12">
						<div class="form-group">
							<label class="col-xs-4 control-label">Тип абонента</label>
							<div class="col-xs-8">
                            	<select name="customer[customer_type]" class="form-control" >
									{foreach $customer_type as $id => $ct}
										{$selected= $customer.customer_type == $id || ($customer.id == 0 && $ct.default)}
										{if $ct.active || $selected}
											<option value="{$id}" {if $selected}selected{/if}>{$ct.name}</option>
										{/if}
									{/foreach}									
                                </select>
							</div>
						</div>
					</div>

					<div class="col-sm-12">
						<div class="form-group">
							<label class="col-xs-4 control-label">Основная группа</label>
							<div class="col-xs-8">
                            	<select name="customer[customer_group_id]" class="form-control" >
									{if !$disable_no_group}
									<option value="0">&nbsp;</option>
									{/if}
									{foreach $customer_group as $cg}
										{$selected= $customer.customer_group_id == $cg.id}
										<option value="{$cg.id}" {if $selected}selected{/if}>{$cg.name}</option>
									{/foreach}									
                                </select>
							</div>
						</div>
					</div>

					<div class="col-sm-12">
						<div class="form-group">
							<label class="col-xs-4 control-label">Дополнительные группы</label>
							<div class="col-xs-8">	
								{if $customer.extra_group}
									{$extra_group='|'|explode:$customer.extra_group}
								{else}
									{$extra_group=[]}
								{/if}
                            	<select name="customer[extra_group]" multiple="multiple" class="form-control multiselect">
									{foreach $customer_extra_group as $cg}
										{$selected= $cg.id|in_array:$extra_group}
										<option value="{$cg.id}" {if $selected}selected{/if}>{$cg.name}</option>
									{/foreach}
                                </select>
							</div>
						</div>
					</div>
					
					
					<!-- физическое лицо -->
					<div class="page" name="page_customer_type_1">
                   
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <label class="col-xs-4 control-label">Фамилия</label>
                                    <div class="col-xs-8">
                                        <input name="customer[data][last_name]" name_position="0" type="text" class="form-control" value="{$customer.data.last_name|escape}">
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label class="col-xs-4 control-label">Имя</label>
                                    <div class="col-xs-8">
                                        <input name="customer[data][first_name]" name_position="1" type="text" class="form-control" value="{$customer.data.first_name|escape}">
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label class="col-xs-4 control-label">Отчество</label>
                                    <div class="col-xs-8">
                                        <input name="customer[data][patronymic]" name_position="2" type="text" class="form-control" value="{$customer.data.patronymic|escape}">
                                    </div>
                                </div>
								<div class="form-group">
									<label class="col-xs-4 control-label"></label>
									<div class="col-xs-8"></div>
								</div>
								<div class="form-group">
									<label class="col-xs-4 control-label">ИНН</label>
									<div class="col-xs-4">
										<input name="customer[data][inn]" type="text" class="form-control" value="{$customer.data.inn|escape}">
									</div>
								</div>
                            </div>

                    
					</div>
				
					<!-- юридическое лицо -->

					<div class="page" name="page_customer_type_2">
                        <div class="col-sm-12">
                            <div class="form-group">
                                <label class="col-xs-4 control-label">Название организации</label>
                                <div class="col-xs-8">
                                    <input name="customer[name]" type="text" class="form-control" value="{$customer.name|escape}">
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">ИНН</label>
                                <div class="col-xs-5">
                                    <input name="customer[data][inn]" type="text" class="form-control" value="{$customer.data.inn|escape}">
                                </div>
								<div class="col-xs-3">
									{if $autofill[1] && $autofill[1].active == '1'}
									<input name="autofill_org_details" type="button" class="btn btn-close pull-right" style="padding: 4px 10px;" value="Заполнить по ИНН">
									{/if}
								</div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">КПП</label>
                                <div class="col-xs-5">
                                    <input name="customer[data][kpp]" type="text" class="form-control" value="{$customer.data.kpp|escape}">
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">ОГРН</label>
                                <div class="col-xs-5">
                                    <input name="customer[data][ogrn]" type="text" class="form-control" value="{$customer.data.ogrn|escape}">
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">Юридический адрес</label>
                                <div class="col-xs-8">
                                    <input name="customer[data][ur_address]" type="text" class="form-control" value="{$customer.data.ur_address|escape}">
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">Почтовый адрес</label>
                                <div class="col-xs-8">
                                    <input name="customer[data][post_address]" type="text" class="form-control" value="{$customer.data.post_address|escape}">
                                </div>
                            </div>
							{if $customer_type[2].xf_invoice_address}
                            <div class="form-group">
                                <label class="col-xs-4 control-label">Адрес доставки счета</label>
                                <div class="col-xs-8">
                                    <input name="customer[data][invoice_address]" type="text" class="form-control" value="{$customer.data.invoice_address|escape}">
                                </div>
                            </div>
							{/if}
							{if $customer_type[2].xf_ur_address_structed}
								{$smarty.capture.ur_address_structed}
							{/if}
                        </div>
						{$smarty.capture.bank_fields}
                    </div>

					<!-- индивидуальный предприниматель -->
					<div class="page" name="page_customer_type_3">                  
                        <div class="col-sm-12">
                            <div class="form-group">
                                <label class="col-xs-4 control-label">Фамилия</label>
                                <div class="col-xs-8">
                                    <input name="customer[data][last_name]" name_position="0" type="text" class="form-control" value="{$customer.data.last_name|escape}">
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">Имя</label>
                                <div class="col-xs-8">
                                    <input name="customer[data][first_name]" name_position="1" type="text" class="form-control" value="{$customer.data.first_name|escape}">
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">Отчество</label>
                                <div class="col-xs-8">
                                    <input name="customer[data][patronymic]" name_position="2" type="text" class="form-control" value="{$customer.data.patronymic|escape}">
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">ИНН</label>
                                <div class="col-xs-5">
                                    <input name="customer[data][inn]" type="text" class="form-control" value="{$customer.data.inn|escape}">
                                </div>
								<div class="col-xs-3">
									{if $autofill[1] && $autofill[1].active == '1'}
									<input name="autofill_org_details" type="button" class="btn btn-close pull-right" style="padding: 4px 10px;" value="Заполнить по ИНН">
									{/if}
								</div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">ОГРНИП</label>
                                <div class="col-xs-5">
                                    <input name="customer[data][ogrnip]" type="text" class="form-control" value="{$customer.data.ogrnip|escape}">
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">Юридический адрес</label>
                                <div class="col-xs-8">
                                    <input name="customer[data][ur_address]" type="text" class="form-control" value="{$customer.data.ur_address|escape}">
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">Почтовый адрес</label>
                                <div class="col-xs-8">
                                    <input name="customer[data][post_address]" type="text" class="form-control" value="{$customer.data.post_address|escape}">
                                </div>
                            </div>
                        </div> 
						{if $customer_type[3].xf_invoice_address}
						<div class="form-group">
							<label class="col-xs-4 control-label">Адрес доставки счета</label>
							<div class="col-xs-8">
								<input name="customer[data][invoice_address]" type="text" class="form-control" value="{$customer.data.invoice_address|escape}">
							</div>
						</div>
						{/if}
						{if $customer_type[3].xf_ur_address_structed}
							{$smarty.capture.ur_address_structed}
						{/if}

						{$smarty.capture.bank_fields}
					</div>

					<!-- ==================================== -->


				</div>

				
			</div>	<!-- /modal-body -->
		
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="{if $customer.id == 0}Создать абонента{else}ОК{/if}" />
							<input name="btn_close" type="button" class="btn btn-close" value="{if $customer.id == 0}Отмена{else}Закрыть{/if}" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
