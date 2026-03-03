{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Список подключений к ИС СОРМ-3
			</div>
		</div>
		<div class="form-group" ctl="sorm_module_edit_page">

				<table class="table table-frame table-hover" >
					<thead>
					<tr>
						<td style="width:250px">Название</td>
						<td>Тип оборудования</td>
						<td>Режим выгрузки</td>
						<td width="1px"></td>
					</tr>
					</thead>
					<tbody name="settings_table_container">
						{if !$module_config.sorm_system && $module_config.system_type}
							{$module_config.sorm_system['00']= $module_config}
						{/if}
						{foreach $module_config.sorm_system as $id => $ss}{$id_=$id}
						<tr>
							<td>{if $ss.name}{$ss.name|escape}{else}ИС СОРМ-3{/if}</td>
							<td>{$sorm_system_type[$ss.system_type].name|escape}</td>
							<td>
								{if $ss.customer_group}
								Выгружаемые группы абонентов:<br>
								<ul>
								{$cg=[]}{foreach $ss.customer_group as $id}{$cg[$id-0]=1}{/foreach}
								{if $cg[0]}<li>Без группы</li>{/if}
								{foreach $customer_group as $g}{if $cg[$g.id]}<li>{$g.name|escape}</li>{/if}{/foreach}
								</ul>
								{/if}
								{if $ss.upload_ip_ranges}
								Выгружаемые IP-адреса:<br>
								<p>{$ss.upload_ip_ranges}</p>
								{/if}
								{if !$ss.customer_group && !$ss.upload_ip_ranges}
								Все абоненты
								{/if}
								
							</td>
							<td><a name="edit_sorm_system" class="btn-link" index="{$id_}"><i class="fa fa-pencil"></i></a></td>
						</tr>
						{/foreach}
					</tbody>
				</table>

				<a name="add_sorm_system" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить подключение к ИС СОРМ-3</a>
			
        </div>

{/block}