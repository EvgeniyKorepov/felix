{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Сервисы приема платежей
			</div>
		</div>
		<div class="form-group" ctl="pm_sber_online_module_edit_page">
			<table class="table table-frame table-hover" >
				<thead>
				<tr>
					<td>Тип платежа</td>
                    <td>Описание</td>
                    <td>Сервер приема платежей</td>
                    <td>URL-путь</td>
                    <td>Доменное имя</td>
					<td width="1px"></td>
				</tr>
				</thead>
				<tbody name="settings_table_container">
					{foreach $payment_type as $p}
						{$pt[$p.id]= $p.name}
					{/foreach}
						{$pt['0']= 'Вычисляемое значение'}
					{foreach $module_config.payment_service as $id => $ps}
					{$server=$payment_server[$ps.payment_server_id]}
					{if $ps.payment_type_id != ''}{$payment_type_id=$ps.payment_type_id}{else}{$payment_type_id=1001}{/if}
					<tr>
						<td>{$pt[$payment_type_id]}</td>
						<td>{$ps.info}</td>
						{assign var="listen" value=":"|explode:$server.listen}
						<td>{if $server}http{if $server.protocol == 'https'}s{/if}://{$server.listen}{if !$listen[1]}:8000{/if}{/if}</td>
						<td>{if $ps.url_path}{$ps.url_path}{else}любой{/if}</td>
						<td>{if $ps.domain}{$ps.domain}{else}любое{/if}</td>

						<td><a name="edit_payment_service" class="btn-link" index="{$id}"><i class="fa fa-pencil"></i></a></td>
					</tr>
					{/foreach}
				</tbody>
			</table>

			<a name="add_payment_service" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить сервис приема платежей</a>

		</div>
{/block}