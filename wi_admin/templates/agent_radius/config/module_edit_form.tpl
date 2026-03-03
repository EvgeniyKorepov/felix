{if !$nas}{$nas=[]}{/if}
{if !$dhcp_server}{$dhcp_server=[]}{/if}
<div class="window" id="{$win_id}" ctl="agent_radius_module_edit_form">
	<div class="modal-dialog modal-md3" style="min-width: 1000px;">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	


				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
{if $service == 'service_inet'}
					{if $nas}
					Редактирование параметров NAS для услуги &laquo;Интернет&raquo;
					{else}
					Добавление NAS для услуги &laquo;Интернет&raquo;
					{/if}
{else if $service == 'service_phone'}
					{if $nas}
					Редактирование параметров NAS для услуги &laquo;Телефон&raquo;
					{else}
					Добавление NAS для услуги &laquo;Телефон&raquo;
					{/if}
{else if $service == 'service_dhcp'}
					{if $dhcp_server}
					Редактирование параметров DHCP сервера
					{else}
					Добавление DHCP сервера
					{/if}
{/if}
					</h4>
				</div>

				
					
							
				<div class="modal-body form-horizontal">
	
{if $service == 'service_inet' || $service == 'service_phone'}
					
					<div class="row form-inner-lrt">		
						<div class="col-sm-6">
							<input type="hidden" name="nas[ip]" value="">
							<input type="hidden" name="nas[ip_range]" value="">

							<div class="form-group">
								<div class="dropdown col-xs-7" style="padding-right:0">
									<div style="float: right;">
									<label name="ip_type_label" class="control-label">{if $nas.ip_range==''}IP-адрес{else}Список IP-адресов{/if}</label>
										{if $service == 'service_inet'}
										<a class="btn btn-link dropdown-toggle" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" style="padding-right:0;padding-left:5px">
										<span class="caret"></span>
										</a>
											<ul class="dropdown-menu" style="left:unset">
												<li><a class="dropdown-item" ip_type="1">IP-адрес</a></li>
												<li><a class="dropdown-item" ip_type="2">Список IP-адресов</a></li>
											</ul>
										{/if}
									</div>
								</div>								
								<div ip_type="1" style="{if $nas.ip_range!=''}display:none;{/if}">
									<div class="col-xs-4">
										<input name="nas[ip]" type="text" class="form-control"
										value="{$nas.ip}" {if $nas.ip_range!=''}disabled{/if}
										validate="non-empty, ip-address"
										>
									</div>
								</div>
							</div>
							<div class="form-group" ip_type="2" style="{if $nas.ip_range==''}display:none;{/if}margin-top:-15px">
								<div class="col-xs-11">
									<textarea name="nas[ip_range]" class="form-control" style="resize:vertical"
									validate="non-empty, ip-ranges" {if $nas.ip_range==''}disabled{/if}
									>{$nas.ip_range|escape}</textarea>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-7 control-label">Пароль RADIUS-сервера (Secret)</label>
								<div class="col-xs-4">
									<input name="nas[secret]" type="text" class="form-control"
                                    value="{$nas.secret}"
									
									>
								</div>
							</div>
							
{if $service == 'service_inet'}
							<div class="form-group">
								<label class="col-xs-7 control-label">Порт NAS для PoD / CoA запросов</label>
								<div class="col-xs-4">
									<input name="nas[incoming_port]" type="text" class="form-control"
                                    value="{$nas.incoming_port}"
									validate="min:1,max:65535"
                                    placeholder="3799"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-7 control-label">Пароль NAS для PoD / CoA запросов</label>
								<div class="col-xs-4">
									<input name="nas[nas_secret]" type="text" class="form-control"
                                    value="{$nas.nas_secret}"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-7 control-label">Таймаут RADIUS сессии (сек)</label>
								<div class="col-xs-4">
									<input name="nas[radius_session_timeout]" type="text" class="form-control"
                                    value="{$nas.radius_session_timeout}"
									validate="non-negative"
                                    placeholder="300"
									>
								</div>
							</div>
							
