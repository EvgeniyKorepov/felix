
<div name="account_service_frame" ctl="service_wink_account_service" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="service_id" value="{$service_id}" >

    <ul name="account_service_tablist" class="nav nav-tabs">
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_lifestream_data]">Подключенные подписки Wink</a></li>
		<li name="refresh_service_info" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
    </ul>

    <div class="tab-content">
        <div class="tab-pane" name="tab_lifestream_data">		
	        <div class="row form-inner">
				<div class="col-xs-12">
					<table class="table table-frame">
						<thead>
							<tr>
								<td>Статус подписки</td><td>Код тарифа Wink</td><td>Время синхронизации</td><td>Номер телефона</td><td>Подключение Wink</td>
							</tr>
						</thead>
						<tbody>
							{if $subscription}
							{foreach $subscription as $s}
							{$status_class='status-inactive'}
							{$status_name='-'}
							{if $s.sync_status == 0}{$status_class='status-inactive'}{$status_name='Не подключена'}
							{else if $s.sync_status == 1}{$status_class='status-active'}{$status_name='Подключена'}
							{else if $s.sync_status == -1}{$status_class='status-block'}{$status_name='Ошибка подключения'}
							{else if $s.sync_status == -2}{$status_class='status-block'}{$status_name='Ошибка отключения'}
							{/if}
							<tr>
								<td><i class="fa fa-circle {$status_class}" style="margin-right:10px;"></i>
									{$status_name}{if $s.sync_status < 0}{if $s.sync_attempt} ( число попыток: {$s.sync_attempt} ){/if}{if $s.sync_errstr}<br>{$s.sync_errstr}{/if}{/if}
								</td>
								<td>
									{$s.tariff_name|escape}
								</td>
								<td>
									{date("d.m.Y",$s.sync_timestamp)} <sup>	{date("H:i",$s.sync_timestamp)}</sup>
								</td>
								<td>
									{$s.phone}
								</td>
								<td>{$wink_config[$s.wink_config_id].name}</td>
							</tr>
							{/foreach}
							{else}
							<tr>
								<td colspan="3"><i class="fa fa-exclamation-triangle" style="margin-right:10px;color: red;"></i>Нет активных подписок</td>
							</tr>
							{/if}
						</tbody>
					</table>
				</div>
			</div>
		</div>


	</div>

</div>