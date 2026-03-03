{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb(NULL)}
{/block}


{block name=page}
	<form name="fm_pm_paymaster" action="/" method="post">
		<input type="hidden" name="action_id" value="{$session->action_id}" >
		<input type="hidden" name="invoice_id" value="{$invoice_id_get}" >
	</form>
	<script>
		document.fm_pm_paymaster.submit(); <!-- GET -> POST -->
	</script>
{/block}

