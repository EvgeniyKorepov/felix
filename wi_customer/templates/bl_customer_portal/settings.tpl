{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb()}
{/block}

{block name=page}

{$menu=$session->get_menu('.support.settings')}

{if $menu}
	<form name="fm_extra_menu" action="" method="post">
		<input type="hidden" name="action_id" value="" >
	</form>	
	<div class="extra-menu">
		<div class="row">
			<div class="cell col-lg-12">
				<div class="page-header">
					<h1>{$menu.name}</h1>
				</div>		
			</div>
		</div>
		<div class="tile-container row">
			<div class="cell col-lg-10">
				{foreach $menu['group'] as $m}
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
	</div>
{/if}

{/block}




{block name=script}
	<script src="/templates/bl_customer_portal/settings.js"></script>
{/block}

