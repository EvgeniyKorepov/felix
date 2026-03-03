{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb()}
{/block}

{block name=css}
	<link rel="stylesheet" href="/templates/service_inet/css/service_inet.css">
{/block}

{block name=page}

{$menu=$session->get_menu()}

<form name="fm_settings" action="" method="post" class="service_inet auth_settings">
	<input type="hidden" name="action_id" value="{$menu.id}" >
	<input type="hidden" name="method" value="" >
	
	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>{$menu.name}</h1>
			</div>

			{if $method == 'do_setup' && $status}
				<div class="success_message">
				<h2>Настройка подключения выполнена успешно</h2>				
					<p>Доступ к сети Интернет должен появиться в течении нескольких минут.</p>
				</div>
			{/if}
						
			<div class="form">
				<div class="form-group form-group-lg row">
					<div class="col-sm-12">
						<h1>Настройка подключения</h1>
						<div class="icon-internet"></div>
					</div>
					<div class="col-sm-9 col-sm-offset-3 auth-info-block">
							{$ap= $account_params}
							{$s= $service_inet_scheme}
							<table>
								{if $s.name}
								<tr>
									<td>Схема подключения:</td><td>{$s.name}</td>
								</tr>
								{/if}
								<tr>
									<td>Статус авторизации:</td>
									<td>
									{if $ap.status}
										<i class="fa fa-circle auth_ok"></i>Авторизован
									{else}
										<i class="fa fa-circle no_auth"></i>Не авторизован
									{/if}
									<a class="btn-link refresh_auth_status"><i class="fa fa-sync"></i></a>
									</td>
								</tr>
								<tr>
									<td colspan="2" height="30px"></td>
								</tr>
								{if $ap.params}
								<tr>
									<td><b>Сетевые настройки</b></td><td></td>
								</tr>
								{if $ap.params.ip}
								<tr>
									<td>IP-адрес:</td><td>{$ap.params.ip}</td>
								</tr>
								{/if}
								{if in_array('ip', $s.fields) && !$ap.params.ip}
								<tr>
									<td>IP-адрес:</td><td style="color:#ccc">0.0.0.0</td>
								</tr>
								{/if}
								
								{if $ap.params.ppp_ip}
								<tr>
									<td>IP-адрес (PPP):</td><td>{$ap.params.ppp_ip}</td>
								</tr>
								{/if}
								{if in_array('ppp_ip', $s.fields) && !$ap.params.ppp_ip}
								<tr>
									<td>IP-адрес (PPP):</td><td style="color:#ccc">0.0.0.0</td>
								</tr>
								{/if}
								
								{if $ap.params.real_ip}
								<tr>
									<td>Внешний IP-адрес:</td><td>{$ap.params.real_ip}</td>
								</tr>
								{/if}
								
								{foreach $ap.params.mac as $mac}
								<tr>
									<td>MAC-адрес:</td><td>{$mac|upper}</td>
								</tr>
								{/foreach}
								{if in_array('mac', $s.fields) && !$ap.params.mac}
								<tr>
									<td>MAC-адрес:</td><td style="color:#ccc">00:00:00:00:00:00</td>
								</tr>
								{/if}
								
								{$ap= $new_account_params}
								{if $ap}
								<tr>
									<td colspan="2" height="30px"></td>
								</tr>
								<tr>
									<td><b>Изменяемые параметры</b></td><td></td>
								</tr>
								
								{if $ap.params.ip}
								<tr>
									<td>IP-адрес:</td><td>{$ap.params.ip}</td>
								</tr>
								{/if}
								{if $ap.params.mac}
								<tr>
									<td>MAC-адрес:</td><td>{$ap.params.mac|upper}</td>
								</tr>
								{/if}
								{/if}

								{$ap= $guest_params}
								{if $ap}
								<tr>
									<td colspan="2" height="30px"></td>
								</tr>
								<tr>
									<td><b>Гостевой доступ</b></td><td></td>
								</tr>
								
								{if $ap.params.ip}
								<tr>
									<td>IP-адрес:</td><td>{$ap.params.ip}</td>
								</tr>
								{/if}
								{/if}
								{/if}
						
							</table>
							<pre>{$debug}</pre>
					</div>
					{if $message}
					<div class="col-sm-9 col-sm-offset-3 auth-warning">
						<i class="fa fa-2x fa-exclamation-triangle"></i>
						<p style="padding-top:15px">
						{if $message == 'contact_support'}Обратитесь в техническую поддержку для настройки подключения.{/if}
						</p>
					</div>
					{/if}
				</div>
				
				
				<div class="form-group form-group-lg row" style="margin-top:60px;">
					<div class="col-sm-12 col-md-offset-3 col-sm-offset-4 col-xs-offset-0">
						{if $do_setup}
						<button name="btn_submit" type="button" class="btn">Настроить подключение</button>
						{/if}
					</div>
				</div>
				


			</div>
		</div>
	</div>



</form>

{/block}



{block name=script}
		<script src="/templates/service_inet/auth_settings.js"></script>
{/block}

