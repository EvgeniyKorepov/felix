{include file="common/i18n/i18n.tpl"}{*

*}{$column= $admin_settings.account_select.column}{*

*}{function name=column_header}{if $column[$column_var]}"{$column_name}";{/if}{/function}{*


*}{call name=column_header column_name='ID' 					column_var='customer.id'}{*
*}{call name=column_header column_name='Дата создания' 			column_var='customer.date_add'}{*
*}{call name=column_header column_name='Абонент'		 		column_var='customer.name'}{*
*}{if $admin_session.admin_priv['BL_BILLING.CUSTOMER_CONTACT.GET_LIST']}{*
*}{call name=column_header column_name='Контактная информация'	column_var='customer.contact'}{*
*}{/if}{*
*}{call name=column_header column_name='Группа'		 			column_var='customer_group.name'}{*
*}{call name=column_header column_name='Адрес подключения' 		column_var='connection.address.name'}{*
*}{call name=column_header column_name='Тип подключения' 		column_var='connection.connection_type'}{*
*}{call name=column_header column_name='Оборудование' 			column_var='connection.params'}{*
*}{call name=column_header column_name='Лицевой счет' 			column_var='personal_account.num'}{*
*}{call name=column_header column_name='Баланс ЛС' 				column_var='personal_account.balance'}{*
*}{call name=column_header column_name='Договор' 				column_var='contract.num'}{*
*}{call name=column_header column_name='Учетная запись'			column_var='account_type'}{*
*}{call name=column_header column_name='Статус' 				column_var='block'}{*
*}{call name=column_header column_name='Прайс-лист' 			column_var='account.pricelist.name'}{*
*}{call name=column_header column_name='Тариф' 					column_var='account_tariff.tariff.name'}{*
*}{call name=column_header column_name='Следующий тариф' 		column_var='account_tariff.next_tariff.name'}{*
*}{call name=column_header column_name='Расчетный период' 		column_var='account_tariff.billing_period'}{*
*}{call name=column_header column_name='До окончания периода' 	column_var='account_tariff.billing_period.time_left'}{*
*}{call name=column_header column_name='Подключение к услугам' 	column_var='params'}{*
*}{$customer_id= 0}{$connection_id= 0}{$personal_account_id= 0}{$contract_id= 0}
{foreach $account as $a}

{$new_customer= $customer_id != $a.customer.id}{*
*}{$new_connection= $connection_id != $a.connection.id || $a.connection.id == 0}{*
*}{$new_personal_account= $personal_account_id != $a.personal_account.id || $a.personal_account.id == 0 || $new_connection}{*
*}{$new_contract= $contract_id != $a.contract_id || $a.contract_id == 0 || $new_personal_account}{*

*}{if $column['customer.id']}{if $new_customer}{$a.customer.id}{else}{/if};{/if}{*

*}{if $column['customer.date_add']}{if $new_customer}{if $a.customer.date_add}{$a.customer.date_add|date_format:$i18n.date_format.date}{/if}{else}{/if};{/if}{*

*}{if $column['customer.name']}{if $new_customer}{if !empty($a.customer.name)}{$a.customer.name}{else}ID: {$a.customer.id}{/if}{/if};{/if}{*

*}{if $column['customer.contact'] && $admin_session.admin_priv['BL_BILLING.CUSTOMER_CONTACT.GET_LIST']}"{*
*}{if $new_customer}{$contacts="\n"|explode:$a.customer.contact}{*
	*}{foreach $contacts as $contact}{*
		*}{$c="|"|explode:$contact}{if ($c[0] == 91)}{$c[2]} {if ($c[3] != '')}({$c[3]}) {/if}{$c[4]}{else}{$c[2]}{/if}{if !$contact@last}, {/if}{/foreach}{*
*}{else}{/if}";{/if}{*

