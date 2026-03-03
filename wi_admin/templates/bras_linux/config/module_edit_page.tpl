
{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}

	<div class="form-group" ctl="bras_linux_module_edit_page">

        	<div class="col-xs-12">
                <div class="form-group" >
					<div class="catalog-page-header" style="padding-bottom:15px;">Сетевые интерфейсы BRAS на базе ОС Linux</div>
				</div>
				<div class="form-group" name="ifconfig" >
					<table class="table table-frame table-hover"  >
						<thead>
						<tr>
							<td>Интерфейс</td>
							<td>IP-адрес</td>
							<td>Статус</td>
							<td>Использование</td>
						</tr>
						</thead>
						<tbody>
							{foreach $interface_list as $i}
							{$regexp= "/`$i.interface`(\s|,|;|$)/"}
							{$wan= preg_match($regexp, $module_config.ifconfig.wan_interfaces)}
							{$lan= preg_match($regexp, $module_config.ifconfig.lan_interfaces)}
							{if $i.interface != 'lo'}
							<tr interface="{$i.interface}">
								<td>{$i.interface}</td>
								<td>{foreach from=$i.ip item=ip name=ip_list}{$ip}{if !$smarty.foreach.ip_list.last}, {/if}{/foreach}</td>
								<td><nobr><i class="fa fa-circle interface-status-{if $i.state=='UP'}1{else}0{/if}"></i>{$i.state}</nobr></td>
								<td style="padding:4px">
									<select class="form-control">
										<option>-</option>
										<option value="wan" {if $wan}selected{/if}>WAN</option>
										<option value="lan" {if $lan}selected{/if}>LAN</option>
									</select>
								</td>
							</tr>
							{/if}
							{/foreach}
						</tbody>
					</table>
				</div>
				
                <div class="form-group" >
					<div class="catalog-page-header" style="padding-bottom:15px;">Настройки NAT</div>
				</div>

				<div class="row">
					<div class="col-md-6 col-sm-12">

						<div class="form-group" >
							<label class="col-xs-6 control-label">Тип NAT</label>
							<div class="col-xs-6">
								<select name="nat_type" class="form-control">
									<option>-</option>
									<option value="masquerade" {if $module_config.masquerade}selected{/if}>MASQUERADE</option>
									<option value="snat" {if $module_config.snat}selected{/if}>SNAT</option>
								</select>
							</div>
						</div>

                    </div>
                </div>

				<div nat_type name="masquerade" class="form-group" style="display: none" >
					<label class="col-xs-3 control-label">Локальные IP-адреса</label>
					<div class="col-xs-9">
						<input name="module_config[masquerade][0][addresses]" class="form-control" value="{$module_config.masquerade[0].addresses}">
					</div>
				</div>
				<div nat_type name="snat" class="form-group" style="display: none">
					<table class="table table-frame table-hover" >
						<thead>
						<tr>
							<td style="width:80%">Локальные IP-адреса</td>
							<td style="width:20%">Внешний IP-адрес</td>
							<td width="1px"></td>
						</tr>
						</thead>
						<tbody name="snat_table_container">
							{foreach $module_config.snat as $snat}
							<tr addresses="{$snat.addresses}" to_source="{$snat.to_source}">
								<td>{$snat.addresses}</td>
								<td>{$snat.to_source}</td>
								<td><a name="edit_snat" class="btn-link" index="{$snat@index}"><i class="fa fa-pencil"></i></a></td>
							</tr>
							{/foreach}
						</tbody>
					</table>

					<a name="add_snat" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить правило SNAT</a>

				</div>
				
				<div class="form-group" >
					<label class="col-xs-3 control-label"></label>
					<div class="checkbox col-xs-9">
						<label>                    	
							<input name="module_config[full_cone_nat]" type="hidden" value="">
							<input name="module_config[full_cone_nat]" {if $module_config.full_cone_nat}checked{/if} type="checkbox" value="1">Использовать 1:1 NAT при подключении услуги &laquo;Внешний IP-адрес&raquo;.
						</label>
					</div>
				</div>
				
				
				
                <div class="form-group" >
					<div class="catalog-page-header2" style="padding-bottom:15px;">Контроль полосы пропускания (QoS)</div>
				</div>

				<div class="row">
					<div class="col-md-6 col-sm-12">
						<div class="form-group" >
							<label class="col-xs-6 control-label">Контроль скорости передачи</label>
							<div class="col-xs-6">
								<select name="module_config[traffic_control][shaper]" class="form-control">
									<option value="HTB">HTB</option>
								</select>
							</div>
						</div>
					</div>
					<div class="col-md-6 col-sm-12">
						<div class="form-group" >
							<label class="col-xs-6 control-label">Контроль очерёдности отправки</label>
							<div class="col-xs-6">
								<select name="module_config[traffic_control][scheduler]" class="form-control">
									<option value="SFQ">SFQ</option>
								</select>
							</div>
						</div>
					</div>
				</div>

				<div class="form-group" >
					<div class="catalog-page-header2" style="padding-bottom:15px;">Дополнительные скрипты</div>
				</div>
				
				<div class="form-group" >
					
					<table class="table table-frame table-hover" >
						<thead>
						<tr>
							<td style="width:30%">Название</td>
							<td style="width:50%">Описание</td>
							<td style="width:20%">Статус</td>
							<td width="1px"></td>
						</tr>
						</thead>
						<tbody name="snat_table_container">
							<tr>
								<td>bras_linux-start</td>
								<td>При запуске модуля</td>
								<td>{if $module_config.start_script}Используется{else}Не используется{/if}</td>
								<td><a script="start_script" class="btn-link" ><i class="fa fa-pencil"></i></a></td>
							</tr>
							<tr>
								<td>bras_linux-stop</td>
								<td>При остановке модуля</td>
								<td>{if $module_config.stop_script}Используется{else}Не используется{/if}</td>
								<td><a script="stop_script" class="btn-link" ><i class="fa fa-pencil"></i></a></td>
							</tr>
						</tbody>
					</table>					
				</div>

		
			</div>
        </div>

{/block}