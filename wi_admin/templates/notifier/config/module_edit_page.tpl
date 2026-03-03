{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div gateway_type="sms" style="margin-bottom: 60px;">
			<div class="form-group">
				<div class="catalog-page-header" style="padding-bottom:15px;">
					Шлюзы для рассылки SMS-уведомлений
				</div>
			</div>
			<div class="form-group" ctl="notifier_module_edit_page">
				<table class="table table-frame table-hover" >
					<thead>
					<tr>
						<td style="width:250px">Название шлюза</td>
						<td>Описание</td>
						<td width="1px"></td>
					</tr>
					</thead>
					<tbody name="settings_table_container">
						{foreach $module_config.sms_gateway as $id => $gw}
						<tr>
							<td {if $gw.default}style="font-weight:bold"{/if}>{$gw.name}</td>
							<td>{$gw.info|escape}</td>
							<td><a name="edit_sms_gateway" class="btn-link" index="{$id}"><i class="fa fa-pencil"></i></a></td>
						</tr>
						{/foreach}
					</tbody>
				</table>

				<a name="add_sms_gateway" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить шлюз для рассылки SMS-уведомлений</a>

			</div>
		</div>

		<div gateway_type="push" style="margin-bottom: 60px;">
			<div class="form-group">
				<div class="catalog-page-header" style="padding-bottom:15px;">
					Шлюзы для рассылки Push-уведомлений
				</div>
			</div>
			<div class="form-group" ctl="notifier_module_edit_page">
				<table class="table table-frame table-hover" >
					<thead>
					<tr>
						<td style="width:250px">Название шлюза</td>
						<td>Описание</td>
						<td width="1px"></td>
					</tr>
					</thead>
					<tbody name="settings_table_container">
						{foreach $module_config.push_gateway as $id => $gw}
						<tr>
							<td {if $gw.default}style="font-weight:bold"{/if}>{$gw.name}</td>
							<td>{$gw.info|escape}</td>
							<td><a name="edit_push_gateway" class="btn-link" index="{$id}"><i class="fa fa-pencil"></i></a></td>
						</tr>
						{/foreach}
					</tbody>
				</table>

				<a name="add_push_gateway" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить шлюз для рассылки Push-уведомлений</a>

			</div>
		</div>

		
		<div gateway_type="email" style="margin-bottom: 60px;">
			<div class="form-group">
				<div class="catalog-page-header" style="padding-bottom:15px;">
					Шлюзы для рассылки Email-уведомлений
				</div>
			</div>
			<div class="form-group" ctl="notifier_module_edit_page">
				<table class="table table-frame table-hover" >
					<thead>
					<tr>
						<td style="width:250px">Название шлюза</td>
						<td>Описание</td>
						<td width="1px"></td>
					</tr>
					</thead>
					<tbody name="settings_table_container">
						{foreach $module_config.email_gateway as $id => $gw}
						<tr>
							<td {if $gw.default}style="font-weight:bold"{/if}>{$gw.name}</td>
							<td>{$gw.info|escape}</td>
							<td><a name="edit_email_gateway" class="btn-link" index="{$id}"><i class="fa fa-pencil"></i></a></td>
						</tr>
						{/foreach}
					</tbody>
				</table>

				<a name="add_email_gateway" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить шлюз для рассылки Email-уведомлений</a>

			</div>
		</div>

		<div gateway_type="telegram" style="margin-bottom: 30px;">
			<div class="form-group">
				<div class="catalog-page-header" style="padding-bottom:15px;">
					Telegram-боты для рассылки уведомлений
				</div>
			</div>
			<div class="form-group" ctl="notifier_module_edit_page">
				<table class="table table-frame table-hover" >
					<thead>
					<tr>
						<td style="width:250px">Имя бота</td>
						<td>Описание</td>
						<td width="1px"></td>
					</tr>
					</thead>
					<tbody name="settings_table_container">
						{foreach $module_config.telegram_gateway as $id => $gw}
						<tr>
							<td {if $gw.default}style="font-weight:bold"{/if}>{$gw.name}</td>
							<td>{$gw.info|escape}</td>
							<td><a name="edit_telegram_gateway" class="btn-link" index="{$id}"><i class="fa fa-pencil"></i></a></td>
						</tr>
						{/foreach}
					</tbody>
				</table>

				<a name="add_telegram_gateway" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить Telegram-бота для рассылки уведомлений</a>

			</div>
		</div>


{/block}