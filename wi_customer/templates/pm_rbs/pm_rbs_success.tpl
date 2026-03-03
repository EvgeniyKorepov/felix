{extends file='common/success.tpl'}

{block name=success_form}
	{if $pm_rbs_invoice.status == 2}
	<h2>Оплата счета № {$pm_rbs_invoice.order_number} успешно выполнена.</h2>
		<p>
			Баланс лицевого счета <b> {$personal_account.num} </b> пополнен на 
			<nobr><b> {$pm_rbs_invoice.sum|round:2} </b> {$currency[$personal_account.currency].sign}</nobr>.
		</p>
	{elseif $pm_rbs_invoice.status == 0 || $pm_rbs_invoice.status == 1 || $pm_rbs_invoice.status == 5}
		<p>
			Статус оплаты счета № {$pm_rbs_invoice.order_number} не подтвержден.
		</p>
		<form name="fm_pm_rbs" action="" method="post">
			<input type="hidden" name="action_id" value="{$session->action_id}" >
			<input type="hidden" name="order_id" value="{$pm_rbs_invoice.order_id}"  >
		</form>

	{/if}
	<br>
	<br>
	<br>
{/block}




{if $pm_rbs_invoice.status == 0 || $pm_rbs_invoice.status == 1 || $pm_rbs_invoice.status == 5}

{block name=success_button}
<button name="btn_check_status" type="button" class="btn btn-wide" onclick="document.fm_pm_rbs.submit();" >Проверить статус</button>
{/block}

{/if}


