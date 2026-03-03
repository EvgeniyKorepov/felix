{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Сервисы приема платежей
			</div>
		</div>
		<div class="form-group" ctl="pm_qiwi_wallet_module_edit_page">
			<table class="table table-frame table-hover" >
				<thead>
				<tr>
					<td>Тип платежа</td>
                    <td>Описание</td>
                    <td>ID Проекта</td>
                    <td>API ID</td>
					<td width="1px"></td>
				</tr>
				</thead>
				<tbody name="settings_table_container">
					{foreach $payment_type as $p}
						{$pt[$p.id]= $p.name}
					{/foreach}
					{foreach $module_config.payment_service as $id => $ps}
					{$server=$payment_server[$ps.payment_server_id]}
					{if $ps.payment_type_id}{$payment_type_id=$ps.payment_type_id}{else}{$payment_type_id=1003}{/if}
					<tr>
						<td>{$pt[$payment_type_id]}</td>
						<td>{$ps.info}</td>
						<td>{$ps.prv_id}</td>
						<td>{$ps.api_id}</td>

						<td><a name="edit_payment_service" class="btn-link" index="{$id}"><i class="fa fa-pencil"></i></a></td>
					</tr>
					{/foreach}
				</tbody>
			</table>

			<a name="add_payment_service" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить сервис приема платежей</a>

		</div>
		
		<div class="row">
			<div class="col-sm-12">
				<div class="form-group" >
					<label class="col-xs-6 control-label">Период синхронизации с серверами Visa QIWI Wallet (сек)</label>
					<div class="col-xs-2">
						<input name="module_config[update_period]" type="text" class="form-control"
						value="{$module_config.update_period}"
						placeholder="60"
						validate="positive"
						>
					</div>
				</div>
			</div>
		</div>

{/block}