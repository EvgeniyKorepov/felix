{function name=service_tree}
	{foreach $service as $s}
	<option service_class_id="{$s.service_class_id}" value="{$s.id}">{$s.name}{if $s.comment} {literal}{{/literal}{$s.comment}{literal}}{/literal}{/if}</option>
	{/foreach}
	{foreach $group|@sortby:"name" as $g}
	<optgroup label="{$g.name|escape}">
		{call name=service_tree group=$g.service_group service=$g.service}
	</optgroup>
	{/foreach}
{/function}


<div id="{$win_id}" class="window transparent" ctl="customer_notification_form">

	<div class="modal-dialog modal-sm">
		<div class="modal-content">
		<form name="fm_customer_notification" >
			<input name="__trim_input" type="hidden" value="1" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Оповещение абонентов
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row form-inner">
					<div class="col-sm-12">
						<div class="form-group">
							<label class="col-xs-4 control-label">Получатель</label>
							<div class="col-xs-8">
								<select name="notification[recipient_type]" class="form-control">
									{if $admin_session.admin_priv['BL_BILLING.CUSTOMER_MESSAGE.SEND_ONE']}
									<option value="1">Один абонент</option>
									{/if}
									{if $admin_session.admin_priv['BL_BILLING.CUSTOMER_MESSAGE.SEND_SELECTED']}
									<option value="2">Абоненты по выбранным адресам подключения</option>
									{/if}
									{if $admin_session.admin_priv['BL_BILLING.CUSTOMER_MESSAGE.SEND_ALL']}
									<option value="100">Все абоненты</option>
									{/if}
								</select>
							</div>
						</div>
					</div>
					<div class="col-sm-12" recipient_type="1" style="display:none">
						<div class="form-group">
							<label class="col-xs-4 control-label">Номер лицевого счета</label>
							<div class="col-xs-8">
								<input name="notification[personal_account]" class="form-control">
							</div>
						</div>
					</div>
					<div class="col-sm-12" recipient_type="2" style="display:none">
						<div class="form-group">
							<label class="col-xs-4 control-label">Адреса подключения</label>
							<input name="notification[address]" type="hidden">
							<div class="col-xs-8">
								<table class="table table-frame" style="margin-bottom:0;">
									<thead>
										<tr>
											<td> 
												<a name="add_notification_address" class="btn-link" style="float:right">
													<i class="fa fa-plus fa-green"></i>Добавить адрес
												</a>
											</td>
										</tr>
									</thead>
						
									<tbody name="address_table_container">
									</tbody>
								</table>
							</div>
						</div>
					</div>
					<div class="col-sm-12">
						<div class="form-group">
							<label class="col-xs-4 control-label">Способ оповещения</label>
							<div class="col-xs-8">
								<select name="notification[delivery]" class="form-control">
								{foreach $notify_delivery as $id => $nd}
									<option
										caption="{$nd.caption}"
										live_time="{$nd.live_time}"
										remove_previous="{$nd.remove_previous}"
										notify_flag="{$nd.notify_flag}"
										value="{$id}">{$nd.name}</option>
								{/foreach}
								</select>
							</div>
						</div>
					</div>
					{foreach $notify_delivery as $id => $nd}
					{if $nd.gateway}
					<div class="col-sm-12" gateway="{$id}" style="display:none">
						<div class="form-group">
							<label class="col-xs-4 control-label">Шлюз для рассылки</label>
							<div class="col-xs-8">
								<select name="notification[gateway]" class="form-control">
									<option value="">шлюз &quot;по умолчанию&quot;</option>
								{foreach $gateway[$id] as $id_ => $gw}
									<option value="{$id_}">{$gw}</option>
								{/foreach}
								</select>
							</div>
						</div>
					</div>
					{/if}
					{/foreach}
					<div class="col-sm-12" name="notify_flag" style="display:none">
						<div class="form-group">
							<label class="col-xs-4 control-label">Выбор номеров</label>
							<div class="col-xs-8">
								<select name="notification[notify_flag]" class="form-control">
									<option value="1">Только отмеченные &quot;Использовать для уведомлений&quot;</option>
									<option value="0">Любые доступные</option>
								</select>
							</div>
						</div>
					</div>
					<div class="col-sm-12" name="live_time" style="display:none">
						<div class="form-group">
							<label class="col-xs-4 control-label">Отображать до</label>
							<input name="notification[live_time]" type="hidden">
							<div class="col-xs-8">
								<div class="input-group" name="notification_live_time">
									<input name="live_time" type="text" class="form-control" value="">
									<span class="input-group-addon">
										<a><i class="fa fa-calendar"></i></a>
									</span>
								</div>
							</div>
						</div>
					</div>
					<div class="col-sm-12" name="remove_previous" style="display:none">
						<div class="form-group">
							<label class="col-xs-4 control-label"></label>
							<div class="col-xs-8">
								<label class="checkbox" style="margin-left:20px;margin-top:0">
									<input name="notification[remove_previous]" type="checkbox" value="1">Удалить предыдущие оповещения
								</label>
							</div>
						</div>
					</div>
					<div class="col-sm-12" name="caption" style="display:none">
						<div class="form-group">
							<label class="col-xs-4 control-label">Заголовок</label>
							<div class="col-xs-8">
								<input name="notification[caption]" class="form-control">
							</div>
						</div>
					</div>
					<div class="col-sm-12">
						<div class="form-group">
							<label class="col-xs-4 control-label">Текст оповещения</label>
							<div class="col-xs-8">
								<textarea name="notification[message]" rows="8" class="form-control"></textarea>
							</div>
						</div>
					</div>
					{if $service_group}
					<div class="col-sm-12">
						<input name="notification[service_id]" type="hidden">
						<div class="form-group">
							<label class="col-xs-4 control-label">Подключена услуга</label>
							<div class="col-xs-8">
								<select name="service_id" multiple="multiple" class="form-control multiselect">
									{call name=service_tree group=$service_group service=$service}
								</select>
							</div>
						</div>
					</div>
					{/if}

				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left" style="margin-left: 30px;">
							<label class="checkbox">
								<input name="notification_data_correct" type="checkbox">Параметры оповещения проверены
							</label>
						</div>
						<div class="pull-right">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="Запустить оповещение" disabled />						
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