{else if $service == 'service_phone'}
							
							<div class="form-group">
								<label class="col-xs-7 control-label">Таймаут регистрации (сек)</label>
								<div class="col-xs-4">
									<input name="nas[registration_timeout]" type="text" class="form-control"
                                    value="{$nas.registration_timeout}"
									validate="non-negative"
                                    placeholder="3600"
									>
								</div>
							</div>
							
{/if}
                        </div>
						
						
						<div class="col-sm-6">
							
							<div class="form-group">
								<label class="col-xs-2 control-label">Описание</label>
								<div class="col-xs-10">
									<input name="nas[comment]" type="text" class="form-control"
                                    value="{$nas.comment}"
									>
								</div>
							</div>

{if $service == 'service_inet'}
							
                            <div class="form-group">
                                <input name="nas[traffic_accounting]" type="hidden" value="0">
                                <label class="col-xs-2 control-label"></label>
                                <div class="checkbox col-xs-10">
                                <label>                    	
                                    <input name="nas[traffic_accounting]" type="checkbox" value="1"
                                    {if $nas.traffic_accounting || $nas.traffic_accounting == ''}checked{/if}
                                    >Выполнять учет трафика по данным RADIUS
                                </label>
									{if $service == 'service_inet' }<a name="edit_service_accounting" class="btn-link"><i class="fa fa-gear fa-gray" style="margin-left:8px"></i></a>{/if}
								</div>
								
                            </div>
								
                                
                            <div class="form-group">
                                <input name="nas[attributes][authorize_on_block]" type="hidden" value="0">
                                <label class="col-xs-2 control-label"></label>
                                <div class="checkbox col-xs-10">
                                <label>                    	
                                    <input name="nas[attributes][authorize_on_block]" type="checkbox" value="1"
                                    {if $nas.attributes.authorize_on_block}checked{/if}
                                    ag_name="reply_on_block"
                                    >Выполнять авторизацию абонента при блокировке
                                </label>
                                </div>
                            </div>
                            <div class="form-group">
                                <input name="nas[attributes][authorize_guest]" type="hidden" value="0">
                                <label class="col-xs-2 control-label"></label>
                                <div class="checkbox col-xs-10">
                                <label>                    	
                                    <input name="nas[attributes][authorize_guest]" type="checkbox" value="1"
                                    {if $nas.attributes.authorize_guest}checked{/if}
                                    ag_name="reply_guest"
                                    >Разрешить гостевой доступ
                                </label>
                                </div>
                            </div>
                            <div class="form-group" >
                                <label class="col-xs-2 control-label"></label>
                                <div class="checkbox col-xs-10">
                                <label>
									<input name="nas[ext_auth]" type="hidden" value="0">
                                    <input name="nas[ext_auth]" type="checkbox" value="1"
                                    {if $nas.ext_auth}checked{/if}
									ag_name="ext_auth"
									inv_ag_name="auth"
                                    >Расширенная идентификация абонентов
                                </label>
                                </div>
                            </div>

                            <div class="form-group">
                                <label class="col-xs-2 control-label"></label>
                                <div class="checkbox col-xs-10">
                                <label>                    	
                                    <input name="nas_pod" type="checkbox" value="1"
                                    {if $nas.attributes.disconnect}checked{/if}
                                    ag_name="disconnect"
                                    >Использовать PoD запросы (завершение сессии)
                                </label>
                                </div>
                            </div>
                            <div class="form-group" style="margin-bottom:0">
                                <label class="col-xs-2 control-label"></label>
                                <div class="checkbox col-xs-10">
                                <label>                    	
                                    <input name="nas_coa" type="checkbox" value="1"
                                    {if $nas.attributes.change}checked{/if}
                                    ag_name="change"
                                    >Использовать CoA запросы (изменение параметров сессии)
                                </label>
                                </div>
                            </div>
							
