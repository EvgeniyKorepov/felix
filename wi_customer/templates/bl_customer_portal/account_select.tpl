{extends file="`$main_tpl`"}

{*block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb()}
{/block*}



{block name=page}

{assign var=menu value=$session->get_menu()}

<form name="fm_account_select" action="" method="post">
	<input type="hidden" name="action_id" value="" >
	<input type="hidden" name="method" value="do_select" >
	<input type="hidden" name="account_id" value="" >
</form>

<div name="account_select" class="tile-container row">

	<div class="cell col-lg-3">
		<h1>Учетные записи</h1>
		<div class="info-comment">Выберите учетную запись</div>
	</div>

	<div class="cell col-lg-9">
		{foreach $account as $a}
			<div class="tile-wide" action_id="{$menu.id}" account_id="{$a.id}">
				<div class="tile-content">
					<div class="tile-caption-big">
						&laquo;{if $a.name}{$a.name}{else}{$account_type[$a.account_type].name}{/if}&raquo;
						<div class="tile-extra-info">
						<p style="line-height:1.5rem;font-size:1.5rem;padding-top:1rem">{$a.account_tariff.tariff.name}</p>
						{if $a.block}
						<p style="margin-right:80px; font-size:1.2rem; color:#f00;" >
							{$account_block_type[$a.block]}
						</p>
						{else}
						<p style="margin-right:80px;" class="tariff-comment">{$a.account_tariff.tariff.info}</p>
						{/if}
						</div>
					</div>
					<div class="tile-icon" {if $a.block}style="color:#f00; border-color:#f00;"{/if}>
						<i class="fa {if $a.block}fa-exclamation-triangle{else}{$menu.icon}{/if}"></i>
					</div>
				</div>
			</div>
		{/foreach}
	</div>

</div>

{assign var=menu value=$session->get_menu('.support')}
{if $menu['group']}
<div name="support" class="tile-container row">

	<div class="cell col-lg-12 divider-line"></div>

	<div class="cell col-lg-3">
		<div class="page-header">
			<h1>{$menu.name}</h1>
			<div class="info-comment">Служба поддержки поможет вам в решении ваших проблем и ответит на вопросы</div>
		</div>		
	</div>

	<div class="cell col-lg-9">
		{foreach $menu['group'] as $m}
			{if $m.id != '.support.post'}{continue}{/if}
			<div class="{if $m.class == ''}tile{else}{$m.class}{/if}" 
				action_id="{$m.id}">
				<div class="tile-content">
					<div class="tile-caption">{$m.name}</div>
					<div class="tile-icon">
						<i class="fa {$m.icon}"></i>
					</div>
				</div>
			</div>
		{/foreach}
	</div>
</div>
{/if}

{/block}


{block name=script}
		<script src="/templates/bl_customer_portal/account_select.js"></script>
{/block}


