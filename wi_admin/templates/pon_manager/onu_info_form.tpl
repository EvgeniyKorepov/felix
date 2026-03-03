<div id="{$win_id}" class="window" ctl="onu_info_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">


<form name="fm_onu_info_form" autocomplete="off">
	<input name="onu[pon_device_id]" type="hidden" value="{$onu.pon_device_id}" />
	<input name="onu[serial_number]" type="hidden" value="{$onu.serial_number}" />
	<input name="onu[mac]" type="hidden" value="{$onu.mac}" />
	<input name="onu[onu_index][rack]" type="hidden" value="{$onu.onu_index.rack}" />
	<input name="onu[onu_index][slot]" type="hidden" value="{$onu.onu_index.slot}" />
	<input name="onu[onu_index][port]" type="hidden" value="{$onu.onu_index.port}" />
	<input name="onu[onu_index][onu_number]" type="hidden" value="{$onu.onu_index.onu_number}" />
	<input name="onu[onu_index][onu_id]" type="hidden" value="{$onu.onu_index.onu_id}" />
	<input name="pon_device_model_id" type="hidden" value="{$pon_device_model_id}" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Абонентский терминал <span style="margin-left:15px;">{*{$onu.onu_index.rack}/*}{if $onu.onu_index.slot >= 0}{$onu.onu_index.slot}&nbsp;/&nbsp;{/if}{$onu.onu_index.port}&nbsp;:&nbsp;{$onu.onu_index.onu_number}</span>
				</h4>
				
			</div>

			<div class="modal-body form-horizontal">
				<div class="row" style="padding: 15px;">
					<div class="col-xs-12" >
						<table class="table table-frame" name="onu_info_table">
							<tbody>
								<tr><td width="32%">Статус:</td><td><span name="state"></span><a reboot class="btn btn-link pull-right" confirm="Вы действительно хотите выполнить перезагрузку данного абонентского терминала ?"><i class="fa fa-power-off"></i>Перезагрузка</a></td></tr>
								<tr><td>Тип:</td><td><span name="type"></span><i class="comment" name="type_comment" style="margin-left:30px;"></i></td></tr>
								{if $pon_device_model_id == 101 || $pon_device_model_id == 102 || $pon_device_model_id == 103 || $pon_device_model_id == 201 || $pon_device_model_id == 301 || $pon_device_model_id == 401 || $pon_device_model_id == 501}{* ELTEX LTP || ZTE || HUAWEI || CDATA GPON || BDCOM GPON *}
								<tr><td>Серийный номер:</td><td><span name="serial_number"></span><i class="comment" name="serial_number_comment" style="margin-left:30px;"></i></td></tr>
								{/if}
								{if $pon_device_model_id == 111 || $pon_device_model_id == 112 || $pon_device_model_id == 411 || $pon_device_model_id == 412 || $pon_device_model_id == 511 || $pon_device_model_id == 611}{* ELTEX LTE || CDATA EPON || BDCOM EPON || VSOL EPON *}
								<tr><td>MAC:</td><td name="mac"></td></tr>
								{/if}
								<tr><td>Адрес подключения:</td><td><span name="address"></span>
									<a fiber_link style="display: none"><i class="fa fa-map-marker"></i></a>
									<a card_link style="display: none"><i class="fa fa-address-card-o"></i></a></td></tr>
								<tr><td>Описание:</td><td><span name="descr"></span><a edit_descr style="padding:0 5px;"><i class="fa fa-pencil"></i></a><i name="description" class="comment"></i></td></tr>
								{if $pon_device_model_id == 201 || $pon_device_model_id == 301 || $pon_device_model_id == 401 || $pon_device_model_id == 411}{* ZTE || HUAWEI || CDATA  *}
									{if $pon_device_model_id == 301 || $pon_device_model_id == 412}
										<tr><td>Аппаратная версия:</td><td name="hardware_version"></td></tr>
										<tr><td>Программная версия:</td><td name="software_version"></td></tr>
									{/if}
									{if $pon_device_model_id == 201 || $pon_device_model_id == 301}
										<tr><td>Линейный профиль:</td><td name="line_profile"></td></tr>
										<tr><td>Сервисный профиль:</td><td name="service_profile"></td></tr>
									{/if}
								<tr><td>Время работы:</td><td name="online_duration"></td></tr>
								{/if}
								{if $pon_device_model_id == 101 || $pon_device_model_id == 102 || $pon_device_model_id == 103 || $pon_device_model_id == 401}{* ELTEX LTP *}
								{if $pon_device_model_id == 101 || $pon_device_model_id == 102  || $pon_device_model_id == 103  || $pon_device_model_id == 401}<tr><td>Аппаратная версия:</td><td name="hardware_version"></td></tr>{/if}
								<tr><td>Программная версия:</td><td name="software_version"></td></tr>
									{if $pon_device_model_id == 401}
										<tr><td>Уровень сигнала (Tx):</td><td name="signal_level_onu_tx"></td></tr>
									{/if}
								<tr><td>Уровень сигнала (Rx):</td><td name="signal_level_onu_rx"></td></tr>
								{/if}
								
								{if $pon_device_model_id == 111 || $pon_device_model_id == 112}{* ELTEX LTE*}
								<tr><td>Аппаратная версия:</td><td name="hardware_version"></td></tr>
								<tr><td>Программная версия:</td><td name="software_version"></td></tr>
								<tr><td>Уровень сигнала (Rx):</td><td name="signal_level_onu_rx"></td></tr>
								{/if}
								{if $pon_device_model_id == 411 || $pon_device_model_id == 412}{* CDATA EPON *}
								<!--tr><td>Время работы:</td><td name="online_duration"></td></tr-->
								<tr><td>Аппаратная версия:</td><td name="hardware_version"></td></tr>
								<tr><td>Программная версия:</td><td name="software_version"></td></tr>
								<tr><td>Уровень сигнала (Tx):</td><td name="signal_level_onu_tx"></td></tr>
								<tr><td>Уровень сигнала (Rx):</td><td name="signal_level_onu_rx"></td></tr>
								{/if}
								{if $pon_device_model_id == 501 || $pon_device_model_id == 511}{* BDCOM *}
								{if $pon_device_model_id == 501}
								<tr><td>Время работы:</td><td name="online_duration"></td></tr>
								{/if}
								<tr><td>Аппаратная версия:</td><td name="hardware_version"></td></tr>
								<tr><td>Программная версия:</td><td name="software_version"></td></tr>
								<tr><td>Уровень сигнала (Tx):</td><td name="signal_level_onu_tx"></td></tr>
								<tr><td>Уровень сигнала (Rx):</td><td name="signal_level_onu_rx"></td></tr>
								{/if}
								{if $pon_device_model_id == 611}{* VSOL EPON *}
								<tr><td>Время работы:</td><td name="online_duration"></td></tr>
								<tr><td>Аппаратная версия:</td><td name="hardware_version"></td></tr>
								<tr><td>Программная версия:</td><td name="software_version"></td></tr>
								<tr><td>Уровень сигнала (Tx):</td><td name="signal_level_onu_tx"></td></tr>
								<tr><td>Уровень сигнала (Rx):</td><td name="signal_level_onu_rx"></td></tr>
								{/if}

								{if $pon_device_model_id == 101 || $pon_device_model_id == 102 || $pon_device_model_id == 103 || $pon_device_model_id == 201 || $pon_device_model_id == 301 || $pon_device_model_id == 401 || $pon_device_model_id == 411 || $pon_device_model_id == 412 || $pon_device_model_id == 501 || $pon_device_model_id == 511 || $pon_device_model_id == 611}{* ELTEX LTP || ZTE || HUAWEI || CDATA || BDCOM || VSOL *}
								<tr><td>Длина оптического кабеля:</td><td name="onu_distance"></td></tr>
								{/if}
								{if $pon_device_model_id == 101 || $pon_device_model_id == 102 || $pon_device_model_id == 611}
								<tr><td>Температура ONU:</td><td name="temperature"></td></tr>
								{/if}
								<!--tr><td>pon_device_model_id:</td><td name="pon_device_model_id">{$pon_device_model_id}</td></tr-->
								<tr><td>OLT:</td><td><a pon_device_link class="btn btn-link pull-left" style=";padding:0" pon_device_id="{$onu.pon_device_id}"><i class="fa fa-server" style="margin-right:8px"></i>{$pon_device.name|escape}{if $pon_device.comment} <i class="comment" style="display: inline-block;">{$pon_device.comment|escape}</i>{/if}</a>
									{if {$pon_device.url}}
									<a pon_device_url target="_blank" href="{$pon_device.url}" ><i class="fa fa-external-link"></i></a>
									{/if}
									</td></tr>
							</tbody>
						</table>
					</div>
					<div class="col-xs-12" >

					{if $pon_device_model_id == 101 || 
						$pon_device_model_id == 102 || 
						$pon_device_model_id == 103}{*=================================== ELTEX LTP =============================*}
						<ul name="onu_tablist" class="nav nav-tabs">
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_history]">История</a></li>
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_ports]">Порты</a></li>
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_mac_table]">MAC адреса</a></li>
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_counters]">Трафик</a></li>
							<li name="refresh" class="pull-right"><a class="btn btn-link pull-right"><i name="spinner2" class="fa fa-refresh fa-green"></i>Обновить</a></li>
						</ul>
						<div class="tab-content tab-content-frame" style="padding-right: 0;" style="padding-right: 0;">
							<div class="tab-pane" name="tab_history">
								<table class="table table-bordered table-frame table-hover" name="history">
									<thead>
									<tr>
										<td style="width:10px">#</td>
										<td style="width:120px">Время подключения</td>
										<td style="width:120px">Время отключения</td>
										<td style="width:120px">Причина отключения</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>
							<div class="tab-pane" name="tab_ports">
								<table class="table table-bordered table-frame table-hover" name="ports">
									<thead>
									<tr>
										<td style="width:40px">#</td>
										<td style="width:120px">Состояние</td>
										<td style="width:120px">Скорость</td>
										<td style="width:120px">Дуплекс</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>
							<div class="tab-pane" name="tab_mac_table">
								<table class="table table-bordered table-frame table-hover" name="mac_table">
									<thead>
									<tr>
										<td style="width:120px">MAC адрес</td>
										<td style="width:120px">VLAN</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>
							<div class="tab-pane" name="tab_counters">
								<pre name="counters"></pre>
							</div>

						</div>
					{/if}

						
					{if $pon_device_model_id == 111 || 
						$pon_device_model_id == 112}{*=================================== ELTEX LTE =============================*}
						<ul name="onu_tablist" class="nav nav-tabs">
							
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_ports]">Порты</a></li>
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_mac_table]">MAC адреса</a></li>
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_profiles]">Профили</a></li>
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_history]">История</a></li>
							<!--li><a data-toggle="tab" data-target="#{$win_id} [name=tab_counters]">Трафик</a></li-->
							
							<li name="refresh" class="pull-right"><a class="btn btn-link pull-right"><i name="spinner2" class="fa fa-refresh fa-green"></i>Обновить</a></li>
						</ul>
						<div class="tab-content tab-content-frame" style="padding-right: 0;" style="padding-right: 0;">
							<div class="tab-pane" name="tab_ports">
								<table class="table table-bordered table-frame table-hover" name="ports">
									<thead>
									<tr>
										<td style="width:40px">#</td>
										<td style="width:120px">Состояние</td>
										<td style="width:120px">Скорость</td>
										<td style="width:120px">Дуплекс</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>
							<div class="tab-pane" name="tab_mac_table">
								<table class="table table-bordered table-frame table-hover" name="mac_table">
									<thead>
									<tr>
										<td style="width:80px">Порт</td>
										<td>MAC</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>
							<div class="tab-pane" name="tab_profiles">
								<table class="table table-bordered table-frame table-hover" name="profiles">
									<thead>
									<tr>
										<td style="width:160px">Тип профиля</td>
										<td>Название профиля</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>
							<div class="tab-pane" name="tab_history" style="max-height: 350px; overflow-y: scroll">
								<table class="table table-bordered table-frame table-hover table-stripped" name="history">
									<thead>
									<tr>
										<td style="width:130px">Дата/Время</td>
										<td>Запись</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>
							<div class="tab-pane" name="tab_counters">
								<pre name="counters"></pre>
							</div>

						</div>
					{/if}
								
					
					{if $pon_device_model_id == 201}{*=================================== ZTE ===================================*}
						<ul name="onu_tablist" class="nav nav-tabs">
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_signal_level]">Уровень сигнала</a></li>
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_history]">История</a></li>
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_ports]">Порты</a></li>
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_mac_table]">MAC адреса</a></li>
							<li name="refresh" class="pull-right"><a class="btn btn-link pull-right"><i name="spinner2" class="fa fa-refresh fa-green"></i>Обновить</a></li>
						</ul>

						<div class="tab-content tab-content-frame" style="padding-right: 0;" style="padding-right: 0;">

							<div class="tab-pane" name="tab_signal_level">
								<table class="table table-bordered table-frame table-hover" name="signal_level">
									<thead>
									<tr>
										<td></td>
										<td style="width:29%">OLT</td>
										<td style="width:29%">ONU</td>
										<td style="width:29%">Затухание</td>
									</tr>
									</thead>
									<tbody>
										<tr>
											<td>UP</td>
											<td name="olt_rx"></td><td name="onu_tx"></td><td name="up_attenuation"></td>
										</tr>
										<tr>
											<td>DOWN</td>
											<td name="olt_tx"></td><td name="onu_rx"></td><td name="down_attenuation"></td>
										</tr>
									</tbody>
								</table>
							</div>

							<div class="tab-pane" name="tab_history">
								<table class="table table-bordered table-frame table-hover" name="history">
									<thead>
									<tr>
										<td style="width:10px">#</td>
										<td style="width:120px">Время авторизации</td>
										<td style="width:120px">Время отключения</td>
										<td style="width:120px">Причина отключения</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>
							
							<div class="tab-pane" name="tab_ports">
								<table class="table table-bordered table-frame table-hover" name="ports">
									<thead>
									<tr>
										<td style="width:120px">Интерфейс</td>
										<td style="width:120px">Состояние</td>
										<td style="width:120px">Скорость</td>
										<td style="width:120px">Дуплекс</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>


							<div class="tab-pane" name="tab_mac_table">
								<table class="table table-bordered table-frame table-hover" name="mac_table">
									<thead>
									<tr>
										<td style="width:120px">MAC адрес</td>
										<td style="width:120px">VLAN</td>
										<td style="width:120px">Порт ONU</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>
						</div>
					</div>
					{/if}

					
					
					{if $pon_device_model_id == 301}{*=================================== HUAWEI ===================================*}
						<ul name="onu_tablist" class="nav nav-tabs">
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_signal_level]">Уровень сигнала</a></li>
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_history]">История</a></li>
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_ports]">Порты</a></li>
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_mac_table]">MAC адреса</a></li>
							<li name="refresh" class="pull-right"><a class="btn btn-link pull-right"><i name="spinner2" class="fa fa-refresh fa-green"></i>Обновить</a></li>
						</ul>

						<div class="tab-content tab-content-frame" style="padding-right: 0;">

							<div class="tab-pane" name="tab_signal_level">
								<table class="table table-bordered table-frame table-hover" name="signal_level">
									<thead>
									<tr>
										<td></td>
										<td style="width:29%">OLT</td>
										<td style="width:29%">ONU</td>
										<td style="width:29%">Затухание</td>
									</tr>
									</thead>
									<tbody>
										<tr>
											<td>UP</td>
											<td name="olt_rx"></td><td name="onu_tx"></td><td name="up_attenuation"></td>
										</tr>
										<tr>
											<td>DOWN</td>
											<td name="olt_tx"></td><td name="onu_rx"></td><td name="down_attenuation"></td>
										</tr>
									</tbody>
								</table>
							</div>

							<div class="tab-pane" name="tab_history">
								<table class="table table-bordered table-frame table-hover" name="history">
									<thead>
									<tr>
										<td style="width:10px">#</td>
										<td style="width:120px">Время авторизации</td>
										<td style="width:120px">Время отключения</td>
										<td style="width:120px">Причина отключения</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>
							
							<div class="tab-pane" name="tab_ports">
								<table class="table table-bordered table-frame table-hover" name="ports">
									<thead>
									<tr>
										<td style="width:10px">#</td>
										<td style="width:120px">Тип&nbsp;порта</td>
										<td style="width:120px">Состояние</td>
										<td style="width:120px">Скорость</td>
										<td style="width:120px">Дуплекс</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>


							<div class="tab-pane" name="tab_mac_table">
								<table class="table table-bordered table-frame table-hover" name="mac_table">
									<thead>
									<tr>
										<td style="width:120px">MAC адрес</td>
										<td style="width:120px">VLAN</td>
										<td style="width:120px">Порт ONU</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>
						</div>
					</div>
					{/if}
					
					{if $pon_device_model_id == 401 || $pon_device_model_id == 412
						}{*=================================== CDATA FD16,FD11 =============================*}
						<ul name="onu_tablist" class="nav nav-tabs">
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_ports]">Порты</a></li>
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_mac_table]">MAC адреса</a></li>
							<li name="refresh" class="pull-right"><a class="btn btn-link pull-right"><i name="spinner2" class="fa fa-refresh fa-green"></i>Обновить</a></li>
						</ul>
						<div class="tab-content tab-content-frame" style="padding-right: 0;">
							<div class="tab-pane" name="tab_ports">
								<table class="table table-bordered table-frame table-hover" name="ports">
									<thead>
									<tr>
										<td style="width:10px">#</td>
										<td style="width:120px">Тип&nbsp;порта</td>
										<td style="width:120px">Состояние</td>
										<td style="width:120px">Скорость</td>
										<td style="width:120px">Дуплекс</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>

							<div class="tab-pane" name="tab_mac_table">
								<table class="table table-bordered table-frame table-hover" name="mac_table">
									<thead>
									<tr>
										<td style="width:80px">VLAN</td>
										<td>MAC</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>
						</div>
					{/if}
					
					{if $pon_device_model_id == 411}{*=================================== CDATA FD12 =============================*}
						<ul name="onu_tablist" class="nav nav-tabs">
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_ports]">Порты</a></li>
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_mac_table]">MAC адреса</a></li>
							<li name="refresh" class="pull-right"><a class="btn btn-link pull-right"><i name="spinner2" class="fa fa-refresh fa-green"></i>Обновить</a></li>
						</ul>
						<div class="tab-content tab-content-frame" style="padding-right: 0;">
							<div class="tab-pane" name="tab_ports">
								<table class="table table-bordered table-frame table-hover" name="ports">
									<thead>
									<tr>
										<td style="width:10px">#</td>
										<td style="width:120px">Тип&nbsp;порта</td>
										<td style="width:120px">Состояние</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>
							<div class="tab-pane" name="tab_mac_table">
								<table class="table table-bordered table-frame table-hover" name="mac_table">
									<thead>
									<tr>
										<td style="width:80px">VLAN</td>
										<td>MAC</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>

						</div>
					{/if}
					
				
					{if $pon_device_model_id == 501}{*=================================== BDCOM GPON =============================*}
						<ul name="onu_tablist" class="nav nav-tabs">
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_ports]">Порты</a></li>
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_mac_table]">MAC адреса</a></li>
							<li name="refresh" class="pull-right"><a class="btn btn-link pull-right"><i name="spinner2" class="fa fa-refresh fa-green"></i>Обновить</a></li>
						</ul>
						<div class="tab-content tab-content-frame" style="padding-right: 0;">
							<div class="tab-pane" name="tab_ports">
								<table class="table table-bordered table-frame table-hover" name="ports">
									<thead>
									<tr>
										<td style="width:10px">#</td>
										<td style="width:120px">Тип&nbsp;порта</td>
										<td style="width:120px">Состояние</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>

							<div class="tab-pane" name="tab_mac_table">
								<table class="table table-bordered table-frame table-hover" name="mac_table">
									<thead>
									<tr>
										<td style="width:80px">VLAN</td>
										<td>MAC</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>
						</div>
					{/if}
				

					{if $pon_device_model_id == 511}{*=================================== BDCOM GEPON =============================*}
						<ul name="onu_tablist" class="nav nav-tabs">
							<!--li><a data-toggle="tab" data-target="#{$win_id} [name=tab_ports]">Порты</a></li-->
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_mac_table]">MAC адреса</a></li>
							<li name="refresh" class="pull-right"><a class="btn btn-link pull-right"><i name="spinner2" class="fa fa-refresh fa-green"></i>Обновить</a></li>
						</ul>
						<div class="tab-content tab-content-frame" style="padding-right: 0;">
							<!--div class="tab-pane" name="tab_ports">
								<table class="table table-bordered table-frame table-hover" name="ports">
									<thead>
									<tr>
										<td style="width:10px">#</td>
										<td style="width:120px">Тип&nbsp;порта</td>
										<td style="width:120px">Состояние</td>
										<td style="width:120px">Скорость</td>
										<td style="width:120px">Дуплекс</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div-->

							<div class="tab-pane" name="tab_mac_table">
								<table class="table table-bordered table-frame table-hover" name="mac_table">
									<thead>
									<tr>
										<td style="width:80px">VLAN</td>
										<td>MAC</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>
						</div>
					{/if}

				
					{if $pon_device_model_id == 611}{*=================================== VSOL GEPON =============================*}
						<ul name="onu_tablist" class="nav nav-tabs">
							<!--li><a data-toggle="tab" data-target="#{$win_id} [name=tab_ports]">Порты</a></li-->
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_mac_table]">MAC адреса</a></li>
							<li name="refresh" class="pull-right"><a class="btn btn-link pull-right"><i name="spinner2" class="fa fa-refresh fa-green"></i>Обновить</a></li>
						</ul>
						<div class="tab-content tab-content-frame" style="padding-right: 0;">
							<!--div class="tab-pane" name="tab_ports">
								<table class="table table-bordered table-frame table-hover" name="ports">
									<thead>
									<tr>
										<td style="width:10px">#</td>
										<td style="width:120px">Тип&nbsp;порта</td>
										<td style="width:120px">Состояние</td>
										<td style="width:120px">Скорость</td>
										<td style="width:120px">Дуплекс</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div-->

							<div class="tab-pane" name="tab_mac_table">
								<table class="table table-bordered table-frame table-hover" name="mac_table">
									<thead>
									<tr>
										<td style="width:80px">VLAN</td>
										<td>MAC</td>
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>
						</div>
					{/if}
				
					
					
				</div>
				<div name="spinner" style="display:none;padding-top: 250px;"><i class="fa fa-refresh fa-spin fa-3x fa-fw"></i></div>
			</div>	<!-- /modal-body -->
				
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<a edit_config class="btn btn-link pull-left" style="margin-left: 4px;"><i class="fa fa-wrench"></i>Конфигурация ONU</a>
							<a replace_onu class="btn btn-link pull-left" style="margin-left: 4px;"><i class="fa fa-exchange"></i>Замена ONU</a>
						</div>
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