{else if $service == 'service_phone'}
							
                            <div class="form-group">
                               	<input name="nas[calc_session_time]" type="hidden" value="">
                                <label class="col-xs-2 control-label"></label>
                                <div class="checkbox col-xs-10">
                                <label>                    	
                                    <input name="nas[calc_session_time]" type="checkbox" value="1"
                                    {if $nas.calc_session_time}checked{/if}
                                    >Ограничение максимального времени разговора
                                </label>
                                </div>
                            </div>
                            <div class="form-group">
                               	<input name="nas[store_zero_session]" type="hidden" value="">
                                <label class="col-xs-2 control-label"></label>
                                <div class="checkbox col-xs-10">
                                <label>                    	
                                    <input name="nas[store_zero_session]" type="checkbox" value="1"
                                    {if $nas.store_zero_session}checked{/if}
                                    >Сохранять сессии нулевой длительности
                                </label>
                                </div>
                            </div>
{/if}
							
						</div>


					
					
						


                        <div class="col-sm-12">
                        	<div class="form-section-name2">
                            RADIUS атрибуты
                            </div>
{if $service == 'service_inet'}
                            {$ra_group=[
                            	['auth','Идентификация'],
								['ext_auth','Идентификация'],
	                            ['check', 'Авторизация'],
                                ['reply','Параметры доступа'],
                                ['reply_on_block','Параметры при блокировке'],
								['reply_guest','Гостевой доступ'],
                                ['disconnect','PoD запрос'],
                                ['change','CoA запрос']
                            ]}
{else if $service == 'service_phone'}
                            {$ra_group=[
                            	['auth','Идентификация'],
	                            ['check', 'Авторизация'],
                                ['reply','Параметры доступа'],
                                ['reply_on_block','Параметры доступа при блокировке']
                            ]}
{/if}

                            <ul class="nav nav-tabs" name="ra_group_tabs">
                            {foreach $ra_group as $g}
	                            <li ag_name="{$g[0]}" 
	                            {if $g[0] == 'reply_on_block' && !$nas.attributes.authorize_on_block && $service == 'service_inet' }style="display:none"{/if}
	                            {if $g[0] == 'reply_guest' && !$nas.attributes.authorize_guest && $service == 'service_inet' }style="display:none"{/if}
	                            {if $g[0] == 'disconnect' && !$nas.attributes.disconnect }style="display:none"{/if}
	                            {if $g[0] == 'change' && !$nas.attributes.change }style="display:none"{/if}
								{if $g[0] == 'auth' && $nas.ext_auth }style="display:none"{/if}
								{if $g[0] == 'ext_auth' && !$nas.ext_auth }style="display:none"{/if}
	                            ><a data-toggle="tab" data-target="#{$win_id} [name=tab_{$g[0]}]">{$g[1]}</a></li>
                            {/foreach}
                            </ul>

                            <div class="tab-content tab-content-frame">
								{foreach $ra_group as $g}                            
                                <div class="tab-pane" name="tab_{$g[0]}">								
                                    <div class="row form-inner-lr">
                                        <div class="col-sm-12">
                                            <div class="form-group" >
                                                <table class="table table-frame table-hover" ag_name="{$g[0]}">
                                                    <thead>
                                                    <tr>
                                                        <td style="width:{if $g[0]=='ext_auth'}400{else}220{/if}px">{if $g[0]=='ext_auth'}Выражение для поиска{else}Имя{/if}</td>
														{if $g[0]=='ext_auth'}<td></td>{/if}
                                                        <td>{if $g[0]=='ext_auth'}Значение индекса{else}Значение{/if}</td>
                                                        <td width="1px"></td>
                                                    </tr>
                                                    </thead>
                                                    <tbody>
                                                    	{if $nas.attributes[$g[0]]}
                                                        {foreach $nas.attributes[$g[0]] as $a}
                                                        <tr>
                                                            <td>{if $a.comment != ''}<div class="attr_comment"># {$a.comment|escape}</div><br>{/if}{$a.name|escape}</td>
															{if $g[0] == 'ext_auth'}<td>{if $a.comment != ''}<br>{/if}==</td>{/if}
                                                            <td>{if $a.comment != ''}<br>{/if}{$a.value|escape}</td>
                                                            <td><a name="edit_attribute" class="btn-link" index="{$a@index}">
                                                            	<i class="fa fa-pencil"></i></a></td>
                                                        </tr>
                                                        {/foreach}
                                                        {/if}
                                                    </tbody>
                                                    <tfoot style="display: none">
                                                    	<tr>
                                                           {literal}
                                                            <td>{if $a.comment != ''}<div class="attr_comment"># {$a.comment|escape}</div><br>{/if}{$a.name|escape}</td>{/literal}
															{if $g[0] == 'ext_auth'}<td><br>==</td>{/if}{literal}
                                                            <td>{if $a.comment != ''}<br>{/if}{$a.value|escape}</td>
                                                            <td><a name="edit_attribute" class="btn-link" index="{$a@index}">
                                                            	<i class="fa fa-pencil"></i></a></td>
                                                            {/literal}
                                                    	</tr>
                                                    </tfoot>
                                                </table>

                                                <a name="add_attribute" class="btn-link" ag_name="{$g[0]}"><i class="fa fa-plus fa-green">
                                                </i>{if $g[0]=='ext_auth'}Добавить условие{else}Добавить RADIUS атрибут{/if}</a>
												{if $service == 'service_inet'}
													{if $g[0] == 'disconnect' || $g[0] == 'change'}
													<a name="edit_conditions" class="btn-link pull-right" ag_name="{$g[0]}">Условия отправки запроса<i class="fa fa-gear fa-gray" style="margin-left:8px"></i></a>
													{/if}	
													{if $g[0] == 'reply_guest'}
													<a name="edit_guest_data_saving" class="btn-link pull-right" ag_name="{$g[0]}">Сохранение доп. параметров сессии<i class="fa fa-gear fa-gray" style="margin-left:8px"></i></a>
													{/if}	
													{if $g[0] == 'check'}
													<a name="edit_auth_on_block" class="btn-link pull-right" ag_name="reply_on_block"
													   {if !$nas.attributes.authorize_on_block && $service == 'service_inet' }style="display:none"{/if}
													>Условия авторизации при блокировке<i class="fa fa-gear fa-gray" style="margin-left:8px"></i></a>{/if}
												{/if}
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                {/foreach}
                            
                            </div>

                        </div>
                        
					</div>
					
