{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}

		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Внешние обработчики
			</div>
		</div>
		<div class="form-group" ctl="service_custom_module_edit_page">


			<table class="table table-frame table-hover" >
				<thead>
				<tr>
					<td width="30px">ID</td>
					<td>Название</td>
					<td width="400px">Обработчик</td>
					<td width="1px"></td>
				</tr>
				</thead>
				<tbody name="settings_table_container">
					{foreach $module_config.custom_handler as $id => $h}
					<tr>
						<td>
							{$id}
						</td>
						<td>
							{$h.name|escape}
                        </td>
						<td>
							{$h.filename|escape}
                        </td>
						<td><a name="edit_custom_handler" class="btn-link" index="{$id}"><i class="fa fa-pencil"></i></a></td>
					</tr>
					{/foreach}
				</tbody>
			</table>

			<a name="add_custom_handler" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить внешний обработчик</a>
			
			

        </div>


{/block}