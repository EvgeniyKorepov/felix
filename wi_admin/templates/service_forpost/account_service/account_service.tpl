
<div name="account_service_frame" ctl="service_forpost_account_service" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="service_id" value="{$service_id}" >

    <ul name="account_service_tablist" class="nav nav-tabs">
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_lifestream_data]">Данные с сервера &laquo;ФОРПОСТ&raquo;</a></li>
		<li name="refresh_service_info" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
    </ul>

    <div class="tab-content">
        <div class="tab-pane" name="tab_lifestream_data">		
	        <div class="row form-inner">
				<div class="col-md-6 col-sm-12">
					<table class="table table-frame table-info">
						<thead>
							<tr>
								<td colspan="2">Параметры аккаунта</td>
							</tr>
						</thead>
						{$a=$forpost_account}
						{if $a}
						<tbody>
							<tr>
								<td style="width: 250px;">ID аккаунта</td>
								<td>{$a['ID']}</td>
							</tr>
							<tr>
								<td>Имя</td>
								<td>{$a['Name']|escape}</td>
							</tr>
							<tr>
								<td>Номер счета</td>
								<td>{$a['ContractNumber']|escape}</td>
							</tr>
							<tr>
								<td>Статус аккаунта</td>
								<td>
									{if $a['IsActive'] == 1}
									<i class="fa fa-circle account-block-0"></i>Активен (запись камер ведется)
									{else if $a['IsActive'] == 0}
									<i class="fa fa-circle account-block-1"></i>Заблокирован (запись камер не ведется)
									{else}
									<i class="fa fa-circle account-block-4"></i>Неизвестный статус
									{/if}
								</td>
							</tr>
							<tr>
								<td>Доступ в ЛК</td>
								<td>
									{if $a['IsLoginLocked'] == 0}
									<i class="fa fa-circle account-block-0"></i>Открыт
									{else if $a['IsLoginLocked'] == 1}
									<i class="fa fa-circle account-block-1"></i>Заблокирован
									{else}
									<i class="fa fa-circle account-block-4"></i>Неизвестное значение
									{/if}
								</td>
							</tr>
							<tr>
								<td>Дата создания</td>
								<td>
									{$a['CreationDate']}
								</td>
							</tr>
							<tr>
								<td>Максимальное количество камер</td>
								<td>
									{$a['MaxCameraCount']}
								</td>
							</tr>
							<tr>
								<td>Длительность хранения записей</td>
								<td>
									{$q=$a['Quota']}
									{if $q % 86400 == 0}{$q / 86400} дней
									{else if $q % 1440 == 0}{$q / 1440} часов
									{else if $q % 60 == 0}{$q / 60} минут
									{else if $q > 0}{$q} секунд
									{else}без хранения
									{/if}
								</td>
							</tr>
							<tr>
								<td>Максимальное количество пользователей</td>
								<td>
									{$a['MaxLoginCount']}
								</td>
							</tr>
						</tbody>
						{else}
						<tbody>
							<tr>
								<td><i class="fa fa-exclamation-triangle" style="margin-right:10px;color: red;"></i>Учетная запись с ExternalID: <b>{$account_id}</b> не найдена</td>
							</tr>
						</tbody>
						{/if}

					</table>
				</div>
				<div class="col-md-6 col-xs-12">
					<table class="table table-frame">
						<thead>
							<tr>
								<td colspan="2">Ограничение на число одновременных просмотров камеры</td>
							</tr>
						</thead>
							{$ap=[
								'MaxCameraOnlineTranslationCount' => 'Всеми пользователями (в реальном времени)',
								'MaxCameraArchivalTranslationCount' => 'Всеми пользователями (из архива)',
								'MaxCameraUserOnlineTranslationCount' => 'Одним пользователем (в реальном времени)',
								'MaxCameraUserArchivalTranslationCount' => 'Одним пользователем (из архива)'
							]}
						<tbody>
							{foreach $ap as $name => $label}
							<tr>
								<td>{$label|escape}</td>
								<td>
									{$a[$name]}
								</td>
							</tr>
							{/foreach}
						</tbody>
					</table>
				</div>
				<div class="col-md-6 col-xs-12">
					<table class="table table-frame">
						<thead>
							<tr>
								<td colspan="4">Подключенные камеры</td>
							</tr>
						</thead>
						{if $forpost_cameras}
							<thead>
								<tr>
									<td>ID</td>
									<td>Обозначение</td>
									<td>IP/домен:Порт</td>
									<td>Статус</td>
								</tr>
							</thead>
							<tbody>
							{foreach $forpost_cameras as $c}
								<tr>
									<td>{$c['ID']}</td>
									<td>{$c['Name']}</td>
									<td>{$c['IPOrDomain']}:{$c['Port']}</td>
									<td>{if $c['IsActive'] == 1}<i class="fa fa-circle account-block-0"></i>Активна
										{else $c['IsActive'] == 0}<i class="fa fa-circle account-block-4"></i>Отключена
										{/if}
									</td>
								</tr>
							{/foreach}
							</tbody>
						{else}
							<tbody>
								<tr>
									<td><i class="fa fa-info-circle" style="margin-right:10px;color: #006dcf;"></i>Нет подключенных камер</td>
								</tr>
							</tbody>
						{/if}
					</table>
				</div>

			</div>
		</div>


	</div>

</div>