{else if $service == 'service_dhcp'}

					<div class="row form-inner-lrt">
						<div class="col-sm-6">						
							<div class="form-group">
								<label class="col-xs-2 control-label">Описание</label>
								<div class="col-xs-10">
									<input name="dhcp_server[comment]" type="text" class="form-control"
                                    value="{$dhcp_server.comment}"
									>
								</div>
							</div>
						</div>
						<div class="col-sm-6">
                            <div class="form-group">
                                <input name="dhcp_server[attributes][authorize_guest]" type="hidden" value="0">
                                <label class="col-xs-2 control-label"></label>
                                <div class="checkbox col-xs-10">
                                <label>                    	
                                    <input name="dhcp_server[attributes][authorize_guest]" type="checkbox" value="1"
                                    {if $dhcp_server.attributes.authorize_guest}checked{/if}
                                    ag_name="reply_guest"
                                    >Разрешить гостевой доступ
                                </label>
                                </div>
                            </div>
						</div>
						
						<div class="col-sm-12">
                        	<div class="form-section-name2">
                            DHCP атрибуты и условия
                            </div>
                            {$ra_group=[
                            	['auth','Идентификация'],
                                ['reply','Параметры доступа'],
								['reply_guest','Гостевой доступ']
                            ]}

                            <ul class="nav nav-tabs" name="ra_group_tabs">
                            {foreach $ra_group as $g}
	                            <li ag_name="{$g[0]}" 
									{if $g[0] == 'reply_guest' && !$dhcp_server.attributes.authorize_guest}style="display:none"{/if}
	                            ><a data-toggle="tab" data-target="#{$win_id} [name=tab_{$g[0]}]">{$g[1]}</a></li>								
                            {/foreach}
                            </ul>

                            <div class="tab-content tab-content-frame">
								{foreach $ra_group as $g}                            
                                <div class="tab-pane" name="tab_{$g[0]}">								
                                    <div class="row form-inner-lr">
                                        <div class="col-sm-12">
                                            <div class="form-group" >
                                                <table class="table table-frame table-hover" ag_name="{$g[0]}">
                                                    <thead>
                                                    <tr>
														{if $g[0] == 'auth'}<td style="width:400px">Выражение для поиска</td>
															<td></td>
														{else}<td style="width:220px">Имя</td>
														{/if}
                                                        <td>{if $g[0] == 'auth'}Значение индекса{else}Значение{/if}</td>
                                                        <td width="1px"></td>
                                                    </tr>
                                                    </thead>
                                                    <tbody>
                                                    	{if $dhcp_server.attributes[$g[0]]}
                                                        {foreach $dhcp_server.attributes[$g[0]] as $a}
                                                        <tr>
                                                            <td>{if $a.comment != ''}<div class="attr_comment"># {$a.comment|escape}</div><br>{/if}{$a.name|escape}</td>
															{if $g[0] == 'auth'}<td>{if $a.comment != ''}<br>{/if}==</td>{/if}
                                                            <td>{if $a.comment != ''}<br>{/if}{$a.value|escape}</td>
                                                            <td><a name="edit_attribute" class="btn-link" index="{$a@index}">
                                                            	<i class="fa fa-pencil"></i></a></td>
                                                        </tr>
                                                        {/foreach}
                                                        {/if}
                                                    </tbody>
                                                    <tfoot style="display: none">
                                                    	<tr>
                                                           {literal}
                                                            <td>{if $a.comment != ''}<div class="attr_comment"># {$a.comment|escape}</div><br>{/if}{$a.name|escape}</td>{/literal}
															{if $g[0] == 'auth'}<td><br>==</td>{/if}{literal}
                                                            <td>{if $a.comment != ''}<br>{/if}{$a.value|escape}</td>
                                                            <td><a name="edit_attribute" class="btn-link" index="{$a@index}">
                                                            	<i class="fa fa-pencil"></i></a></td>
                                                            {/literal}
                                                    	</tr>
                                                    </tfoot>
                                                </table>
                                    
                                                <a name="add_attribute" class="btn-link" ag_name="{$g[0]}"><i class="fa fa-plus fa-green">
                                                </i>Добавить {if $g[0] == 'auth'}условие{else}DHCP атрибут{/if}</a>
												{if $g[0] == 'reply_guest'}
												<a name="edit_guest_data_saving" class="btn-link pull-right" ag_name="{$g[0]}">Сохранение доп. параметров доступа<i class="fa fa-gear fa-gray" style="margin-left:8px"></i></a>
												{/if}	

                                    
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                {/foreach}
                            
                            </div>

                        </div>
					</div>

{/if}
				</div>	<!-- /modal-body -->


				
				

			
			
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный {if $service == 'service_dhcp'}DHCP сервер{else}NAS{/if} ?" class="btn btn-link btn-delete" value="Удалить" {if !$nas && !dhcp_server}disabled{/if} />
                                <input name="btn_use_template" type="button" class="btn btn-link" value="Использовать шаблон">
                            </div>
							<div class="pull-right panel-std-btn">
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
