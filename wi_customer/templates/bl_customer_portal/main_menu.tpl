{extends file="`$main_tpl`"}

{block name=page}
{include file='common/i18n/i18n.tpl'}


{function name=main_menu}
	{foreach $session->menu.group as $mm}
		{if $mm.id == $id}
		{foreach $mm.group as $m}
			{if $m.id != '.support.post' && !$session->account.id} {continue} {/if}
			{if $m.position < 1000}
			{if $id == '.account' && $session->account.block == 4}
				{if $m.id != '.account.activate' && $m.id != '.account.account_select'}{continue}{/if}
			{/if}
			{if $m.id == '.account.account_select' && !$session->multiacc} {continue} {/if}
			{if $m.id == '.account.activate' && $session->account.block != 4} {continue} {/if}

			<div class="{if $m.class == ''}tile{else}{$m.class}{/if}" action_id="{$m.id}">
				<div class="tile-content">
					<div class="tile-caption">{$m.name}</div>
					<div class="tile-icon">
						<i class="fa {$m.icon}"></i>
					</div>
				</div>
			</div>
			{/if}
		{/foreach}
		{/if}	
	{/foreach}
{/function}

<form name="fm_main_menu" action="" method="post">
	<input type="hidden" name="action_id" value="" >
	<input type="hidden" name="del_customer_message_id" value="" >
</form>	

{*
<pre>
{$session->personal_account|@print_r}
</pre>
*}

{if $session->account}
				
{if $session->customer_message}
<div class="tile-container row">
	<div class="col-md-12 notification-container">
		{foreach $session->customer_message as $cm}
			{if $cm.account_id == $session->account.id || $cm.account_id == 0}
				<div class="notification">											
					{if ($cm.options && $cm.options.close_disabled != '1') || !$cm.options}
					<i class="fa fa-times notification-close" customer_message_id="{$cm.id}"></i>
					{/if}
				{$cm.message}
				</div>
			{/if}
		{/foreach}
	</div>
</div>
{/if}

<div class="tile-container row">
	<div class="cell col-lg-3 col-md-12">
		<div class="row">
			<div class="cell col-lg-12">
				<h1>Счёт<a class="refresh_link" onclick=""><i class="fa fa-sync-alt"></i></a></h1>
			</div>
			<div class="cell col-lg-12">
				<div class="info-block">
					<div class="info-block-content">
						<div class="info-name">Баланс на сегодня, {$session->timestamp|date_format:$i18n.date_format.time}</div>
						<div class="info-value">
						{$balance=$session->personal_account.balance|round:2}
						{if $balance == '-0'}{$balance= 0}{/if}
						{$balance} {$currency[$session->personal_account.currency].sign}
						</div>
					</div>
				</div>
				<div class="info-block">
					<div class="info-block-content">
						<div class="info-name">Лицевой счёт</div>
						<div class="info-value">{$session->personal_account.num}</div>						
						{if $session->personal_account.pay_in_block == '1'}
							{$new_payment= 0}
							{foreach $session->menu.group as $mm}
								{foreach $mm.group as $m}
									{if $m.id == '.personal_account.new_payment'}{$new_payment= 1}{/if}
								{/foreach}
							{/foreach}
							{if $new_payment}
							<div class="info-lock">
								<div class="info-comment"><br><i class="fa fa-lock"></i>Блокировка пополнения ЛС</div>
							</div>
							{/if}
						{/if}
					</div>
				</div>
			</div>
		</div>
	</div>

	<div class="cell col-lg-9 col-md-12">
		{call name=main_menu id='.personal_account'}
	</div>
	
</div>

<div class="tile-container row">

	<div class="cell col-lg-12 divider-line">
	</div>

	<div class="cell col-lg-3 col-md-12">
		<div class="info-name">Учётная запись</div>
		{$account= $session->account}
		<h1>&laquo;{if $account.name}{$account.name}{else}{$account_type[$account.account_type].name}{/if}&raquo;</h1>

		{$tariff= $session->account.account_tariff.tariff}
		{if $tariff.id}
		<div class="info-name">Тариф</div>
		<div class="info-value">&laquo;{$tariff.name}&raquo;</div>
		<div class="info-comment"><br>
			{$tariff.info|nl2br}
		</div>
		{/if}

		{if $session->account.block || $session->account.delayed_block_date}
		<div class="info-name">Статус</div>
			{if $session->account.block}
			<div class="info-lock">
				<div class="info-comment"><br><i class="fa fa-lock"></i>{$account_block_type[$session->account.block]}</div>
			</div>
			<div class="info-comment">Услуги по тарифу не предоставляются</div>
			{else if $session->account.delayed_block_date}
			<div class="info-lock">
				<div class="info-comment"><br><i class="fa fa-clock"></i>Отложенная блокировка</div>
				<div class="info-comment">до 
					{$session->account.delayed_block_date|date_format:$i18n.date_format.date}
						<sup>{$session->account.delayed_block_date|date_format:$i18n.date_format.time}</sup>
				</div>
			</div>
			{/if}
		
		{else}
			{$billing_period= $account.account_tariff.billing_period}
			{if $billing_period && $billing_period.status != 0}
				{$paid_till=$billing_period.date_finish}
				{if $session->account.paid_till}{$paid_till=$session->account.paid_till}{/if}
				{if ($paid_till-0) > 315522000}
			<div class="info-name">Оплачен до</div>
			<div class="info-value">
				{call name=date_literal date=$paid_till assign=paid_until}
				{*обрезаем год, если совпадает с текущим*}
				{$paid_until|replace:($smarty.now|date_format:'%Y'):''}
			</div>
			<div class="info-comment"></div>
				{/if}
			{/if}			
		{/if}
        {if $session->account.account_tariff.next_tariff.id}
		<div class="info-comment"><br>
			Запланирован переход на тариф &laquo;{$session->account.account_tariff.next_tariff.name}&raquo;
		</div>
        {/if}

	</div>

	<div class="cell col-lg-9 col-md-12">
		{call name=main_menu id='.account'}
	</div>

</div>

{/if} {* $session->account *}


{call name=main_menu id='.support' assign=support_data}
{if $support_data|trim}
<div class="tile-container row">

	<div class="cell col-lg-12 divider-line">
	</div>

	<div class="cell col-lg-3 col-md-12">
        <h1>Поддержка</h1>
        <div class="info-comment">Служба поддержки поможет вам в решении ваших проблем и ответит на вопросы</div>
	</div>
	<div class="cell col-lg-9 col-md-12">
		{$support_data}
	</div>

</div>
{/if}


				
				
{/block}

{block name=script}
		<script src="/templates/bl_customer_portal/main_menu.js"></script>
{/block}