*}{if $column['customer_group.name']}{if $new_customer}{$a.customer_group.name}{if $a.customer.extra_group}{if $a.customer_group.id},{/if}{*
*}{$extra_group='|'|explode:$a.customer.extra_group}{foreach $extra_group as $gid}{$customer_extra_group[$gid].name}{if !$gid@last},{/if}{*
*}{/foreach}{/if}{else}{/if};{/if}{*

*}{if $column['connection.address.name']}{if $new_connection}{$a.connection.address.name}{else}{/if};{/if}{*

*}{if $column['connection.connection_type']}{if $new_connection}{$connection_type[$a.connection.connection_type].name}{else}{/if};{/if}{*

*}{if $column['connection.params']}{if $new_connection}{$a.connection.params}{else}{/if};{/if}{*

*}{if $column['personal_account.num']}{if $new_personal_account}{$a.personal_account.num}{else}{/if};{/if}{*

*}{if $column['personal_account.balance']}{if $new_personal_account}{if $a.personal_account.id}{$a.personal_account.balance|round:2}{/if}{else}{/if};{/if}{*

*}{if $column['contract.num']}{if $new_contract}{$a.contract.num}{else}{/if};{/if}{*

*}{if $column['account_type']}{if $a.name}{$a.name}{else}{$account_type[$a.account_type].name}{/if};{/if}{*

*}{if $column['block']}{$account_block_type[$a.block]}{if $a.block}{assign var=duration value=((($smarty.now-$a.block_date)/86400)|round:0)}{*
 *} ( {if $duration}{$duration} {$tools->get_number_ending({$duration},array('день','дня','дней'))}{*
 *}{else}{assign var=duration value=((($smarty.now-$a.block_date)/3600)|round:0)}{if $duration}{$duration} {$tools->get_number_ending({$duration},array('час','часа','часов'))}{*
 *}{else}{assign var=duration value=((($smarty.now-$a.block_date)/60)|round:0)}{if $duration}{$duration} {$tools->get_number_ending({$duration},array('минута','минуты','минут'))}{*
 *}{else}меньше минуты{/if}{/if}{/if} ){/if};{/if}{*

*}{if $column['account.pricelist.name']}{if $a.pricelist.id}{$a.contract.basic_contract.num} - {$a.pricelist.name}{/if};{/if}{*

*}{if $column['account_tariff.tariff.name']}{$a.account_tariff.tariff.name};{/if}{*

*}{if $column['account_tariff.next_tariff.name']}{$a.account_tariff.next_tariff.name};{/if}{*

*}{if $column['account_tariff.billing_period']}{*
 *}{if $a.account_tariff.billing_period.id}{$billing_period= $a.account_tariff.billing_period}{*
 *}{$billing_period.date_open|date_format:$i18n.date_format.datetime} - {*
 *}{if $billing_period.status != 0}{$billing_period.date_finish|date_format:$i18n.date_format.datetime}{*
 *}{else}{$billing_period.date_close|date_format:$i18n.date_format.datetime}	( Закрыт ){/if}{*
 *}{if $billing_period.comment} ( {$billing_period.comment} ){/if}{/if};{/if}{*

*}{if $column['account_tariff.billing_period.time_left']}{$time_left= $a.account_tariff.billing_period.time_left}{*
*}{if $a.account_tariff.billing_period.id}{assign var=duration value=(($time_left/86400)|round:0)}{*
*}{if $duration}{$duration} {$tools->get_number_ending({$duration},array('день','дня','дней'))}{*
*}{else}{assign var=duration value=(($time_left/3600)|round:0)}{if $duration}{$duration} {$tools->get_number_ending({$duration},array('час','часа','часов'))}{*
*}{else}{assign var=duration value=(($time_left/60)|round:0)}{if $duration} {$duration} {$tools->get_number_ending({$duration},array('минута','минуты','минут'))}{*
*}{else}меньше минуты{/if}{/if}{/if}{/if};{/if}{*

*}{if $column['params']}"{$a.params|replace:"-1|":"-"|replace:"0|":"*"|replace:"1|":"+"}";{/if}{*

*}{$customer_id= $a.customer.id}{$connection_id= $a.connection.id}{$personal_account_id= $a.personal_account.id}{$contract_id= $a.contract.id}
{/foreach}
