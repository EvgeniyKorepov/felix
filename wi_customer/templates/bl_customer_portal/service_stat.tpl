{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb()}
{/block}



{block name=page}

{assign var=menu value=$session->get_menu()}

<form name="fm_service_stat" action="" method="post">
	<input type="hidden" name="action_id" value="{$session->action_id}" >
	<input type="hidden" name="service_class_id" value="{$service_class_id}" >

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>{$menu.name}</h1>
			</div>
			
			<ul class="nav nav-tabs">
				{foreach $service_class as $sc}
				<li class="nav-item">
					<a class="nav-link{if $sc.id == $service_class_id} active{/if}" service_class_id="{$sc.id}">{$sc.name}</a>
				</li>
				{/foreach}
			</ul>
			<div class="form">
				{block name="service_stat"}{/block}
				<div style="height:4rem"></div>
			</div>
		</div>
	</div>
</form>

{/block}


{block name=script}
		<script src="/templates/bl_customer_portal/service_stat.js"></script>
{/block}


