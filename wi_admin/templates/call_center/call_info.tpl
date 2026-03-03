<div class="call_info">
	<button id="close_call_info" name="btn_close" type="button" class="close"><span>×</span></button>
	
	<p class="phone_call_info"><i class="fa fa-phone call-animation"></i>{$call.from}</p>

	{if $account}
	<p class="customer_call_info">
		<a id="open_call_customer" customer_id="{$account[0].customer.id}">{$account[0].customer.name}</a>
	</p>
	{/if}

</div>