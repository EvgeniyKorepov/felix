{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Список контрольно-кассовых терминалов (ККТ)
			</div>
		</div>
		<div class="form-group" ctl="agent_receipt_module_edit_page">
			<table class="table table-frame table-hover" >
				<thead>
				<tr>
					<td style="width: 100px">ID</td>
					<td style="width: 30%">Название</td>
					<td>Типы платежей</td>
					<td width="1px"></td>
				</tr>
				</thead>
				<tbody name="settings_table_container">
					{foreach $module_config.gateway as $id => $g name=gateway}
					<tr>
						<td>{$id}</td>
						<td>{$g.name|escape}</td>
						<td>
						{$payment_type_=[]}
						{foreach $payment_type as $pt}
							{$payment_type_[$pt.id]=$pt}
						{/foreach}												
							{foreach $g.payment_type as $pt_id_str}
							{if $pt_id_str == ''}{continue}{/if}
							{$pt_arr= ':'|explode:$pt_id_str}
							{$pt_id=$pt_arr[0]}
							{if $pt_arr|@count > 1}{$pat_id=$pt_arr[1]}{else}{$pat_id=0}{/if}
							
							{$payment_type_[$pt_id].name}{if $pat_id != 0} ({$personal_account_type[$pat_id].name|escape}){/if}{if !$pt_id_str@last},<br> {/if}
						{/foreach}
						</td>
						<td><a name="edit_gateway" class="btn-link" index="{$id}"><i class="fa fa-pencil"></i></a></td>
					</tr>
					{/foreach}
				</tbody>
			</table>

			<a name="add_gateway" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить ККТ</a>

		</div>
{/block}