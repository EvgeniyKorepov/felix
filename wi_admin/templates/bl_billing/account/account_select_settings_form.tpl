
{assign var=column value=$admin_settings.account_select.column}

{assign var=columns
value=[
	'customer.id' => 'ID абонента',
	'customer.date_add' => 'Дата создания',
	'customer.name' => 'Абонент',
	'customer.contact' => 'Контактная информация',
	'customer_group.name' => 'Группа',
	'connection.address.name' => 'Адрес подключения',
	'connection.connection_type' => 'Тип подключения',
	'connection.params' => 'Оборудование',
	'personal_account.num' => 'Лицевой счет',
	'personal_account.balance' => 'Баланс ЛС',
	'contract.num' => 'Договор',
	'account_type' => 'Учетная запись',
	'block' => 'Статус',
	'account.pricelist.name' => 'Прайс-лист',
	'account_tariff.tariff.name' => 'Тариф',
	'account_tariff.next_tariff.name' => 'Следующий тариф',
	'account_tariff.billing_period' => 'Расчетный период',
	'account_tariff.billing_period.time_left' => 'До окончания периода',
	'params' => 'Подключение к услугам'
]}

<div class="window" ctl="account_select_settings_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
		<form name="fm_settings">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Настройки отображения результатов
				</h4>
			</div>


			<div class="modal-body form-horizontal">				

				<div class="row">
					<div class="col-xs-12">
						<div class="form-group">
							<label class="col-xs-4 control-label">Отображаемые столбцы</label>
							<div class="col-xs-7">
								<div class="panel panel-default form-control" style="height:auto;">
									<div class="panel-body">
										{foreach $columns as $id => $name}
											{$hidden=($id=='customer.contact' && !$admin_session.admin_priv['BL_BILLING.CUSTOMER_CONTACT.GET_LIST'])}
											{if $hidden}{continue}{/if}
										
											<div class="checkbox">
												<label>
													<input name="account_select[column][{$id}]" 
													type="checkbox" value="1" {if $column[$id]}checked="checked"{/if}
														   >{$name}
												</label>
											</div>
											{if $id == 'account.pricelist.name'}
												{$id= 'account.pricelist.change'}
												<div class="checkbox" style="margin-left:50px;">
													<label>
														<input name="account_select[column][{$id}]" 
														type="checkbox" value="1" {if $column[$id]}checked="checked"{/if}>Изменить
													</label>
												</div>
											{/if}
											{if $id == 'account_tariff.next_tariff.name'}
												{$id= 'account_tariff.next_tariff.change'}
												<div class="checkbox" style="margin-left:50px;">
													<label>
														<input name="account_select[column][{$id}]" 
														type="checkbox" value="1" {if $column[$id]}checked="checked"{/if}>Изменить
													</label>
												</div>
											{/if}
											{if $id == 'account_tariff.billing_period'}
												{$id= 'account_tariff.billing_period.change'}
												<div class="checkbox" style="margin-left:50px;">
													<label>
														<input name="account_select[column][{$id}]" 
														type="checkbox" value="1" {if $column[$id]}checked="checked"{/if}>Изменить
													</label>
												</div>
											{/if}
										{/foreach}
									</div>
								</div>
							</div>
						</div>
					</div>

					<div class="col-xs-12">

						<div class="collapse-ctl" expanded="0">
							<a>Параметры &laquo;по умолчанию&raquo;<i class="fa fa-chevron-down"></i></a>
						</div>
						<div class="collapse-data" style="padding-top:25px;">

							<div class="form-group">
								<label class="col-xs-4 control-label">Записей на странице</label>
								<div class="col-xs-7">
									<select name="account_select[default_limit_rows]" class="form-control">
										{foreach array(10,20,100,200,500) as $i}
											<option value="{$i}" 
												{if $i == $admin_settings.account_select.default_limit_rows}selected{/if} >
												{if $i}{$i}{else}все записи{/if}
											</option>
										{/foreach}
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Сортировка по столбцу</label>
								<div class="col-xs-7">
									<select name="account_select[default_sort]" class="form-control">
										{foreach $columns as $id => $name}
											<option value="{$id}" 
												{if $id == $admin_settings.account_select.default_sort}selected{/if} >
												{$name}
											</option>
										{/foreach}
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Направление сортировки</label>
								<div class="col-xs-7">
									<select name="account_select[default_sort_desc]" class="form-control">
										<option value="0" 
											{if $admin_settings.account_select.default_sort_desc == 0}selected{/if}>
											По возрастанию
										</option>
										<option value="1"
										{if $admin_settings.account_select.default_sort_desc == 1}selected{/if}>
											По убыванию
										</option>
									</select>
								</div>
							</div>
						
						</div>
					</div>
				</div>


			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="OK" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>