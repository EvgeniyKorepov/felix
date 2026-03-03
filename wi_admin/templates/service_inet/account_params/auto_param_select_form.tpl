{include file="common/i18n/i18n.tpl"}

<div class="window" ctl="auto_param_select_form">
	<div class="modal-dialog modal-md2">
		<div class="modal-content">
		<form name="fm_auto_param_select">
			<input type="hidden" name="scheme_id" value="{$scheme_id}">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<a name="update_guest_list" class="btn btn-link pull-right" style="padding: 3px 50px 0 0;"><i class="fa fa-refresh fa-green"></i>Обновить</a>
				<h4 class="modal-title">
				Выбор гостевых данных для заполнения параметров подключения
				</h4>
			</div>

			<div class="modal-body form-horizontal">				
				<div class="row form-inner-lr">
					<div class="col-md-12 col-sm-12">
						{if $service_inet_scheme && $service_inet_scheme.autoconnect}
						{$ac=$service_inet_scheme.autoconnect}
							{if in_array('use_guest_session', $ac)}
							<div class="form-group">
								<div class="col-xs-12">
									<div class="form-section-name2">Гостевые сессии (RADIUS)</div>
									<table class="table table-frame table-hover">
										<thead>
											<tr>
												<td width="1px"></td><td>Гостевой IP</td><td>MAC</td><td>User-Name</td><td>Session-ID</td><td>NAS-IP</td><td>Дата / время начала</td>
											</tr>
										</thead>
										<tbody>
										{foreach $service_inet_session as $s}
											<tr>
												<td>
													<input type="radio" session name="guest_id" value="{$s.id}">
												</td>
												<td>{$s.framed_ip}</td>
												<td>{$s.mac}</td>
												<td>{$s.user_name}</td>
												<td>{$s.acct_session_id}</td>
												<td>{$s.nas_ip}</td>
												<td>{$s.start_time|date_format:$i18n.date_format.datetime_sec}</td>
											</tr>
										{/foreach}
										</tbody>
									</table>
									
								</div>
							</div>
							{/if}
							{if in_array('use_guest_lease', $ac)}
							<div class="form-group">								
								<div class="col-xs-12">
									<div class="form-section-name2">Гостевые доступы (DHCP)</div>
									<table class="table table-frame table-hover">
										<thead>
											<tr>
												<td width="1px"></td><td>Гостевой IP</td><td>MAC</td><td width="50%"></td>
											</tr>
										</thead>
										<tbody>
										{foreach $dhcp_lease as $s}
											<tr>
												<td>
													<input type="radio" lease name="guest_id" value="{$s.id}">
												</td>
												<td>{$s.ip}</td>
												<td>{$s.mac}</td>
												<td></td>
											</tr>
										{/foreach}
										</tbody>
									</table>
								</div>
							</div>
							{/if}
						{/if}
					</div>
				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="Выбрать" disabled/>
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
