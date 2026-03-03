
<div name="account_service_frame" ctl="service_iptvportal_account_service" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="service_id" value="{$service_id}" >

    <ul name="account_service_tablist" class="nav nav-tabs">
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_lifestream_data]">Данные с сервера IPTVPORTAL Middleware</a></li>
		<li name="refresh_service_info" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
    </ul>

    <div class="tab-content">
        <div class="tab-pane" name="tab_lifestream_data">		
	        <div class="row form-inner">
				<div class="col-md-6 col-sm-12">
					<table class="table table-frame table-info">
						<thead>
							<tr>
								<td colspan="2">Данные абонента</td>
							</tr>
						</thead>
						<tbody>
							{if $subscriber}
							{$s=$subscriber[0]}
							<tr>
								<td style="width: 250px;">ID</td>
								<td>{$s[0]}</td>
							</tr>
							<tr>
								<td>Логин</td>
								<td>{$s[1]}</td>
							</tr>
							<tr>
								<td>Абонент</td>
								<td>{$s[2]} {$s[3]} {$s[4]}</td>
							</tr>
							<tr>
								<td>Комментарий</td>
								<td>{$s[5]}</td>
							</tr>
							<tr>
								<td>Системный профиль</td>
								<td>{if $s[6]}
									{foreach $sprofile as $sp}
										{if $sp.id == $s[6]}{$sp.name|escape}{/if}
									{/foreach}
									{else}не задан{/if}</td>
							</tr>
							<tr>
								<td>Макс. терминалов</td>
								<td>{if $s[7]}{$s[7]}{else}без ограничений{/if}</td>
							</tr>
							<tr>
								<td>Отключен</td>
								<td>{if $s[8]}Да{else}Нет{/if}</td>
							</tr>

							{else}
							<tr>
								<td><i class="fa fa-exclamation-triangle" style="margin-right:10px;color: red;"></i>Ошибка: {$error.error}</td>
							</tr>
							{/if}
						</tbody>
						{if $iptvportal_config[$iptvportal_config_id].name != ''}
						<thead>
							<tr>
								<td colspan="2">Подключение к серверу IPTVPORTAL Middleware</td>
							</tr>
						</thead>
						<tbody>
							<tr>
								<td>Название</td>
								<td>{$iptvportal_config[$iptvportal_config_id].name|escape}</td>
							</tr>
						</tbody>
						{/if}						

					</table>
				</div>
				<div class="col-md-6 col-xs-12">
					<table class="table table-frame">
						<thead>
							<tr>
								<td>Подключенные пакеты каналов</td>
								<td style="width: 80px;text-align:right">ID</td>
								<td style="width:30px"></td>
							</tr>
						</thead>
						<tbody>
							{if $subscriber_package}
							{foreach $subscriber_package as $s}
							<tr>
								<td><i class="fa fa-circle status-active" style="margin-right:10px;"></i>{$s[1]}</td>
								<td style="text-align:right">{$s[0]}</td>
								<td></td>
							</tr>
							{/foreach}
							{else}
							<tr>
								<td colspan="3"><i class="fa fa-exclamation-triangle" style="margin-right:10px;color: red;"></i>Нет подключенных пакетов каналов</td>
							</tr>
							{/if}
						</tbody>
					</table>
				</div>
				<div class="col-md-6 col-xs-12">
					<table class="table table-frame">
						<thead>
							<tr>
								<td colspan="2">Терминалы</td><td style="width: 80px;text-align:right">ID</td>
								<td style="width:30px">
									{if $terminal}
									<a name="del_terminal" class="pull-right" terminal_id="0" confirm="Вы действительно хотите удалить ВСЕ терминалы ?"><i class="fa fa-remove"></i></a>
									{/if}
								</td>
							</tr>
						</thead>
						<tbody>
							{if $terminal}
							{foreach $terminal as $t}
							<tr>
								<td style="width: 1px"><i class="fa fa-television"></i></td><td>Тип: <b>{$t[5]}</b><br>
								IP: {$t[1]}, &nbsp;&nbsp;&nbsp;MAC: {$t[2]}{if $t[3]} <b>отключен</b>{/if}<br>
								{if {$t[6]}}Прошивка: {$t[6]}<br>{/if}
								{if $t[4]}Комментарий: {$t[4]}<br>{/if}
								{if $t[7]}Время регистрации: {$t[7]|regex_replace:"/\..*/":""}<br>{/if}
								{if $t[8]}Время последней авторизации: {$t[8]|regex_replace:"/\..*/":""}<br>{/if}
								</td>
								<td>{$t[0]}</td>
								<td>
									<a name="del_terminal" class="pull-right" terminal_id="{$t[0]}" confirm="Вы действительно хотите удалить терминал ID: {$t[0]} ?"><i class="fa fa-remove"></i></a>
								</td>
							</tr>
							{/foreach}
							{else}
							<tr>
								<td colspan="3"><i class="fa fa-info-circle" style="margin-right:10px;color: #006dcf;"></i>Нет зарегистрированных терминалов</td>
							</tr>
							{/if}
						</tbody>
					</table>
				</div>
			</div>
		</div>


	</div>

</div>