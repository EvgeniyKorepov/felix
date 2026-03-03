
<div name="account_service_frame" ctl="service_microimpuls_account_service" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="service_id" value="{$service_id}" >

    <ul name="account_service_tablist" class="nav nav-tabs">
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_lifestream_data]">Данные с сервера Microimpuls Smarty</a></li>
		<li name="refresh_service_info" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
    </ul>

    <div class="tab-content">
        <div class="tab-pane" name="tab_lifestream_data">		
	        <div class="row form-inner">
				<div class="col-md-6 col-sm-12">
					<table class="table table-frame table-info">
						<thead>
							<tr>
								<td colspan="2">Данные аккаунта</td>
							</tr>
						</thead>
						<tbody>
							{if $microimpuls_account}
							{$ma= $microimpuls_account}
							<tr>
								<td>ID</td>
								<td style="width: 200px;">{$ma.id}</td>
							</tr>
							<tr>
								<td>Абонемент</td>
								<td>{$ma.abonement}</td>
							</tr>
							<tr>
								<td>Статус</td>
								<td>{if $ma.active == '1'}
									<i class="fa fa-circle status-active" style="margin-right:10px;"></i> Активен
									{else}
									<i class="fa fa-circle status-block" style="margin-right:10px;"></i>
									Заблокирован
									{/if}
								</td>
							</tr>
							<tr>
								<td>Дата регистрации</td>
								<td>{$ma.created_at}</td>
							</tr>
							<tr>
								<td>Дата последней активности</td>
								<td>{$ma.last_active}</td>
							</tr>


							{else}
							<tr>
								<td><i class="fa fa-exclamation-triangle" style="margin-right:10px;color: red;"></i>Ошибка: {$error.error_message}</td>
							</tr>
							{/if}
						</tbody>
					</table>
				</div>
				
				<div class="col-md-6 col-sm-12">
					{if $microimpuls_account}
					{$ma= $microimpuls_account}
					<table class="table table-frame table-info">
						<thead>
							<tr>
								<td>Подключенные тарифы</td><td style="width: 1px">ID</td>
							</tr>
						</thead>
						<tbody>
							{foreach $ma.tariffs as $tariff_id}
							<tr>
								<td>{foreach $tariff as $t}{if $t.id == $tariff_id}{$t.name|escape}{/if}{/foreach}
								</td>
								<td>{$tariff_id}</td>
							</tr>
							{/foreach}
						</tbody>
					</table>
					{/if}
				</div>
				
				<div class="col-xs-12">
					<table class="table table-frame">
						<thead>
							<tr>
								<td colspan="6">Список привязанных устройств</td>
							</tr>
							<tr>
								<td>ID</td>
								<td>Тип</td>
								<td>UID / MAC</td>
								<td>Серийный номер</td>
								<td>Дата регистрации</td>
								<td>Базовое</td>
							</tr>
						</thead>
						<tbody>
							{foreach $ma.devices as $d}
							<tr>
								<td>{$d.id}</td>
								<td>{$d.system_name|escape}</td>
								<td>{$d.device_uid|escape}</td>
								<td>{$d.serial_number|escape}</td>
								<td>{$d.created_at|escape}</td>
								<td>{if $dis_basic == '1'}Да{else}-{/if}</td>
							</tr>
							{/foreach}
						</tbody>
					</table>
				</div>
			</div>
		</div>


	</div>

</div>