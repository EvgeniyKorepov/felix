{extends file='common/success.tpl'}

{block name=success_form}
	<h2>Платеж успешно выполнен.</h2>
		<p>
			Баланс лицевого счета <b> {$personal_account_num} </b> пополнен на 
			<nobr><b> {$sum|round:2} </b> {$currency[$session->personal_account.currency].sign}</nobr>.
		</p>
	<br>
	<br>
	<br>
{/block}
