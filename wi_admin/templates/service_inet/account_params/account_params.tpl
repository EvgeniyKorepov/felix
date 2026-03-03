<div class="row" name="account_params" ctl="service_inet_account_params" >

	{$ap= $account_params}

	<div class="col-sm-12">
		<div class="form-group" name="service_inet_common">
			<input name="service_inet[account_id]" type="hidden" value="{$account_id}" />
			<input name="service_inet[id]" type="hidden" value="{$ap.id}" />
			<input name="__trim_input" type="hidden" value="1" />

			<label class="col-md-3 col-sm-4 control-label">Схема&nbsp;подключения</label>
			<div class="col-md-9 col-sm-8">
				<select name="service_inet[scheme_id]" type="text" class="form-control">
					{foreach $service_inet_scheme as $id => $s}
						{$selected= (($ap.scheme_id == $id) || ($ap.id == 0 && $s.default)) }
						{if $s.active || $selected}
							<option value="{$id}" {if $selected}selected{/if}>{$s.name}</option>
						{/if}
					{/foreach}
				</select>
			</div>
		</div>
		
		<div class="tab-content" name="service_inet_scheme_panes">

			{foreach $service_inet_scheme as $id => $s}
			<div class="tab-pane" name="service_inet_scheme_{$id}">

				<input name="service_inet[agent_id]" type="hidden" value="{$s.agent_id}" >

				{if in_array('ip', $s.fields)}
				<div class="form-group">
					<label class="col-md-3 col-sm-4 control-label">IP-адрес{if in_array('ppp_ip', $s.fields)} (IPoE){/if}</label>
					<div class="col-lg-3 col-md-4 col-sm-6">
						<div class="input-group">
							<input name="service_inet[params][ip]" type="text" class="form-control" 
								value="{$ap.params.ip}" placeholder="0.0.0.0" validate="ip-address">
							<span class="input-group-btn">
								<button type="button" class="btn btn-default" name="ip_select" >
									<i class="fa fa-search"></i>
								</button>
							</span>
						</div>
					</div>
				</div>
				{/if}

				{if in_array('ip_range', $s.fields)}
				<div class="form-group">
					<label class="col-md-3 col-sm-4 control-label">IP-адрес, подсеть, диапазон</label>
					<div class="col-lg-4 col-md-5 col-sm-6">
						<div class="input-group">
							<input name="service_inet[params][ip_range]" type="text" class="form-control" 
								value="{$ap.params.ip_range}"
								{if isset($ap.params.max_range)}max_range="{$ap.params.max_range}"{/if}
								placeholder="0.0.0.0" validate="ip-range">
							<span class="input-group-btn">
								<button type="button" class="btn btn-default" name="ip_range_select" >
									<i class="fa fa-search"></i>
								</button>
							</span>
						</div>
					</div>
				</div>
				{/if}

				{if in_array('ppp_ip', $s.fields)}
				<div class="form-group">
					<label class="col-md-3 col-sm-4 control-label">IP-адрес{if in_array('ip', $s.fields)} ({$s.protocol|upper}){/if}</label>
					<div class="col-lg-3 col-md-4 col-sm-6">
						<div class="input-group">
							<input name="service_inet[params][ppp_ip]" type="text" class="form-control" 
								value="{$ap.params.ppp_ip}" placeholder="0.0.0.0" validate="ip-address">
							<span class="input-group-btn ">
								<button type="button" class="btn btn-default" name="ip_select" >
									<i class="fa fa-search"></i>
								</button>
							</span>
						</div>
					</div>
				</div>
				{/if}

				{if in_array('real_ip', $s.fields) || $ap.params.real_ip}
				<div class="form-group">
					<label class="col-md-3 col-sm-4 control-label">Внешний IP-адрес</label>
					<div class="col-lg-3 col-md-4 col-sm-6">
						<div class="input-group">
							<input name="service_inet[params][real_ip]" type="text" class="form-control" 
								value="{$ap.params.real_ip}" placeholder="0.0.0.0" validate="ip-address"
								{if !in_array('real_ip', $s.fields)}readonly{/if}
								>
							<span class="input-group-btn ">
								<button type="button" class="btn btn-default" name="real_ip_select" 
								{if !in_array('real_ip', $s.fields)}disabled{/if}
								>
									<i class="fa fa-search"></i>
								</button>
							</span>
						</div>
					</div>
				</div>
				{/if}

				{if in_array('ippool_id', $s.fields)}
					{function name=ippool_tree}
						{foreach $ippool as $id => $p}
						<option value="{$p.id}" {if $p.id==$ap.params.ippool_id}selected{/if}>{$p.name}{if $p.comment} {literal}{{/literal}{$p.comment}{literal}}{/literal}{/if}</option>
						{/foreach}
						{foreach $group|@sortby:"name" as $g}
						<optgroup label="{$g.name|escape}">
							{call name=ippool_tree group=$g.ippool_group ippool=$g.ippool}
						</optgroup>
						{/foreach}
					{/function}
				<div class="form-group">
					<label class="col-md-3 col-sm-4 control-label">Пул IP-адресов</label>
					<div class="col-md-9 col-sm-8">
						<select name="service_inet[params][ippool_id]" type="text" class="form-control">
							<option id="">не задан</option>
							{call name=ippool_tree group=$ippool_group ippool=$ippool}
						</select>
					</div>
				</div>
				{/if}
				
				{if in_array('mac', $s.fields)}
				<div class="form-group">
					{if !$ap.params.mac}{$ap.params.mac[]= ''}{/if}
					<label class="col-md-3 col-sm-4 control-label">
						{if in_array('mac_multi', $s.fields)}<a name="add_mac"><i class="fa fa-plus fa-green"></i></a>{/if}MAC</label>
					<div class="col-lg-3 col-md-4 col-sm-6" name="mac_input_frame">
						{foreach $ap.params.mac as $mac}
						<div name="mac_input" style="position: relative;margin-bottom: 15px;">
							<div class="input-group">
								<input name="service_inet[params][mac][]" type="text" class="form-control" 
									value="{$mac}" placeholder="00:00:00:00:00:00" validate="mac-address" />
								<span class="input-group-btn">
									<button type="button" class="btn btn-default" name="search_mac" >
										<i class="fa fa-magic"></i>
									</button>
								</span>
							</div>
							{if in_array('mac_multi', $s.fields)}
							<a name="del_mac" style="position: absolute;right: -20px;top: 6px;"><i class="fa fa-remove fa-gray"></i></a>
							{/if}
						</div>
						{/foreach}
					</div>
					<div name="mac_input_template" style="display: none">
						<div name="mac_input" style="position: relative;margin-bottom: 15px;">
							<div class="input-group">
								<input name="service_inet[params][mac][]" type="text" class="form-control" 
									value="" placeholder="00:00:00:00:00:00" validate="mac-address" disabled />
								<span class="input-group-btn ">
									<button type="button" class="btn btn-default" name="search_mac" >
										<i class="fa fa-magic"></i>
									</button>
								</span>
							</div>
							{if in_array('mac_multi', $s.fields)}
							<a name="del_mac" style="position: absolute;right: -20px;top: 6px;"><i class="fa fa-remove fa-gray"></i></a>
							{/if}
						</div>
					</div>
				</div>
				{/if}

				{if in_array('tport', $s.fields)}
				<div class="form-group">
					<label class="col-md-3 col-sm-4 control-label">Номер порта ONT</label>
					<div class="col-lg-3 col-md-4 col-sm-6">
						<input name="service_inet[params][tport]" type="text" class="form-control" 
							value="{$ap.params.tport}" placeholder="любой" validate="integer,non-negative">
					</div>
				</div>
				{/if}

				{if in_array('login', $s.fields)}
				<div class="form-group">
					<label class="col-md-3 col-sm-4 control-label">Логин</label>
					<div class="col-lg-3 col-md-4 col-sm-6">
						<input name="service_inet[params][login]" type="text" class="form-control" 
							value="{$ap.params.login}" validate="non-empty" >
					</div>
				</div>
				{/if}

				{if in_array('password', $s.fields)}
				<div class="form-group">
					<label class="col-md-3 col-sm-4 control-label">Пароль</label>
					<div class="col-lg-3 col-md-4 col-sm-6">
						<div class="input-group">
							<input name="service_inet[params][password]" type="text" class="form-control" 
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

				{if in_array('comment', $s.fields)}
				<div class="form-group">
					<label class="col-md-3 col-sm-4 control-label">Комментарий</label>
					<div class="col-md-9 col-sm-8">
						<input name="service_inet[params][comment]" type="text" class="form-control" 
							value="{$ap.params.comment}" >
					</div>
				</div>
				{/if}
				

				<!-- hidden fields -->

				{if $s.dhcp}
				<input name="service_inet[params][dhcp]" type="hidden" value="{$s.dhcp}" >
				{/if}
				
				<!-- extra connection fields -->
				
				{if $account && $account.connection && $account.connection.connection_type}
					<div name="connection_params" style="display:none">
						<input type="hidden" name="connection_id" value="{$account.connection.id}">
						<input type="hidden" name="connection_type" value="{$account.connection.connection_type}">
						
						<div class="form-group">						
							<div class="col-md-9 col-sm-8">
								<div class="catalog-section-header">Параметры подключения к оборудованию</div>
							</div>
						</div>

						{$connection_type_id= $account.connection.connection_type}
						{$ct= $connection_type[$connection_type_id]}
						{foreach $ct.params as $p}
						<div connection name="connection[{$p.id}]" class="form-group" style="display:none">
							<label class="col-md-3 col-sm-4 control-label">{$p.label}</label>
							<div class="col-lg-3 col-md-4 col-sm-6">
								<input name="connection[{$p.id}]" type="text" class="form-control" value="" disabled >
							</div>
						</div>
						{/foreach}				
					</div>
				{/if}

				<!-- extra buttons -->
				
				{if $s.autoconnect && in_array('by_admin', $s.autoconnect)}
				<!-- ID гостевой сессии (для сброса сессии при автоконфигурировании) -->
				<input type="hidden" name="guest_session_id" value="">
				
				<div class="pull-left panel-std-btn" style="position: absolute; left: 120px; bottom: -95px;z-index:100">
					<input name="btn_auto_params" type="button"	class="btn btn-link" value="Заполнить из гостевого подключения" />
				</div>
				{/if}
				
			</div>
			{/foreach}


		</div> <!-- /tab-content -->
	</div>
</div>





