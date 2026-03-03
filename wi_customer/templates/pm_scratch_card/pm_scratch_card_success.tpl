{extends file='common/success.tpl'}

{block name=success_form}
	<h2>Карта оплаты успешно активирована</h2>
	<p>Баланс лицевого счета <b> {$personal_account_num} </b> пополнен на 
	<nobr><b> {$payment.sum|round:2} </b> {$currency[$session->personal_account.currency].sign}</nobr>.
	<br>
	<br>
	<br>
	</p>
{/block}

{*assign var=payment_service value=$session->get_menu({$payment_service_id})*}
