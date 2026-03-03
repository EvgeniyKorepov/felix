{extends file='common/success.tpl'}

{block name=success_form}
	{if $data}
	<h2>Оплата счета № {$order_id} успешно выполнена.</h2>
		<p>
			Баланс лицевого счета <b> {$session->personal_account['num']} </b> пополнен на 
			<nobr><b> {$data.sum|round:2} </b> {$currency[$session->personal_account['currency']].sign}</nobr>.
		</p>
	{else}
		<p>
			Статус оплаты счета № {$order_id} пока не подтвержден.
		</p>
		<form name="fm_pm_intellect_money" action="" method="post">
			<input type="hidden" name="action_id" value="{$session->action_id}" >
			<input type="hidden" name="order_id" value="{$order_id}"  >
		</form>

	{/if}
	<br>
	<br>
	<br>
{/block}




{if $data == ''}

{block name=success_button}
<button name="btn_check_status" type="button" class="btn btn-wide" onclick="document.fm_pm_intellect_money.submit();" >Проверить статус</button>
{/block}

{/if}


