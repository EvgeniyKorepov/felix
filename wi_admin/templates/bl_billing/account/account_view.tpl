<div class="row">
	<div class="col-lg-6 col-md-12">
		<table class="table table-bordered table-shadow" style="margin-bottom:30px;">

			<thead>
				<tr>
					<td colspan="2">Общая информация
						<a name="edit_account" account_id="{$a.id}" style="" class="pull-right">
							<i class="fa fa-pencil-square-o" style="margin-right:8px;"></i>
						</a>
					</td>
				</tr>
			</thead>

			<tr>
				<td width="300px">Статус</td>
				<td><i class="fa fa-circle account-block-{$a.block}"></i>{$account_block_type[$a.block]}
				{if $a.block}
					{assign var=duration value=((($smarty.now-$a.block_date)/86400)|round:0)}
					<nobr>( 
					{if $duration}
						{$duration} {$tools->get_number_ending({$duration},array('день','дня','дней'))}
					{else}
						{assign var=duration value=((($smarty.now-$a.block_date)/3600)|round:0)}
						{if $duration}
							{$duration} {$tools->get_number_ending({$duration},array('час','часа','часов'))}
						{else}
							{assign var=duration value=((($smarty.now-$a.block_date)/60)|round:0)}
							{if $duration}
								{$duration} {$tools->get_number_ending({$duration},array('минута','минуты','минут'))}
							{else}
								меньше минуты
							{/if}
						{/if}
					{/if} )</nobr>
				{else}
					{if $a.delayed_block_date}
						<span style="float: right">
						<i class="fa fa-clock-o account-block-1"></i>Отложенная блокировка:
						{$a.delayed_block_date|date_format:$i18n.date_format.date}
						<sup>{$a.delayed_block_date|date_format:$i18n.date_format.time}</sup>
						</span>
					{else}
						{if $a.paid_till}
						<span style="padding-left:8px">
						( оплачено до &nbsp; {$a.paid_till|date_format:$i18n.date_format.date}
							<sup>{$a.paid_till|date_format:$i18n.date_format.time}</sup> )
						</span>
						{/if}
					{/if}
				{/if}
				</td>
			</tr>
			<tr>
				<td>Баланс лицевого счета</td>
				<td>{if $a.personal_account.id}
					{$balance=$a.personal_account.balance|round:2}
					{if $balance == '-0'}{$balance= 0}{/if}
					<span style="font-weight: bold;font-size: 1.7rem;line-height: 1rem;color: #333;">{$balance}</span> {$currency[$a.personal_account.currency].sign}
					
					
					<a name="add_payment2" personal_account_id="{$a.personal_account_id}" style="margin-left:20px;">
						<i class="fa fa-plus fa-green"></i>Добавить платеж
					</a>
										
					
						{if $module['pm_scratch_card']}
							<a name="card_activate_link" personal_account_id="{$a.personal_account_id}" class="pull-right">
								<i class="fa fa-credit-card" style="margin-right: 8px;"></i>
							</a>
						{/if}					
					{/if}
				</td>
			</tr>
			{if $a.personal_account.credit}
			<tr>
				<td>Размер кредита</td>
				<td>{$a.personal_account.credit|round:2} {$currency[$a.personal_account.currency].sign}</td>
			</tr>
			{/if}
			<tr>
				<td>Номер лицевого счета</td>
				<td>{if $a.personal_account.id}
					№ <span style="font-weight: bold;font-size: 1.7rem;line-height: 1rem;color: #333;">{$a.personal_account.num}</span>
					{if $a.personal_account.pay_in_block}<i class="fa fa-lock fa-orange" style="margin-left:20px;margin-right:8px"></i>{/if}
					{if $a.personal_account.comment}<i class="comment">{$a.personal_account.comment}</i>{/if}
					
						{if $a.personal_account.autopay == '1'}
						<span><a name="autopay_info" personal_account_id="{$a.personal_account.id}"><i class="fa fa-info-circle" style="margin-left:20px;margin-right:8px"></i></a>Подключен автоплатеж</span>
						{/if}
					{/if}
					<a name="edit_personal_account" personal_account_id="{$a.personal_account.id}" class="pull-right">
						<i class="fa fa-pencil" style="margin-right:8px;"></i>
					</a>
				</td>
			</tr>
			<tr>
				<td>Договор</td>
				<td>{if $a.contract.id}
					№ {$a.contract.num}{if $a.contract.contract_status != -1
					}<i class="fa fa-circle contract-status-{$a.contract.contract_status}" style="margin-left:20px;"></i>{$contract_status[$a.contract.contract_status]}{/if}
					{$contract_template_count=$contract_template|@count}
					{if $contract_template_count == 0 || $contract_template_count == 1}
					{foreach $contract_template as $id => $v}
						{$contract_template_id=$id}
					{/foreach}

					<a {if $contract_template_count > 0}name="download_contract"{/if} contract_id="{$a.contract.id}" contract_template_id="{$contract_template_id}" style="margin-left:20px;" {if $contract_template_count == 0}class="disabled"{/if}><i class="fa fa-download"></i></a>
					{else}
					<span class="dropdown">
						<a class="btn btn-link dropdown-toggle" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" style="padding: 0;margin-left: 20px;margin-top: -4px;height: 19px;">
						<i class="fa fa-download"></i><span class="caret" style="margin-left: 8px;"></span>
						</a>

						<ul class="dropdown-menu" >
							{foreach $contract_template as $id => $v}
							<li><a class="dropdown-item" name="download_contract" contract_id="{$a.contract.id}" contract_template_id="{$id}">{$v.name}</a></li>
							{/foreach}
						</ul>
					</span>
					{/if}
					<a name="edit_contract" contract_id="{$a.contract.id}" class="pull-right">
						<i class="fa fa-pencil" style="margin-right:8px;"></i>
					</a>
					{/if}
				</td>
			</tr>
			<tr>
				<td>Прайс-лист</td>
				<td>{$a.pricelist.name}</td>
			</tr>
		
			<tr>
				<td>Тарифный план</td>
				<td>{$a.account_tariff.tariff.name}

				<a {if $a.account_tariff.tariff_id}name="tariff_info" tariff_id="{$a.account_tariff.tariff_id}"{else}class="disabled"{/if}>
					<i class="fa fa-info-circle" style="margin-left:20px;"></i></a>

				<nobr>
					<a name="change_tariff" account_id="{$a.id}" style="margin-left:8px;">
						<i class="fa fa-plus fa-green"></i>Сменить тариф
					</a>
				</nobr>

				</td>
			</tr>
			{if $a.account_tariff.next_tariff.id}
			<tr>
				<td>Следующий тарифный план</td>
				<td>{$a.account_tariff.next_tariff.name}
					<a name="tariff_info" tariff_id="{$a.account_tariff.next_tariff.id}">
					<i class="fa fa-info-circle" style="margin-left:20px;margin-right:8px;"></i></a>
					{if $a.account_tariff.next_tariff.price_transition}
						Стоимость переключения: {$a.account_tariff.next_tariff.price_transition} {$currency[$a.personal_account.currency].sign}
					{/if}
				</td>
			</tr>
			{/if}
			<tr>
				<td>Расчетный период тарифного плана</td>
				<td>
				{if $a.account_tariff.billing_period.id}
					{$billing_period= $a.account_tariff.billing_period}
					{$billing_period.date_open|date_format:$i18n.date_format.date}
						<sup>{$billing_period.date_open|date_format:$i18n.date_format.time}</sup>
					&nbsp;&ndash;&nbsp;
					{if $billing_period.status != 0}
					{$billing_period.date_finish|date_format:$i18n.date_format.date}
						<sup>{$billing_period.date_finish|date_format:$i18n.date_format.time}</sup>
					{else}
					{$billing_period.date_close|date_format:$i18n.date_format.date}
						<sup>{$billing_period.date_close|date_format:$i18n.date_format.time}</sup>
					( Закрыт )
					{/if}
					{if $billing_period.comment}
						<i class="comment">{$billing_period.comment}</i>
					{/if}
					<a name="edit_billing_period" class="pull-right{if $billing_period.status == 0} disabled{/if}"
						billing_period_id="{$billing_period.id}" 
						billing_period_comment="{$billing_period.comment}" 
						account_id="{$a.id}"
						>
						<i class="fa fa-pencil" style="margin-right: 8px;"></i>
					</a>
				{/if}
				</td>
			</tr>
			{if $a.customer_group.id || $a.customer.extra_group}
			<tr>
				<td>Группа абонентов</td>
				<td>{$a.customer_group.name}{if $a.customer.extra_group}{if $a.customer_group.id},{/if}
						{$extra_group='|'|explode:$a.customer.extra_group}
						{foreach $extra_group as $gid}
							{$customer_extra_group[$gid].name}{if !$gid@last},{/if}
						{/foreach}
					{/if}
					<a name="edit_customer_group" class="pull-right"
						customer_id="{$a.customer_id}"
						>
						<i class="fa fa-pencil" style="margin-right: 8px;"></i>
					</a>
				</td>
			</tr>
			{/if}
			<tr>
				<td>Дополнительная информация</td>
				<td>{$a.info|escape|nl2br}
					{if $a.info}
					<a name="edit_account_info" account_id="{$a.id}">
						<i class="fa fa-pencil" style="margin-left:8px;"></i>
					</a>
					{else}
					<a name="edit_account_info" account_id="{$a.id}">
						Добавить <i class="fa fa-pencil" style="margin-left:8px;"></i>
					</a>
					{/if}
				</td>
			</tr>

		</table>

		<table class="table table-bordered table-shadow" style="margin-bottom:30px;">

			<thead>
				<tr>
					<td colspan="2">Контактная информация
						{if $admin_session.admin_priv['BL_BILLING.CUSTOMER_MESSAGE.SEND_ONE']}
						<nobr><a name="send_message" customer_id="{$a.customer_id}" style="margin-left:20px; font-style:normal"><i class="fa fa-plus fa-green" style="margin-right:8px;"></i>Новое уведомление</a></nobr>
						{/if}
						{if $admin_session.admin_priv['BL_BILLING.CUSTOMER_MESSAGE.GET']}
						<nobr><a style="margin-left:20px; font-style:normal" name="customer_message_history" customer_id="{$a.customer_id}"><i class="fa fa-history" style="margin-right:8px;"></i>Уведомления</a></nobr>
						{/if}
						<a name="add_customer_contact" account_id="{$a.id}" class="pull-right">
							<i class="fa fa-plus fa-green" style="margin-right:8px;"></i>
						</a>
					</td>
				</tr>
			</thead>

			{foreach $customer_contact as $c}
			<tr>{if $customer_contact_type[$c.customer_contact_type].type == 'worker'}{$w="\r\n"|explode:$c.num}{/if}
				<td width="300px">{if $w}<i class="fa fa-address-book-o" style="margin-right:8px;"></i>{/if}{if $w && $w[1] != ''}{$w[1]}{else}{$customer_contact_type[$c.customer_contact_type].name}{/if}</td>
				<td>{if $w}{$w[0]}&nbsp;&nbsp;{$w[2]}{else}{$c.num}{/if}{if $c.comment}<i class="comment">{$c.comment}</i>{/if}
					{if $c.notify}<i class="fa fa-bell-o" style="margin-left:8px"></i>{/if}
					<a name="edit_customer_contact" customer_contact_id="{$c.id}">
						<i class="fa fa-pencil" style="margin-left:8px;"></i>
					</a>
				</td>
			</tr>
			{/foreach}

		</table>

	</div>

	<div class="col-lg-6 col-md-12">

		<table class="table table-frame table-shadow" style="margin-bottom:30px;">
			<thead>
				<tr>
					<td>Подключенные опции и услуги <nobr><a name="edit_account_service" account_id="{$a.id}" style="margin-left:20px; font-style:normal"><i class="fa fa-plus fa-green" style="margin-right:8px;"></i>Подключить</a></nobr>
					<nobr><a style="margin-left:20px; font-style:normal" name="account_service_history" account_id="{$a.id}"><i class="fa fa-history" style="margin-right:8px;"></i>История</a></nobr></td>


					<td style="width:300px" ><span class="pull-right">Период&nbsp;действия</span></td>
					<!--td style="text-align:right">Дата подключения</td-->
				</tr>
			</thead>

			<tbody>
			{foreach $a.account_service as $as}
				<tr>
					<td>
						<i class="fa 
							{if $as.block == "0"}fa-circle status-active
							{elseif $as.block == "1"}fa-circle-o status-inactive-light
							{else}fa-minus status-inactive-light
							{/if}" style="margin-right:10px;"></i>
							<a name="account_service_info" account_id="{$a.id}" service_id="{$as.service.id}" account_service_id="{$as.id}"
						>{$as.service.name}</a>
						<i class="comment">{$as.service.comment}</i>
					</td>
					<td style="text-align:right">
					{if $as.billing_period.id}
						{$billing_period= $as.billing_period}
						{$billing_period.date_open|date_format:$i18n.date_format.date}
							<sup>{$billing_period.date_open|date_format:$i18n.date_format.time}</sup>
						&nbsp;&ndash;&nbsp;
						{if $billing_period.status != 0}
						{$billing_period.date_finish|date_format:$i18n.date_format.date}
							<sup>{$billing_period.date_finish|date_format:$i18n.date_format.time}</sup>
						{else}
						{$billing_period.date_close|date_format:$i18n.date_format.date}
							<sup>{$billing_period.date_close|date_format:$i18n.date_format.time}</sup>
						( Закрыт )
						{/if}
						{if $billing_period.comment}
							<i class="comment">{$billing_period.comment}</i>
						{/if}
						<a name="edit_billing_period" class="pull-right{if $billing_period.status == 0} disabled{/if}"
							billing_period_id="{$billing_period.id}" 
							billing_period_comment="{$billing_period.comment}" 
							account_id="{$a.id}"
							>
							<i class="fa fa-pencil" style="margin: 0 8px 0 8px;"></i>
						</a>
					{else}
						Расчетный период тарифного плана
					{/if}
					</td>
					<!--td style="text-align:right">
						{if $as.date_attach}
						{$as.date_attach|date_format:$i18n.date_format.date}
							<sup>{$as.date_attach|date_format:$i18n.date_format.time}</sup>
						{/if}
					</td-->
				</tr>
			{/foreach}
			{foreach $a.account_discount as $ad}
				<tr>
					<td>
						<i class="fa fa-percent fa-blue" style="margin-right:10px;"></i>
							<a name="account_discount_info" account_id="{$a.id}" discount_id="{$ad.discount.id}" account_discount_id="{$ad.id}"
						>{$ad.discount.name}</a>
						<i class="comment">{$ad.discount.comment}</i>
					</td>
					<td style="text-align:right">
						{if $ad.date_detach}
							{$ad.date_attach|date_format:$i18n.date_format.date}
								<sup>{$ad.date_attach|date_format:$i18n.date_format.time}</sup>
							&nbsp;&ndash;&nbsp;
							{$ad.date_detach|date_format:$i18n.date_format.date}
								<sup>{$ad.date_detach|date_format:$i18n.date_format.time}</sup>
						{else}
							с&nbsp;{$ad.date_attach|date_format:$i18n.date_format.date}
								<sup>{$ad.date_attach|date_format:$i18n.date_format.time}</sup>
						{/if}
					</td>
				</tr>
			{/foreach}
			</tbody>

		</table>


		<table class="table table-bordered table-shadow" style="margin-bottom:30px;">
			<thead>
				<tr>
					<td colspan="1">Параметры авторизации и подключения к услугам
						<a name="add_account_params" account_id="{$a.id}" account_type="{$a.account_type}" class="pull-right">
							<i class="fa fa-plus fa-green" style="margin-right:8px;"></i>
						</a>
					</td>
				</tr>
			</thead>
			<tbody>
			{foreach $a.service_class as $sc}
			{foreach $sc.account_params as $ap}
				<tr>
					<td>
						<i class="fa 
							{if $ap.status == "1"}fa-circle status-active
							{elseif $ap.status == "-1"}fa-circle status-inactive-light
							{elseif $ap.status == "0"}fa-circle-o status-inactive-light
							{else}fa-minus status-inactive-light
							{/if}" style="margin-right:10px;"></i> {$ap.string} 
						<i class="comment">{$ap.scheme_name}</i>{if $ap.ext_info}<a name="account_params_info" module_name="{$sc.module_name}" account_params_id="{$ap.id}"><i class="fa fa-info-circle" style="margin-left:20px;"></i></a>{/if}
						<a name="edit_account_params" class="pull-right"
							account_id="{$a.id}" account_type="{$a.account_type}" 
							module_name="{$sc.module_name}" account_params_id="{$ap.id}"
							>
							<i class="fa fa-pencil" style="margin-right:8px;"></i>
						</a>
					</td>
				</tr>
			{/foreach}
			{/foreach}
			</tbody>
		</table>

		<table class="table table-bordered table-shadow" style="margin-bottom:30px;">
	
		
			{if $module.cat_connection && $a.connection_id}
			<thead>
				<tr>
					<td colspan="2">Подключение к оборудованию
						<a name="edit_connection" connection_id="{$a.connection_id}" style="" class="pull-right">
							<i class="fa fa-pencil-square-o" style="margin-right:8px;"></i>
						</a>
					</td>
				</tr>
			</thead>
				{if $a.connection.address.id}
				<tr>
					<td width="300px">Адрес подключения</td>
					<td>{$a.connection.address.name}{if $admin_session.admin_priv['BL_FIBER.MAP.GET']}
						{if $a['fiber_node_id'] && $a['fiber_map_id']}
							<a name="fiber_link" fiber_map_id="{$a['fiber_map_id']}" fiber_node_id="{$a['fiber_node_id']}" style="margin-left:20px;font-size: 1.7rem;line-height: 1.0rem;"><i class="fa fa-map-marker"></i></a>
						{/if}
					{/if}
					{if $a.connection.address.comment}<i class="comment"><br>{$a.connection.address.comment|escape|nl2br}</i>{/if}
					</td>
				</tr>
				{/if}
				{*if $a.connection.address.address_type}
				<tr>
					<td>Тип адреса</td>
					<td>{$address_type[$a.connection.address.address_type].name}</td>
				</tr>
				{/if*}
				{if $a.connection.connection_type}
				<tr>
					<td>Тип подключения</td>
					<td>{$connection_type[$a.connection.connection_type].name}</td>
				</tr>
				{/if}
				{if $a.connection.connection_status != -1}
				<tr>
					<td>Статус</td>
					<td><i class="fa fa-circle connection-status-{$a.connection.connection_status}"></i>{$connection_status[$a.connection.connection_status]}</td>
				</tr>
				{/if}
				{if $a.connection.params}
				<tr>
					<td>Параметры подключения к оборудованию</td>
					<td>
						{$a.connection.params}
						<nobr>
						<a name="check_connection" connection_id="{$a.connection_id}" style="margin-left:20px;">
							<i class="fa fa-server" style="margin-right:8px;"></i>Проверить подключение
						</a>
						</nobr>
					</td>
				</tr>
				{/if}
			
				{if $module.bl_nms}
				{foreach $a.alert as $alert}
					{$duration=$smarty.now-$alert.date_open}
					{$d=(int)($duration/86400)}
					{$h=(int)(($duration-$d*86400)/3600)}
					{$m=(int)(($duration-$d*86400-$h*3600)/60)}
					{$s=(int)($duration-$d*86400-$h*3600-$m*60)}
				<tr>
					<td><i class="fa fa-warning" style="color: red; margin-right: 10px;"></i><b>Авария</b></td>
					<td>
						<b>{$alert.sensor.alert_name}</b> : {if $d}{$d} д {/if}{if $h}{$h} ч {/if}{if $m}{$m} мин {/if}{if $s}{$s} сек{/if}
						{if $alert.info}<i class="comment">{$alert.info}</i>{/if}

					</td>
				</tr>
				{/foreach}
				{/if}
			
				{if $module.bl_inventory}
				{foreach $inv_item as $i}
				<tr>
					<td>Абонентское оборудование</td>
					<td>{$i.inv_item_type.name}{if $i.inv_item_type.comment}<i class="comment">{$i.inv_item_type.comment}</i>{/if}
						
						<i class="comment" style="float: right">
							{if $i.sn_list != ''}
								{$sn_list="\n"|explode:$i.sn_list}
								{$first=1}
								{foreach $sn_list as $e}{$sn="|"|explode:$e}{if !$first}, {/if}{if $sn_type[$sn[0]].short_name}{$sn_type[$sn[0]].short_name}: {/if}{$sn[1]}{$first= 0}{/foreach}
							{/if}
						</i>
					</td>
				</tr>
				{/foreach}
				{/if}
			{/if}
		
		</table>


	</div>

</div>


