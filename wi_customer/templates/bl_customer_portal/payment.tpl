{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb('.personal_account.new_payment')}
{/block}



{block name=page}

	{if $mobile_app}<div class="frame" >{/if}

	<form name="fm_payment" action="" method="post" >
		<input type="hidden" name="action_id" value="" >
		<input type="hidden" name="other_personal_account" value="{$other_personal_account}">

		<div class="row">
			<div class="cell col-lg-12">
				{if !$mobile_app}
				<div class="page-header">
					<h1>Пополнить счёт</h1>
				</div>
				{/if}
				<div class="form">

					<div class="form-group form-group-lg row">
						<label class="col-md-3 col-sm-4 form-control-label">Лицевой счет</label>
						<div class="col-md-5 col-sm-7">
							<input name="personal_account_num" type="text" class="form-control" value="{if $other_personal_account}{$personal_account_num}{else}{$session->personal_account.num}{/if}" {if $other_personal_account && $personal_account_num == ''}autofocus{/if} {if !$other_personal_account}readonly{/if}>
						</div>
					</div>

					{if !$mobile_app}

						<div class="form-group form-group-lg row">
							<label class="col-md-3 col-sm-4 form-control-label">Способ оплаты</label>
							<div class="col-md-5 col-sm-7">
								{$payment_method= $session->get_menu('.personal_account.new_payment')}
								{$payment_method_id= $session->trim_menu_id(3)}
								<select name="payment_method_id" class="form-control" >
									{foreach $payment_method['group'] as $m}
										{if $m.position < 1000 && ($m.group || $m.no_group)}
										<option value="{$m.id}"{if $m.id == $payment_method_id} selected="selected"{/if}>
											{$m.name}
										</option>
										{/if}
									{/foreach}
								</select>
							</div>
						</div>

						{if !$hide_payment_service_select}
							{$payment_service= $session->get_menu($payment_method_id)}
							{$payment_service_id= $session->trim_menu_id(4)}
							{if $payment_service['group']}
							<div class="form-group form-group-lg row">
								<label class="col-md-3 col-sm-4 form-control-label">Сервис оплаты</label>
								<div class="col-md-5 col-sm-7">
									<select name="payment_service_id" class="form-control" >						
										{foreach $payment_service['group'] as $m}
										<option value="{$m.id}"{if $m.id == $payment_service_id} selected="selected"{/if}>
											{$m.name}
										</option>
										{/foreach}
									</select>
								</div>
							</div>
							{/if}
						{/if}

					{/if} {* !$mobile_app *}

				</div>
			</div>
		</div>

	</form>	


	{block name=form}{/block}

	{if !$mobile_app}

		{$menu=$session->get_menu('.personal_account.new_payment.other')}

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
					<div class="cell col-lg-9 col-md-12">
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

	{/if}

	{if $mobile_app}</div>{/if}

{/block}




{block name=script}
		<script src="/templates/bl_customer_portal/payment.js"></script>
		{$smarty.block.child}
{/block}


