<div class="row" name="account_params" ctl="service_megogo_account_params">

	{assign var=ap value=$account_params}
	<form name="fm_service_megogo_account_params">
		<input name="service_megogo[account_id]" type="hidden" value="{$account_id}" />
		<input name="service_megogo[id]" type="hidden" value="{$ap.id}" />
		<input name="placeholder" type="hidden" value="создать автоматически" />


		<div class="col-xs-12">
			
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">ID пользователя</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_megogo[identifier]" type="text" class="form-control" value="{$ap.identifier}" 
						{if $ap.id}
						   disabled
						{else}
						    validate="non-empty"
						{/if}
						
				   >
				</div>
			</div>
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">Логин</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_megogo[login]" type="text" class="form-control" value="{$ap.login}" validate="non-empty, email"
					>
				</div>
			</div>	
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">Пароль</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_megogo[password]" type="text" class="form-control" value="{$ap.password}" 
					validate="non-empty"
					>
				</div>
			</div>
			{if !$ap.id}
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label"></label>
				<div class="col-lg-8 col-md-8 col-sm-8">
					<div class="checkbox">
						<label>
							<input name="service_megogo[create_user]" type="checkbox" value="1">Создать нового пользователя на сервере MEGOGO
						</label>
					</div>
				</div>
			</div>
			{/if}
		</div>
	</form>
</div>