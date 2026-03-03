{extends file='common/error.tpl'}

{block name=error_form}
	<p>
	Оплата счета № {$pm_best2pay_invoice.invoice_id} НЕ выполнена.<br>
	Операция отклонена банком.
	<br>
	<br>
	</p>
{/block}

{*assign var=payment_service value=$session->get_menu({$payment_service_id})*}
