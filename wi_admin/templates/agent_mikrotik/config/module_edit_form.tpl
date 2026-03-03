{if !$router}{$router=[]}{/if}
<div id="{$win_id}" class="window" ctl="agent_mikrotik_module_edit_form">
	<div class="modal-dialog modal-md3">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
				<input name="config_element_type" type="hidden" value='{$config_element_type|@json_encode nofilter}' />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Редактирование параметров взаимодействия по API
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner-lrt">		
						<div class="col-sm-6">

							<div class="form-group">
								<label class="col-xs-4 control-label">IP-адрес</label>
								<div class="col-xs-4">
									<input name="router[address]" type="text" class="form-control"
                                    value="{$router.address}"
                                    placeholder="127.0.0.1"
									validate="ip-address"
									>
								</div>
								<label class="col-xs-1 control-label">порт</label>
								<div class="col-xs-3">
									<input name="router[port]" type="text" class="form-control"
                                    value="{$router.port}"
                                    validate="min:1,max:65535"
									placeholder="{if $router.ssl}8729{else}8728{/if}"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Описание</label>
								<div class="col-xs-8">
									<input name="router[comment]" type="text" class="form-control"
                                    value="{$router.comment|escape}"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Абонентские IP-адреса</label>
								<div class="col-xs-8">
									<input name="router[managed_ips]" type="text" class="form-control"
                                    value="{$router.managed_ips}"
									validate="ip-ranges"
									>
								</div>
							</div>

						</div>
						
						
						<div class="col-sm-6">
							<div class="form-group">
								<label class="col-xs-4 control-label">Логин</label>
								<div class="col-xs-8">
									<input name="router[login]" type="text" class="form-control"
                                    value="{$router.login}"
                                    validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Пароль</label>
								<div class="col-xs-8">
									<input name="router[password]" type="password" class="form-control"
                                    value="{$router.password}"
									>
								</div>
							</div>
                            <div class="form-group">
                                <input name="router[ssl]" type="hidden" value="0">
                                <label class="col-xs-4 control-label"></label>
                                <div class="checkbox col-xs-8">
                                <label>                    	
                                    <input name="router[ssl]" type="checkbox" value="1"
                                    {if $router.ssl}checked{/if}
                                    >Использовать SSL-шифорвание
                                </label>
                                </div>
                            </div>

						</div>

						<div class="col-sm-12">
							<ul class="nav nav-tabs" name="api_tabs" style="padding-top:30px" >
								<li><a data-toggle="tab" data-target="#{$win_id} [name=sync]">Синхронизируемые элементы конфигурации</a></li>
								<li><a data-toggle="tab" data-target="#{$win_id} [name=settings]">Настройки синхронизации</a></li>
								<li><a data-toggle="tab" data-target="#{$win_id} [name=sessions]">Активные сессии</a></li>
							</ul>
							<div class="tab-content tab-content-frame" style="overflow: visible;">
                                <div class="tab-pane" name="sync">								
                                    <div class="row form-inner-lr">
                                        <div class="col-sm-12">
                                            <div class="form-group" >
                                                <table name="sync_config_elements" class="table table-frame table-hover">
                                                    <thead>
                                                    <tr>
                                                        <td style="width:300px">Тип элемента</td>
														<td>Параметры</td>
														<td>Описание</td>
                                                        <td width="1px"></td>
                                                    </tr>
                                                    </thead>
                                                    <tbody>
														{if $router.sync}
														{foreach $router.sync.element as $se}
                                                        <tr>
                                                            <td>{$config_element_type[$se.type].name}</td>
                                                            <td>
																{$n= 0}
																{foreach $se.params as $k => $v}
																	{if $v != ''}
																	{if $n != 0}, {/if}{$k} = "{$v}"{$n=1}
																	{/if}
																{/foreach}
															</td>
															<td>{$se.comment|escape}</td>
                                                            <td><a name="edit_sync_element" class="btn-link" index="{$se@index}">
                                                            	<i class="fa fa-pencil"></i></a>
															</td>
                                                        </tr>
														{/foreach}
														{/if}
                                                    </tbody>
                                                    <tfoot style="display: none">
                                                    	<tr>
                                                           {literal}
                                                            <td>{$type}</td>
                                                            <td>{$params}</td>
															<td>{$comment}</td>
                                                            <td><a name="edit_sync_element" class="btn-link" index="{$index}">
                                                            	<i class="fa fa-pencil"></i></a>
															</td>
                                                            {/literal}
                                                    	</tr>
                                                    </tfoot>
                                                </table>

                                                <a name="add_sync_element" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить элемент для синхронизации</a>
										
											</div>
										</div>
									</div>
								</div>
                                <div class="tab-pane" name="settings">								
                                    <div class="row form-inner-lr">
                                        <div class="col-sm-12">
											<div class="form-group">
												<label class="col-xs-6 control-label">Период загрузки конфигурации с маршрутизатора (для сверки) (сек)</label>
												<div class="col-lg-2 col-md-4">
													<input name="router[get_remote_period]" type="text" class="form-control"
													value="{$router.get_remote_period}"
													placeholder="300"
													validate="positive"
													>
												</div>
											</div>
											<div class="form-group">
												<label class="col-xs-6 control-label">Период внесения изменений в конфигурацию (при необходимости) (сек)</label>
												<div class="col-lg-2 col-md-4">
													<input name="router[sync_period]" type="text" class="form-control"
													value="{$router.sync_period}"
													placeholder="10"
													validate="positive"
													>
												</div>
											</div>
											<div class="form-group">
												<label class="col-xs-6 control-label">Исключить из синхронизации элементы конфигурации с IP-адресами</label>
												<div class="col-lg-4 col-md-6">
													<input name="router[protected_ips]" type="text" class="form-control"
													value="{$router.protected_ips}"
													validate="ip-ranges"
													>
												</div>
											</div>

											<div class="form-group">
												<input name="router[delayed_block]" type="hidden" value="0">
												<label class="col-xs-6 control-label"></label>
												<div class="checkbox col-xs-6">
													<label>                  	
														<input name="router[delayed_block]" type="checkbox" {if $router.delayed_block}checked{/if} value="1">Отложенная блокировка (в заданное время)
													</label>
												</div>
											</div>
											<div name="group_router_block_at" class="form-group" {if !$router.block_at}style="display:none"{/if}>
												<input name="router[block_at]" type="hidden" value="{$router.block_at}" >
												<label class="col-xs-6 control-label">Время отложенной блокировки</label>
												<div class="col-lg-2 col-md-4">
													<div class="input-group">
														<input name="router_block_at" type="text" class="form-control" value="">
														<span class="input-group-addon"><i class="fa fa-clock-o"></i></span>
													</div>
												</div>
											</div>
										</div>
									</div>
								</div>
								<div class="tab-pane" name="sessions">
                                    <div class="row form-inner-lr">
                                        <div class="col-sm-12">
											<div class="form-group">
												<label class="col-xs-6 control-label">Загружать список активных сессий с маршрутизатора</label>
												<div class="col-xs-6 group-blue-line">
													<div class="checkbox">
														<input type="hidden" name="router[get_sessions_from_arp]" value="0">
														<label><input type="checkbox" name="router[get_sessions_from_arp]" value="1" {if $router.get_sessions_from_arp}checked{/if}> Из ARP таблицы</label>
													</div>
													<div class="checkbox">
														<input type="hidden" name="router[get_sessions_from_ppp]" value="0">
														<label><input type="checkbox" name="router[get_sessions_from_ppp]" value="1" {if $router.get_sessions_from_ppp}checked{/if}> Из списка активных PPP соединений</label>
													</div>
												</div>
											</div>

											<div class="form-group">
												<label class="col-xs-6 control-label">Загружать счетчики трафика для активных сессий</label>
												<div class="col-xs-6 group-blue-line">
													<div class="checkbox">
														<input type="hidden" name="router[get_traffic_counters_from_sq]" value="0">
														<label><input type="checkbox" name="router[get_traffic_counters_from_sq]" value="1" {if $router.get_traffic_counters_from_sq}checked{/if}> Из счетчиков трафика Simple Queues</label>
													</div>
												</div>
											</div>

											<div class="form-group">
												<label class="col-xs-6 control-label">Период загрузки данных активных сессий с маршрутизатора (сек)</label>
												<div class="col-lg-2 col-md-4">
													<input name="router[get_sessions_period]" type="text" class="form-control"
													value="{$router.get_sessions_period}"
													placeholder="60"
													validate="positive"
													>
												</div>
											</div>

										</div>
									</div>
								</div>
							</div>
					</div>
					
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный маршрутизатор ?" class="btn btn-link btn-delete" value="Удалить" {if !$router}disabled{/if}/>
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
