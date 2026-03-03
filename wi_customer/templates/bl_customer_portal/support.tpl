{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb(NULL, 'Поддержка', true)}
{/block}


{block name=page}
{include file="common/i18n/i18n.tpl"}

{assign var=menu value=$session->get_menu()}

<form name="fm_support" action="" method="post">
	<input type="hidden" name="action_id" value="" >

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>{if $mobile_app}{$menu.name}{else}Поддержка{/if}</h1>
			</div>
		{if $mobile_app}
			<div class="form">
				<div class="row">
					<div class="cell col-md-8">						
						{if $menu.id == '.support.faq'}
							{if $menu_settings.faq}
								<table class="table table-hover">
									<tbody>
									{assign var=faq value="\r\n\r\n"|explode:$menu_settings.faq}
									{foreach $faq as $f}
										{assign var=br value=$f|strpos:"\n"}

											<tr style="cursor:pointer;">
												<td class="faq-row">
													<i class="fa fa-question-circle-o faq-icon"></i>	
													<div class="faq-caption">
													{if $br}
														{$f|substr:0:$br}
													{else}
														{$f}
													{/if}
													</div>
													{if $br}
														<div class="faq_text">{$f|substr:($br+1)|nl2br}</div>
													{/if}
												</td>
												<td class="faq-arrow">
													<i class="fa fa-angle-right"></i>
													<i class="fa fa-angle-down"></i>
												</td>
											</tr>
									{/foreach}
									</tbody>
								</table>
							{/if}
						{else if $menu.id == '.support.call'}
							<div style="height:4rem"></div>
							{$menu_settings.call}
							<div style="height:4rem"></div>
						{/if}
					</div>
				</div>
			</div>
		{else}
			<ul class="nav nav-tabs">
				{if $menu_settings.faq}
				<li class="nav-item">					
					<a class="nav-link active" data-toggle="tab"  href="#support_faq_pane" style="line-height: 1.2rem;">Частые вопросы<br>&nbsp;</a>
				</li>
				{/if}
				{if $menu_settings.call}
				<li class="nav-item">
					<a class="nav-link{if $menu_settings.faq}{else} active{/if}" data-toggle="tab"  href="#support_call_pane" style="width:auto;line-height: 1.2rem;">Позвонить в <br>поддержку</a>
				</li>
				{/if}
			</ul>
			<div class="tab-content">
				{if $menu_settings.faq}
				<div class="tab-pane active form" id="support_faq_pane" style="padding:0">
					<table class="table table-hover">
						<tbody>
						{assign var=faq value="\r\n\r\n"|explode:$menu_settings.faq}
						{foreach $faq as $f}
							{assign var=br value=$f|strpos:"\n"}

								<tr style="cursor:pointer;">
									<td class="faq-row">
										<i class="fa fa-question-circle-o faq-icon"></i>	
										<div class="faq-caption">
										{if $br}
											{$f|substr:0:$br}
										{else}
											{$f}
										{/if}
										</div>
										{if $br}
											<div class="faq_text">{$f|substr:($br+1)|nl2br}</div>
										{/if}
									</td>
									<td class="faq-arrow">
										<i class="fa fa-angle-right"></i>
										<i class="fa fa-angle-down"></i>
									</td>
								</tr>
						{/foreach}
						</tbody>
					</table>
				</div>
				{/if}
				{if $menu_settings.call}
				<div class="tab-pane form{if $menu_settings.faq}{else} active{/if}" id="support_call_pane">
					<div style="height:4rem"></div>
					{$menu_settings.call}
					<div style="height:4rem"></div>
				</div>
				{/if}
			</div>
		{/if}


		</div>
	</div>

</form>	



{/block}




{block name=script}
		<script src="/templates/bl_customer_portal/support.js"></script>
{/block}


