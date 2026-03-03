{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
	<div ctl="agent_radius_module_edit_page">

		<div service="service_inet" style="margin-bottom:30px;">

			
        <div class="row">
            <div class="col-md-6 col-sm-12" style="padding-left:0;margin-bottom: 15px;">
                <div class="catalog-page-header" style="padding-bottom:15px;">
                    Список NAS для услуги &laquo;Интернет&raquo;
                </div>
			</div>
            <div class="col-md-6 col-sm-12">
				<div class="form-group">
						<div class="form-group" style="float:right" >
							<label class="col-xs-9 control-label">ID экземпляра агента</label>
							<div class="col-xs-3">
								<input name="module_config[agent_instance_id]" type="text" class="form-control"
								value="{$module_config.agent_instance_id}"
								placeholder="0"
								validate="non-negative"
								>
							</div>
						</div>
				</div>
			</div>
		</div>
			

            <div class="form-group" >
                <table class="table table-frame table-hover" >
                    <thead>
                    <tr>
                        <td>IP-адрес</td>
                        <td>Описание</td>
                        <td>Учет трафика</td>
                        <td>Авторизация при блокировке</td>
                        <td>PoD / CoA</td>
                        <td>Таймаут сессии</td>
                        <td width="1px"></td>
                    </tr>
                    </thead>
                    <tbody name="settings_table_container">
                        {foreach $module_config.service_inet.nas as $n}
                        <tr>
                            <td>{if $n.ip!=''}{$n.ip}{else}{$n.ip_range|escape|truncate:30:"...":true}{/if}</td>
                            <td>{$n.comment}</td>
                            <td>{if $n.traffic_accounting == "0"}нет{else}да{/if}</td>
                            <td>{if $n.attributes.authorize_on_block}да{else}нет{/if}</td>
                            <td>
                            {if $n.attributes.disconnect}PoD{/if}
                            {if $n.attributes.disconnect && $n.attributes.change} + {/if}
                            {if $n.attributes.change}CoA{/if}
                            {if $n.attributes.disconnect || $n.attributes.change} (порт {if $n.incoming_port}{$n.incoming_port}{else}3799{/if}) {/if}
                            {if !$n.attributes.disconnect && !$n.attributes.change}нет{/if}
                            </td>
                            <td>{if $n.radius_session_timeout == 0}-{else}{if $n.radius_session_timeout != ''}{$n.radius_session_timeout}{else}300{/if} сек{/if}</td>
                            <td><a name="edit_nas" class="btn-link" index="{$n@index}"><i class="fa fa-pencil"></i></a></td>
                        </tr>
                        {/foreach}
                    </tbody>
                </table>
    
                <a name="add_nas" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить NAS</a>
    
            </div>
            <div class="row">
                <div class="col-lg-7 col-md-10">
                    <div class="form-group" >
                        <label class="col-xs-8 control-label">Период синхронизации с базой данных (сек)</label>
                        <div class="col-xs-3">
                            <input name="module_config[service_inet][sync_period]" type="text" class="form-control"
                            value="{$module_config.service_inet.sync_period}"
                            placeholder="15"
                            validate="positive"
                            >
                        </div>
                    </div>
                </div>
            </div>

		</div>


		<div service="service_phone" style="margin-bottom:30px;">

            <div class="form-group">
                <div class="catalog-page-header" style="padding-bottom:15px;">
                    Список NAS для услуги &laquo;Телефон&raquo;
                </div>
            </div>
            <div class="form-group" service="service_phone">
                <table class="table table-frame table-hover" >
                    <thead>
                    <tr>
                        <td>IP-адрес</td>
                        <td>Описание</td>
                        <td>Расчет максимального времени разговора</td>
                        <td>Таймаут регистрации</td>
                        <td width="1px"></td>
                    </tr>
                    </thead>
                    <tbody name="settings_table_container">
                        {foreach $module_config.service_phone.nas as $n}
                        <tr>
                            <td>{$n.ip}</td>
                            <td>{$n.comment}</td>
                            <td>{if $n.calc_session_time}да{else}нет{/if}</td>
                            <td>{if $n.registration_timeout}{$n.registration_timeout}{else}3600{/if} сек</td>
                            <td><a name="edit_nas" class="btn-link" index="{$n@index}"><i class="fa fa-pencil"></i></a></td>
                        </tr>
                        {/foreach}
                    </tbody>
                </table>
    
                <a name="add_nas" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить NAS</a>
    
            </div>
            <div class="row">
                <div class="col-lg-7 col-md-10">
                    <div class="form-group" >
                        <label class="col-xs-8 control-label">Период синхронизации с базой данных (сек)</label>
                        <div class="col-xs-3">
                            <input name="module_config[service_phone][sync_period]" type="text" class="form-control"
                            value="{$module_config.service_phone.sync_period}"
                            placeholder="5"
                            validate="positive"
                            >
                        </div>
                    </div>
                </div>
            </div>

		</div>

		<div service="service_dhcp">

            <div class="form-group">
                <div class="catalog-page-header" style="padding-bottom:15px;">
                    Список DHCP серверов
                </div>
            </div>
            <div class="form-group" service="service_dhcp">
                <table class="table table-frame table-hover" >
                    <thead>
                    <tr>
                        <td>Описание</td>
                        <td width="1px"></td>
                    </tr>
                    </thead>
                    <tbody name="settings_table_container">
                        {foreach $module_config.service_dhcp.dhcp_server as $s}
                        <tr>
                            <td>{$s.comment}</td>
                            <td><a name="edit_dhcp_server" class="btn-link" index="{$s@index}"><i class="fa fa-pencil"></i></a></td>
                        </tr>
                        {/foreach}
                    </tbody>
                </table>
    
                <a name="add_dhcp_server" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить DHCP сервер</a>
    
            </div>
            <div class="row">
                <div class="col-lg-7 col-md-10">
                    <div class="form-group" >
                        <label class="col-xs-8 control-label">Период синхронизации с базой данных (сек)</label>
                        <div class="col-xs-3">
                            <input name="module_config[service_dhcp][sync_period]" type="text" class="form-control"
                            value="{$module_config.service_dhcp.sync_period}"
                            placeholder="5"
                            validate="positive"
                            >
                        </div>
                    </div>
                </div>
            </div>

		</div>
	</div>


{/block}