<div name="fm_admin_extra" class="form-horizontal" ctl="bl_billing_admin_extra_edit" >

	<div class="form-group">
		<label class="col-xs-1 control-label"></label>
		<div class="col-xs-10">
			<div class="checkbox">
				<label>
					<input name="admin_extra[customer_group_limit]" type="hidden" value="{if $admin_id == -1}0{else}1{/if}" />
					<input name="admin_extra[customer_group_limit]" {if $admin_id == -1}disabled{/if} 
					type="checkbox" value="0" {if !$admin_extra.customer_group_limit}checked{/if} >Доступны все группы абонентов
				</label>
			</div>
		</div>
	</div>
	
	<div class="form-group" name="customer_group_table" {if !$admin_extra.customer_group_limit}style="display:none"{/if}>
		<label class="col-xs-1 control-label"></label>
		<div class="col-xs-10">
			<table class="table table-bordered table-shadow" style="margin-top:15px">
				<thead>
					<tr>
						<td>Доступные группы абонентов</td>
					</tr>
				</thead>
				<tbody>
					<tr>
						<td>
							<div class="checkbox">
								<label>
									<input name="admin_extra[customer_group][0]"
									type="checkbox" value="1" {if $admin_extra.customer_group[0]}checked{/if} >Без группы
								</label>
							</div>
						</td>
					</tr>
					{foreach $customer_group as $g}
					<tr>
						<td>
							<div class="checkbox">
								<label>
									<input name="admin_extra[customer_group][{$g.id}]" 
									type="checkbox" value="1" {if $admin_extra.customer_group[$g.id]}checked{/if} >{$g.name|escape}{if $g.comment}<i class="comment">{$g.comment|escape}</i>{/if}
								</label>
							</div>
						</td>
					</tr>
					{/foreach}
				</tbody>
			</table>
			<input type="hidden" name="admin_extra[customer_group][-]" value="0">
		</div>
	</div>



</div>