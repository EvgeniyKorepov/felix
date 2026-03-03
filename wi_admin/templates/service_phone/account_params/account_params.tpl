<div class="row" name="account_params" ctl="service_phone_account_params">

	{$ap= $account_params}

	<div class="col-sm-12">
		<div class="form-group" name="service_phone_common">
			<input name="service_phone[account_id]" type="hidden" value="{$account_id}" />
			<input name="service_phone[id]" type="hidden" value="{$ap.id}" />
			<input name="__trim_input" type="hidden" value="1" />

			<label class="col-md-3 col-sm-4 control-label">Схема&nbsp;подключения</label>
			<div class="col-md-9 col-sm-8">
				<select name="service_phone[scheme_id]" type="text" class="form-control">
					{foreach $service_phone_scheme as $id => $s}
						{$selected= (($ap.scheme_id == $id) || ($ap.id == 0 && $s.default)) }
						{if $s.active || $selected}
							<option value="{$id}" {if $selected}selected{/if}>{$s.name}</option>
						{/if}
					{/foreach}
				</select>
			</div>
		</div>
		
		<div class="tab-content" name="service_phone_scheme_panes">

			{foreach $service_phone_scheme as $id => $s}
			<div class="tab-pane" name="service_phone_scheme_{$id}">

				<input name="service_phone[agent_id]" type="hidden" value="{$s.agent_id}" >

				{if $s.fields && in_array('phone_number', $s.fields)}
				<div class="form-group">
					<label class="col-md-3 col-sm-4 control-label">Номер телефона</label>
					<div class="col-lg-3 col-md-4 col-sm-6">
						<div class="input-group">
							<input name="service_phone[params][phone_number]" type="text" class="form-control" 
								value="{$ap.params.phone_number}" placeholder="" validate="integer,positive">
							<span class="input-group-btn">
								<button type="button" class="btn btn-default" name="phone_number_select" >
									<i class="fa fa-search"></i>
								</button>
							</span>
						</div>
					</div>
				</div>
				{/if}

				{if $s.fields && in_array('login', $s.fields)}
				<div class="form-group">
					<label class="col-md-3 col-sm-4 control-label">Логин</label>
					<div class="col-lg-3 col-md-4 col-sm-6">
						<input name="service_phone[params][login]" type="text" class="form-control" value="{$ap.params.login}" >
					</div>
				</div>
				{/if}

				{if $s.fields && in_array('password', $s.fields)}
				<div class="form-group">
					<label class="col-md-3 col-sm-4 control-label">Пароль</label>
					<div class="col-lg-3 col-md-4 col-sm-6">
						<div class="input-group">
							<input name="service_phone[params][password]" type="text" class="form-control" 
								value="{$ap.params.password}" validate="non-empty" >
							<span class="input-group-btn ">
								<button type="button" class="btn btn-default" name="get_defaults" field_name="password" >
									<i class="fa fa-refresh"></i>
								</button>
							</span>
						</div>
					</div>
				</div>
				{/if}

				{if $s.fields && in_array('lines_limit', $s.fields)}
				<div class="form-group">
					<label class="col-md-3 col-sm-4 control-label">Число телефонных линий</label>
					<div class="col-lg-3 col-md-4 col-sm-6">
						<input name="service_phone[params][lines_limit]" type="text" class="form-control" value="{$ap.params.lines_limit}" placeholder="без ограничений" >
					</div>
				</div>
				{/if}


			</div>
			{/foreach}


		</div> <!-- /tab-content -->
	</div>
</div>