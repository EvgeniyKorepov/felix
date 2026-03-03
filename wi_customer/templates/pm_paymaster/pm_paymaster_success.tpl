{extends file='common/success.tpl'}

{block name=success_form}
	{if $pm_paymaster_invoice.status == 'Settled'}
	<h2>Оплата счета № {$pm_paymaster_invoice.invoice_id} успешно выполнена.</h2>
		<p>
			Баланс лицевого счета <b> {$personal_account.num} </b> пополнен на 
			<nobr><b> {$pm_paymaster_invoice.sum|round:2} </b> {$currency[$personal_account.currency].sign}</nobr>.
		</p>
	{else}
		<p>
			Статус оплаты счета № {$pm_paymaster_invoice.invoice_id} не подтвержден.
		</p>
		<form name="fm_pm_paymaster" action="" method="post">
			<input type="hidden" name="action_id" value="{$session->action_id}" >
			<input type="hidden" name="invoice_id" value="{$pm_paymaster_invoice.invoice_id}"  >
		</form>

	{/if}
	<br>
	<br>
	<br>
{/block}




{if $pm_paymaster_invoice.status != 'Settled'}

{block name=success_button}
<button name="btn_check_status" type="button" class="btn btn-wide" onclick="document.fm_pm_paymaster.submit();" >Проверить статус</button>
{/block}

{/if}


