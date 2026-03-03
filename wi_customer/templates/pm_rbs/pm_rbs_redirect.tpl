{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb(NULL)}
{/block}


{block name=page}
	<form name="fm_pm_rbs" action="/" method="post">
		<input type="hidden" name="action_id" value="{$session->action_id}" >
		<input type="hidden" name="order_id" value="{$order_id_get}" >
	</form>
	<script>
		document.fm_pm_rbs.submit(); <!-- GET -> POST -->
	</script>
{/block}

