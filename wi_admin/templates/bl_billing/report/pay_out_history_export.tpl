{include file="common/i18n/i18n.tpl"}{*

*}{$column= $admin_settings.pay_out_history.column}{*

*}{function name=column_header}{if $column[$column_var]}"{$column_name}";{/if}{/function}{*

*}{call name=column_header column_name='ID' 						column_var='payment.id'}{*
*}{call name=column_header column_name='Дата/Время'				column_var='payment.date_add'}{*
*}{call name=column_header column_name='Сумма платежа'			column_var='payment.sum'}{*
*}{call name=column_header column_name='Тип платежа'				column_var='payment.payment_type'}{*
*}{call name=column_header column_name='Тарифный план'			column_var='payment.tariff_name'}{*
*}{call name=column_header column_name='Услуга'					column_var='payment.service_name'}{*
*}{call name=column_header column_name='Абонент'					column_var='payment.customer_name'}{*
*}{call name=column_header column_name='Учетная запись'			column_var='payment.account_type'}{*
*}{call name=column_header column_name='Лицевой счет'				column_var='payment.personal_account'}{*
*}{call name=column_header column_name='Инициатор платежа'		column_var='payment.initiator'}{*
*}{call name=column_header column_name='Основная группа'			column_var='payment.customer_group'}{*
*}{call name=column_header column_name='Адрес абонента'			column_var='payment.address_name'}
{foreach $payment as $p}{if $column['payment.id']}"{$p.id}";{/if}{*
*}{if $column['payment.date_add']}"{$p.date_add|date_format:$i18n.date_format.date} {$p.date_add|date_format:$i18n.date_format.time}";{/if}{*
*}{if $column['payment.sum']}"{$p.sum|round:2}";{/if}{*
*}{if $column['payment.payment_type']}"{$p.payment_type.name|escape}{if $p.comment} ({$p.comment|escape}){/if}";{/if}{*
*}{if $column['payment.tariff_name']}"{$p.tariff.name|escape}";{/if}{if $column['payment.service_name']}"{$p.service.name|escape}";{/if}{*
*}{if $column['payment.customer_name']}"{if !empty($p.customer.name)}{$p.customer.name|escape}{else}ID: {$p.customer.id}{/if}";{/if}{*
*}{if $column['payment.account_type']}"{$account_type[$p.account.account_type].name|escape}";{/if}{if $column['payment.personal_account']}"{$p.personal_account.num|escape}{if $p.personal_account.comment} ({$p.personal_account.comment|escape}){/if}";{/if}{*
*}{if $column['payment.initiator']}"{$initiator_type[$p.initiator_type]|escape}{if $p.initiator_type == 1} ({if $p.admin.name}{$p.admin.name|escape}{else}{$p.admin.login|escape}{/if}){/if}";{/if}{*
*}{if $column['payment.customer_group']}"{$customer_group[$p.customer.customer_group_id].name|escape}";{/if}{*
*}{if $column['payment.address_name']}"{$p.address.name|escape}";{/if}

{/foreach}
