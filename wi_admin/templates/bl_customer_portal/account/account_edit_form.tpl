<div class="window" ctl="customer_portal_account_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
		<form name="fm_customer_portal_account">
			<input name="customer_portal_account[id]" type="hidden" value="{$customer_portal_account.id}" />
			<input name="customer_portal_account[customer_id]" type="hidden" value="{$customer_portal_account.customer_id}" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
					{if $customer_portal_account.id}
					Доступ в Личный кабинет
					{else}
					Новый доступ в Личный кабинет
					{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal form-inner">

				<div class="row form-inner">
					<div class="col-md-12 col-lg-8">
						<div class="form-group">
							<label class="col-xs-4 control-label">Доступ</label>
							<div class="col-xs-8">
								<select name="customer_portal_account[active]" class="form-control" class_="form-control account-active-">
									{foreach $account_active as $id => $aa}	
									<option value="{$id}" {if $customer_portal_account.active == $id}selected{/if}>{$aa}</option>
									{/foreach}
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-4 control-label">Профиль</label>
							<div class="col-xs-8">
								<select name="customer_portal_account[profile_id]" class="form-control">
									{foreach $profile as $id => $p}
										{$selected= $customer_portal_account.profile_id == $id || ($customer_portal_account.id == 0 && $p.default)}
										{if $p.active || $selected}
										<option value="{$id}" {if $selected}selected{/if}>{$p.name}</option>
										{/if}
									{/foreach}
								</select>
							</div>
						</div>
						{if $account|@count > 1}
						<div class="form-group">
							<label class="col-xs-4 control-label">Учетная запись</label>
							<div class="col-xs-8">
								<select name="customer_portal_account[account_id]" class="form-control" class_="form-control">
									<option value="0">Все</option>
									{foreach $account as $a}	
									<option value="{$a.id}" {if $customer_portal_account.account_id == $a.id}selected{/if}>
										{if $a.name}{$a.name}{else}{if $a.account_type}{$account_type[$a.account_type].name}{/if}{/if}
									</option>
									{/foreach}
								</select>
							</div>
						</div>
						{else}
							<input name="customer_portal_account[account_id]" value="0" type="hidden" >	
						{/if}

						<div class="form-group">
							<label class="col-xs-4 control-label">Логин</label>
							<div class="col-xs-8">
								<input name="customer_portal_account[login]" type="text" class="form-control" value="{$customer_portal_account.login}" >
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-4 control-label">Пароль</label>
							<div class="col-xs-8">
								<input name="customer_portal_account[password]" type="text" class="form-control" value="{$customer_portal_account.password}" >
							<a style="position:absolute;width:0;right:-5px;top:5px;" name="update_credentials"><i class="fa fa-refresh fa-green"></i></a>
							</div>
						</div>
					</div>
				</div>
			
			</div>	<!-- /modal-body -->
				
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left">
							<input name="btn_delete" type="button" 
							confirm="Вы действительно хотите удалить доступ в Личный кабинет ?" 
							class="btn btn-link btn-delete" value="Удалить" />
						</div>
						<div class="pull-right">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>