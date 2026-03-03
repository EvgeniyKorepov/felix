{extends file='bl_customer_portal/service_attach.tpl'}


{block name=service_options}

{$count=$account_params|@count}
{if $count > 0}
	{$phone=$account_params[0].phone}
{/if}

<tr>
	<td><b>Номер телефона</b><br>Укажите номер телефона который будет использоваться<br>для регистрации в сервисе &laquo;Wink&raquo;.</td>
	<td style="vertical-align:middle">
		<input name="phone" class="form-control" type="text" format="{$phone_format[1].format}" value="{$phone}" style="max-width:250px" />
	</td>
</tr>

{/block}


{block name=buttons}
	{$disabled=1}
	{if $packet.base_packets}
		{foreach $account_packet as $p}{if $packet.base_packets[$p.id]}{$disabled=0}{break}{/if}{/foreach}
	{else}
		{$disabled=0}
	{/if}
	<button name="btn_do_service_attach" type="button" class="btn btn-wide btn-primary" {if $disabled}disabled{/if} >Подключить</button>
	<button name="btn_cancel" type="button" class="btn btn-secondary btn-wide" >Отмена</button>
{/block}



{block name=script}
		<script src="/templates/common/lib/jquery.maskedinput/jquery.maskedinput.js"></script>
		<script src="/templates/bl_customer_portal/service_attach.js"></script>
		<script src="/templates/service_wink/service_attach.js"></script>
{/block}
