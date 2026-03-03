{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{$breadcrumb= $session->get_breadcrumb(NULL, "Подтверждение удаления карты", 3)}
{/block}

{block name=css}
	<link rel="stylesheet" href="/templates/service_autopay/css/service_autopay.css">
{/block}

{block name=page}
{include file="common/i18n/i18n.tpl"}
{include file='bl_customer_portal/i18n.tpl'}

{assign var=service_menu value=$session->get_menu()}


<form name="fm_bankcards" class="service_autopay" action="" method="post">
	<input type="hidden" name="action_id" value="{$service_menu.id}" >
	<input type="hidden" name="method" value="" >
	<input type="hidden" name="binding_id" value="{$binding_id}" >
	<input type="hidden" name="bankcard" value="{$bankcard}" >
	<input type="hidden" name="detach_autopay" value="1" >

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>Подтверждение удаления карты</h1>
			</div>
			<div class="form">
				<div class="row autopay_table">
					<div class="col-sm-12">
						
						<div style="margin-top: 15px;margin-bottom: 50px;"><i class="fa fa-2x fa-exclamation-triangle" style="margin-right: 18px;margin-top: -5px;color: #ff6f4e;float:left;"></i><div style="float:left;">
						{if $autopay|@count == 1}
							При удалении карты "{$bankcard}" автоматически будет удалён автоплатеж «{if $a.name != ''}{$a.name}{else}Автоплатёж{/if}»
						{else}
							При удалении карты "{$bankcard}" автоматически будут удалены автоплатежи: 
							{$n=1}
							{foreach $autopay as $a}
							«{if $a.name != ''}{$a.name}{else}Автоплатёж{/if}»{if $n < $autopay|@count}, {/if}
							{assign var=n value=$n+1} 
							{/foreach}
						{/if}</div>
						</div>
						
					</div>
				</div>
				
				<div class="row">
					<div class="cell col-lg-12">
						<button name="binding_del" type="button" class="btn btn-primary btn-wide">Удалить карту</button>
						<button name="cancel" type="button" class="btn btn-secondary btn-wide">Отмена</button>
					</div>
				</div>

			</div>
		</div>
	</div>



</form>

{/block}



{block name=script}
		<script src="/templates/service_autopay/bankcards_del.js"></script>
{/block}

