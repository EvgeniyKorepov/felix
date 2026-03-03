{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{if $account_discount}
		{$discount= $account_discount.discount}
	{/if}

	{$breadcrumb= $session->get_breadcrumb(NULL, {$discount.name}, 2)}
	{*assign var=breadcrumb value=$session->get_breadcrumb(NULL, {$discount.name}, 2, true)*}
{/block}



{block name=page}
{include file="common/i18n/i18n.tpl"}
{include file='bl_customer_portal/i18n.tpl'}

{$discount_menu= $session->get_menu()}

{if $account_discount}
	{$discount= $account_discount.discount}
{/if}



<form name="fm_discount_info" action="" method="post">
	<input type="hidden" name="action_id" value="{$discount_menu.id}" >
	<input type="hidden" name="discount_id" value="{$discount.id}" >
	<input type="hidden" name="account_discount_id" value="{$account_discount_id}" >
	<input type="hidden" name="method" value="" >

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>Скидка</h1>
			</div>
			<div class="form">
				<div class="row">
				</div>
				<div class="row">
					<div class="cell col-lg-12">
						<button name="btn_discount_ctl" type="button" class="btn btn-secondary"
						action_id=".account.discount"
						>Опции и услуги</button>
					</div>
				</div>
			</div>
		</div>
	</div>
</form>

{/block}



{block name=script}
		<script src="/templates/bl_customer_portal/discount_info.js"></script>
{/block}

