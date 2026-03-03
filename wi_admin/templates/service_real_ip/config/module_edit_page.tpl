{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Пулы IP-адресов для услуги &laquo;Реальный IP-адрес&raquo;
			</div>
		</div>
		<div class="form-group" ctl="service_real_ip_module_edit_page">
			<table class="table table-frame table-hover" >
				<thead>
				<tr>
					<td>Локальные IP-адреса</td>
                    <td>Внешние IP-адреса</td>
                    <td>Комментарий</td>
					<td width="1px"></td>
				</tr>
				</thead>
				<tbody name="settings_table_container">
					{foreach $module_config.ip_pool as $p}
					<tr>
						<td>{if $p.local_ip}{$p.local_ip|replace:"\n":'<br>'}{else}0.0.0.0/0{/if}</td>
						<td>{$p.real_ip|replace:"\n":'<br>'}</td>
						<td>{$p.comment}</td>
						<td><a name="edit_ip_pool" class="btn-link" index="{$p@index}"><i class="fa fa-pencil"></i></a></td>
					</tr>
					{/foreach}
				</tbody>
			</table>

			<a name="add_ip_pool" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить пул IP-адресов</a>

		</div>
{/block}