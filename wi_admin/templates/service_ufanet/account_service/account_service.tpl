
<div name="account_service_frame" ctl="service_ufanet_account_service" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="service_id" value="{$service_id}" >
	<input type="hidden" name="ufanet_config_id" value="{$ufanet_config_id}" >
	

    <ul name="account_service_tablist" class="nav nav-tabs">
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_lifestream_data]">Данные с сервера &laquo;Ufanet&raquo;</a></li>
		<li name="refresh_service_info" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
    </ul>

    <div class="tab-content">
        <div class="tab-pane" name="tab_lifestream_data">		
	        <div class="row form-inner">
				<div class="col-md-4 col-sm-12">
					<table class="table table-frame table-info">
						{$a=$ufanet_user}
						{if $a}
						<thead>
							<tr>
								<td colspan="2">Данные учетной записи пользователя</td>
							</tr>
						</thead>
						<tbody>
							<tr>
								<td style="width: 250px;">ID пользователя</td>
								<td>{$a['id']}</td>
							</tr>
							<tr>
								<td>Логин пользователя</td>
								<td>{$a['title']|escape}</td>
							</tr>
							<tr>
								<td>Номер телефона</td>
								<td>{$a['phone']|escape}</td>
							</tr>
							<tr>
								<td>Статус аккаунта</td>
								<td>
									{if $a['is_active']}
									<i class="fa fa-circle account-block-0"></i>Активен
									{else}
									<i class="fa fa-circle account-block-4"></i>Неактивен
									{/if}
								</td>
							</tr>
						</tbody>
						{/if}
						
						{if $ufanet_config[$ufanet_config_id].name != ''}
						<thead>
							<tr>
								<td colspan="2">Подключение к серверу Ufanet</td>
							</tr>
						</thead>
						<tbody>
							<tr>
								<td>Название</td>
								<td>{$ufanet_config[$ufanet_config_id].name|escape}</td>
							</tr>
						</tbody>
						{/if}	
					</table>
				</div>
				<div class="col-md-8 col-xs-12">
					<table class="table table-frame table-info">
						{$a=$ufanet_address}
						{if $a}
						<thead>
							<tr>
								<td>Адрес
									<a name="edit_ufanet_address" class="pull-right hidden">
										<i class="fa fa-pencil" style="margin-right:8px;"></i>
									</a>
								</td>
							</tr>							
						</thead>
						<tbody>
							{foreach $a.results as $r}
							<tr>
								<td>{$r['string_view']|escape} {if $r['porch'] || $r['floor']}({if $r['porch']}подъезд: {$r['porch']}{if $r['floor']}, {/if}{/if}{if $r['floor']}этаж: {$r['floor']}{/if}){/if}</td>
							</tr>
							{/foreach}
						{/if}
					</table>
					<div class="catalog-section-header">Доступные камеры</div>
					<table class="table table-frame">
						{$a=$ufanet_camera}
						{if $a}
						<thead>
							<tr>
								<td>Номер камеры</td>
								<td>Название</td>
								<td>Адрес</td>
								<td>Права</td>
								<td>Статус камеры</td>
								<td style="width:1px">
									<a name="del_all_camera_access" class="pull-right" confirm="Вы действительно хотите удалить доступ ко всем камерам ?"><i class="fa fa-remove"></i></a>
								</td>
							</tr>							
						</thead>
						<tbody>
							{foreach $a.results as $r}
							<tr>
								<td>{$r.camera_number}</td>
								<td>{$r.title|escape}</td>
								<td>{$r.address|escape}</td>
								<td>{if $r.permission == 'archive'}
									Просмотр online и архива
									{else if $r.permission == 'online'}
									Просмотр online
									{/if}
								</td>
								<td>
									{if $r['is_active']}
									<i class="fa fa-circle account-block-0"></i>Включена
									{else}
									<i class="fa fa-circle account-block-4"></i>Выключена
									{/if}
								</td>
								<td>
									<a name="del_camera_access" camera_id="{$r.camera_number}" class="pull-right" confirm="Вы действительно хотите удалить доступ к камере № {$r.camera_number} ?"><i class="fa fa-remove"></i></a>
								</td>
							</tr>
							{/foreach}
						{/if}
					</table>
					<a name="add_camera_access" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить доступ к камерам</a>
				</div>
				<div class="col-md-6 col-xs-12">
					<table class="table table-frame">
					</table>
				</div>

			</div>
		</div>


	</div>

</div>