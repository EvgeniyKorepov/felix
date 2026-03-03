
<div ctl="customer_portal_account_table_view">

	<div class="col-lg-6 col-md-12 form-section">
		<div class="form-section-name">Доступ в Личный кабинет</div>
	
		<div class="form-group">
			<div class="col-xs-12">
				{if $customer_portal_account}
				<table class="table table-frame">
					<thead>
					<tr>
						<td>Логин</td><td>Профиль</td><td>Доступ</td>{if $account|@count > 1}<td>Учетная запись</td>{/if}<td></td>
					</tr>
					</thead>
				
					{foreach $customer_portal_account as $cpa}
					<tr>
						<td>
							{$cpa.login}
						</td>
						<td>
							{$profile[$cpa.profile_id].name}
						</td>
						<td>
							{if $cpa.active == 1}
								<i class="fa fa-circle status-ok"></i>
							{else}
								<i class="fa fa-circle-o status-inactive"></i>
							{/if}
							&nbsp;{$account_active[$cpa.active]}
						</td>
						{if $account|@count > 1}
						<td>
							{if $cpa.account_id == 0}Все{else}
								{foreach $account as $a}
									{if $a.id == $cpa.account_id}
										{if $a.name}{$a.name}{else}{if $a.account_type}{$account_type[$a.account_type].name}{/if}{/if}
									{/if}
								{/foreach}
							{/if}
						</td>
						{/if}
						<td>
							<a name="edit_customer_portal_account" customer_portal_account_id="{$cpa.id}" class="pull-right">
								<i class="fa fa-pencil-square-o"></i>
							</a>
						</td>
					</tr>
					{/foreach}
		
				</table>
				{/if}
			</div>

			<div class="col-xs-12" style="margin-top: -10px;">
				<a name="add_customer_portal_account"><i class="fa fa-plus fa-green"></i>Добавить доступ в Личный кабинет</a>
			</div>
		</div>
	</div>
</div>


