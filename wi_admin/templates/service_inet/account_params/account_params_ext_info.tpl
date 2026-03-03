
{include file="common/i18n/i18n.tpl"}

<div class="window" ctl="service_inet_account_params_ext_info" id="{$win_id}">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
		<form>
			{$ap=$account_params}

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Дополнительная информация
				</h4>
			</div>

			<div class="modal-body form-horizontal">				
				<ul name="ext_info_tablist" class="nav nav-tabs">
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_network_settings]">Сетевые настройки</a></li>
					{if $ap.dhcp_lease}
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_dhcp]">DHCP</a></li>
					{/if}
					<li name="refresh_ext_info" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
				</ul>
				<div class="tab-content">

					<div class="tab-pane" name="tab_network_settings">		
						<div class="row form-inner">
							
							<table class="table table-frame table-info">
								<thead>
									<tr><td colspan="2">Сетевые настройки</td></tr>
								</thead>
								<tbody>
									<tr>
										<td width="30%">IP-адрес</td><td>{$ap.params.ip}</td>
									</tr>
									<tr>
										<td>Маска подсети</td><td>{$ap.subnet.netmask}</td>
									</tr>
									<tr>
										<td>Шлюз</td><td>{$ap.subnet.gateway}</td>
									</tr>
									{if $ap.params.real_ip}
									<tr>
										<td>Внешний IP-адрес</td><td>{$ap.params.real_ip}</td>
									</tr>
									{/if}
								</tbody>
								{if $ap.subnet.comment != '' || $ap.subnet.vlan != 0}
								<thead>
									<tr><td colspan="2">Дополнительно</td></tr>
								</thead>
								<tbody>
								{if $ap.subnet.comment != ''}
								<tr>
									<td>Комментарий</td><td>{$ap.subnet.comment}</td>
								</tr>
								{/if}
								{if $ap.subnet.vlan != 0}
								<tr>
									<td>VLAN</td><td>{$ap.subnet.vlan}</td>
								</tr>
								{/if}
								</tbody>
								{/if}

							</table>
						</div>
					</div>

					<div class="tab-pane" name="tab_dhcp">		
						<div class="row form-inner">
							<table class="table table-frame table-info">
								<thead>
									<tr><td colspan="2">Параметры аренды IP-адреса</td></tr>
								</thead>
								<tbody>
									{$l=$ap.dhcp_lease}
									<tr>
										<td width="30%">Выданный IP-адрес</td><td>{$l.ip}</td>
									</tr>
									<tr>
										<td>MAC</td><td>{$l.mac}</td>
									</tr>
									<tr>
										<td>Дата начала аренды</td><td>{$l.starts|date_format:$i18n.date_format.datetime_sec}</td>
									</tr>
									<tr>
										<td>Дата последнего продления</td><td>{if $l.renew}{$l.renew|date_format:$i18n.date_format.datetime_sec}{/if}</td>
									</tr>
									<tr>
										<td>Дата окончания аренды</td><td>{$l.ends|date_format:$i18n.date_format.datetime_sec}</td>
									</tr>
								</tbody>
							</table>
						</div>
					</div>
					
				</div>
				
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
