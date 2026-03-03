<div class="window" id="{$win_id}" ctl="web_menu_settings_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_settings">
				<input name="__trim_input" type="hidden" value="1" />
				<input name="profile_id" type="hidden" value="{$profile_id}">
				<input name="menu_id" type="hidden" value="{$menu_id}">
				{$settings= $profile_web_data[$menu_id]}
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Редактирование настроек раздела меню
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
					
{if $menu_id == '.support.settings.service_inet_auth'}
					<div class="row">
						<div class="col-xs-12">
							<ul name="settings_tablist" class="nav nav-tabs">
								<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_default]">Настройка подключения к Интернет</a></li>
							</ul>
							<div class="tab-content" style="margin:30px">
								<div class="tab-pane active form" name="tab_default">
								<div class="form-group">
									
									<div class="checkbox">
										<label>
											<input name="settings[data][show_settings_on_guest]" type="checkbox" value="1"
												   {if $settings.show_settings_on_guest}checked="checked"{/if}
												   >Автоматически отображать страницу &quot;Настройка подключения&quot; при входе в ЛК с гостевого IP адреса
										</label>
									</div>									
									
								</div>
								</div>
							</div>
						</div>
					</div>	
{else if $menu_id == '.support.settings.contract.customer_document_update'}
					<div class="row">
						<div class="col-xs-12">
							<ul name="settings_tablist" class="nav nav-tabs">
								<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_default]">Обновление данных документов абонента</a></li>
								<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_text]">Текст уведомления в ЛК</a></li>
							</ul>
							<div class="tab-content" style="margin:30px">
								<div class="tab-pane active form" name="tab_default">
								<div class="form-group">
									<div class="checkbox" style="margin-bottom:15px">
										<label>
											<input name="settings[data][show_update_document_page]" type="checkbox" value="1"
												   {if $settings.show_update_document_page}checked="checked"{/if}
												   >Автоматически отображать страницу при входе в ЛК (при необходимости обновления документов)
										</label>
									</div>	
								</div>
								<div class="form-group">
									<label class="control-label" style="margin-bottom:5px">Настройки для типа документа</label>
									<select name="customer_document_type" class="form-control">
										{foreach $customer_document_type as $id => $cdt}
										{if $id == '1' || $id == '2' || $id == '4'}
											<option value="{$id}">{$cdt.name}</option>
										{/if}
										{/foreach}
									</select>
								</div>
								{foreach $customer_document_type as $id => $cdt}
								{if $id == '1' || $id == '2' || $id == '4'}
									<div customer_document_type="{$id}" style="display:none">
										<div class="form-group">
											<div class="checkbox">
												<label>
													<input name="settings[data][{$id}][enabled]" type="hidden" value="0" >
													<input name="settings[data][{$id}][enabled]" type="checkbox" value="1"
														   {if $settings[{$id}].enabled}checked="checked"{/if}
														   >Разрешить предоставление документов данного типа
												</label>
											</div>
										</div>
										
										<div class="form-group">
											<label class="control-label" style="margin-bottom:5px">Режим ввода данных</label>
											{$im= $settings[{$id}].input_mode}
											<select name="settings[data][{$id}][input_mode]" class="form-control">
												<option value="1" {if $im == '1'}selected{/if}>Заполнение формы</option>
												<option value="2" {if $im == '2'}selected{/if}>Фото документов</option>
												<option value="3" {if $im == '3'}selected{/if}>Заполнение формы и фото документов</option>
												<option value="4" {if $im == '4'}selected{/if}>Заполнение формы и опционально фото документов</option>
											</select>
										</div>
										
										
									{if $id == '1'}
										<div class="form-group">
											<div class="checkbox">
												<label>
													<input name="settings[data][{$id}][autocheck]" type="checkbox" value="1"
														   {if $settings[{$id}].autocheck}checked="checked"{/if}
														   >Проверять существование документа по введенным данным через внешний сервис
												</label>
											</div>
										</div>
										<div class="form-group">
											<div class="checkbox">
												<label>
													<input name="settings[data][{$id}][stop_on_autocheck_fail]" type="checkbox" value="1"
														   {if $settings[{$id}].stop_on_autocheck_fail}checked="checked"{/if}
														   >Не принимать данные если проверка через внешний сервис не прошла
												</label>
											</div>									
										</div>
									{/if}
									</div>
								{/if}
								{/foreach}
									

								</div>
								<div class="tab-pane form" name="tab_text">
									<textarea name="settings[data][notification_text]" class="form-control" placeholder="по умолчанию"
									rows="10">{$settings.notification_text|escape}</textarea>
								</div>
							</div>
						</div>
					</div>	
{else if $menu_id == '.personal_account.autopay'}
					<div class="row">
						<div class="col-xs-12">
							<ul name="settings_tablist" class="nav nav-tabs">
								<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_default]">Настройки автоплатежа</a></li>
							</ul>
							<div class="tab-content" style="margin:30px">
								<div class="tab-pane active form" name="tab_default">
								<div class="form-group">
									<label class="control-label" style="margin-bottom:5px">Способ оплаты для выполнения автоплатежа</label>
									
										{if $settings.autopay_method == ''}{$settings.autopay_method= 'credit_card.sberbank'}{/if}
										<select name="settings[data][autopay_method]" class="form-control">
											{foreach $autopay_method as $id => $m}
											<option value="{$id}" {if $id == $settings.autopay_method}selected{/if}>{$m.name}</option>
											{/foreach}
										</select>
									
								</div>
								</div>
							</div>
						</div>
					</div>	
{else if $menu_id == '.personal_account.payment_history'}
					<div class="row">
						<div class="col-xs-12">
							<ul name="settings_tablist" class="nav nav-tabs">
								<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_default]">Настройки отображения истории платежей</a></li>
							</ul>
							<div class="tab-content" style="margin:30px">
								<div class="tab-pane active form" name="tab_default">
								<div class="row">
									<div class="col-xs-2 checkbox"></div>
									<div class="col-xs-8 checkbox">
									<input name="settings[data][payment_history_receipt_link]" type="hidden" value="0">
									<label>
									<input name="settings[data][payment_history_receipt_link]" type="checkbox"  {if $settings.payment_history_receipt_link == "1"}checked{/if} value="1"
									>
									Отображать ссылку на чек в истории платежей</label>
									</div>
								</div>
								<div class="row">
									<div class="col-xs-2 checkbox"></div>
									<div class="col-xs-8 checkbox">
									<input name="settings[data][payment_history_show_receipt]" type="hidden" value="0">
									<label>
									<input name="settings[data][payment_history_show_receipt]" type="checkbox"  {if $settings.payment_history_show_receipt == "1"}checked{/if} value="1"
									>
									Отображать отдельную вкладку &quot;Чеки&quot;</label>
									</div>
								</div>
								</div>
							</div>
						</div>
					</div>	
{else if $menu_id == '.support.post'}
					<div class="row">
						<div class="col-xs-12">
							<ul name="settings_tablist" class="nav nav-tabs">
								<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_faq]">Частые вопросы</a></li>
								<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_call]">Позвонить в поддержку</a></li>
							</ul>
							<div class="tab-content" style="margin-top:15px">
								<div class="tab-pane active form" name="tab_faq">
									<textarea name="settings[data][faq]" rows="8" class="form-control"
									>{$settings.faq|escape}</textarea>
									<br>
									<a class="link"><i class="fa fa-info-circle" style="padding-right:8px"></i>Пустая строка - разделитель информационных блоков</a>

								</div>
					
								<div class="tab-pane" name="tab_call">
									<textarea name="settings[data][call]" rows="8" class="form-control"
									>{$settings.call|escape}</textarea>
								</div>
							</div>
						</div>
					</div>	
{else if $menu_id == '.personal_account.new_payment'}
					<div class="row">
						<div class="col-xs-12">
							<ul name="settings_tablist" class="nav nav-tabs">
								<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_default]">Выбор "по умолчанию"</a></li>
							</ul>
							<div class="tab-content" style="margin-top:30px">
								<div class="tab-pane active form" name="tab_default">
									
									<div class="row">
										<div class="col-xs-12">
											<div class="form-group">
												<label class="col-xs-4 control-label">Способ оплаты</label>
												<div class="col-md-7 col-sm-7">
													{$payment_method=$profile_priv['.']['group']['personal_account']['group']['new_payment']['group']}
													</pre>
													<select name="settings[data][default_payment_method_id]" class="form-control">
														<option></option>
														{foreach $payment_method as $id => $pm}
															{if $pm.position < 1000}
															<option value="{$id}" {if $settings.default_payment_method_id == $id}selected{/if}>{$pm.name}</option>
															{/if}
														{/foreach}
													</select>
												</div>
											</div>
										</div>
									</div>

								</div>
							</div>
						</div>
					</div>	
			
			
{elseif $menu_id == '.personal_account.new_payment.credit_card' || $menu_id == '.personal_account.new_payment.qr' || $menu_id == '.personal_account.new_payment.emoney' || $menu_id == '.personal_account.new_payment.cash'}
			{$m='.'|@explode:$menu_id}{$payment_method=$m[3]}
					<div class="row">
						<div class="col-xs-12">
							<ul name="settings_tablist" class="nav nav-tabs">
								<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_default]">Выбор "по умолчанию"</a></li>
							</ul>
							<div class="tab-content" style="margin-top:30px">
								<div class="tab-pane active form" name="tab_default">
									
									<div class="row">
										<div class="col-xs-12">
											<div class="form-group">
												<label class="col-xs-4 control-label">Сервис оплаты</label>
												<div class="col-md-7 col-sm-7">
													
													{$payment_service=$profile_priv['.']['group']['personal_account']['group']['new_payment']['group'][$payment_method]['group']}
													<select name="settings[data][default_payment_service_id]" class="form-control">
														<option></option>
														{foreach $payment_service as $id => $ps}
															<option value="{$id}" {if $settings.default_payment_service_id == $id}selected{/if}>{$ps.name}</option>
														{/foreach}
													</select>
												</div>
											</div>
										</div>
									</div>

								</div>
							</div>
						</div>
					</div>	
{elseif $menu_id|strstr:'.personal_account.new_payment.'}
					<div class="row">
						<div class="col-xs-12">
							<ul name="settings_tablist" class="nav nav-tabs">
								<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_default]">Конфигурации сервиса приема платежей &laquo;{$payment_service['name']}&raquo;</a></li>
							</ul>
							<div class="tab-content" style="margin-top:30px">
								<div class="tab-pane active form" name="tab_default">
									
									<div class="row">
										<div class="col-xs-12">
											<table class="table table-frame table-hover" >
												<thead>
												<tr>
													<td style="width: 1px"></td>
													<td>Описание</td>
													<td>Тип платежа</td>
													<td style="width: 1px">№</td>
												</tr>
												</thead>
												<tbody name="settings_table_container">
													{foreach $payment_type as $p}
														{$pt[$p.id]= $p.name}
													{/foreach}
													{if !$settings.id}{foreach $module_config.payment_service as $id => $ps}{$settings.id=[$id]}{break}{/foreach}{/if}
													{foreach $module_config.payment_service as $id => $ps}
													{if $ps.payment_type_id}{$payment_type_id=$ps.payment_type_id}{else}{$payment_type_id=1004}{/if}
													<tr>
														<td><input name="settings[data][id][]" type="checkbox" value="{$id}" 
															{if $id|in_array:$settings.id}checked{/if}></td>
														<td>{$ps.info}</td>
														<td>{$pt[$payment_type_id]}</td>
														<td>{$id}</td>
													</tr>
													{/foreach}
												</tbody>
											</table>
										</div>
									</div>

								</div>
							</div>
						</div>
					</div>	
{/if}

				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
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
