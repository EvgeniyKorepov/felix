{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb(NULL, {$tariff.name}, 2)}
{/block}



{block name=page}
{include file='bl_customer_portal/i18n.tpl'}
{$menu= $session->get_menu()}

{assign var=tariff_menu value=$session->get_menu()}

{call 	name=print_period_unit 
		unit=$tariff.billing_scheme.billing_period_unit 
		duration=$tariff.billing_scheme.billing_period_duration
		assign=tariff_billing_period}

{if $tariff.billing_scheme.charge_period_type}
	{call 	name=print_period_unit 
			unit=$tariff.billing_scheme.charge_period_unit 
			duration=$tariff.billing_scheme.charge_period_duration
			assign=tariff_charge_period}
{/if}

{$charge_tariff= $tariff.billing_scheme.charge_tariff}

{function name=service_table}
<table class="table">
	<thead>
		<tr>
			<th style="width:40%;">Название</th>
			<th style="width:35%;" class="hidden-xs-down">Описание</th>
			{if !($charge_tariff && $auto_attach)}
			<th style="width:25%;text-align:left;padding-left:60px">Абонентская плата</th>
			{/if}
		</tr>
	</thead>
	<tbody>
	{foreach $service as $s}
	{if $s.auto_attach == $auto_attach}
		{if $s.visibility != 0 && $s.visibility != 2}{continue}{/if}
		{if $service_group_id}
			{if $s.service_group_id != $service_group_id}{continue}{/if}
		{else}
			{if $s.service_group.tariff_service_group != 0 && $s.service_group.tariff_service_group != ''}{continue}{/if}
		{/if}

		{if $s.billing_scheme.billing_period_type}
			{call 	name=print_period_unit 
					unit=$s.billing_scheme.billing_period_unit 
					duration=$s.billing_scheme.billing_period_duration
					assign=billing_period}
		{/if}

		<tr>
			<td>{$s.name}
					<div class="service-info hidden-sm-up" style="color:#888; margin-top:20px; margin-right: -130px;">
					{assign var="br" value=$s.info|strpos:"\n"}
					{if $br}
						{$s.info|substr:0:$br}
						<span class="object-info-min">
							...
						</span>
						<span class="object-info-more">
							ещё
						</span>
						<span class="object-info-extra">
							{$s.info|substr:($br+1)|nl2br}
						</span>
						<span class="object-info-less">
							свернуть
						</span>
					{else}
						{$s.info}
					{/if}		
					</div>									
				</div>
			</td>
			<td class="hidden-xs-down">
				<div class="service-info">
					{assign var="br" value=$s.info|strpos:"\n"}
					{if $br}
						{$s.info|substr:0:$br}
						<span class="object-info-min">
							...
						</span>
						<span class="object-info-more">
							ещё
						</span>
						<span class="object-info-extra">
							{$s.info|substr:($br+1)|nl2br}
						</span>
						<span class="object-info-less">
							свернуть
						</span>
					{else}
						{$s.info}
					{/if}											
				</div>
			</td>
			{if !($charge_tariff && $auto_attach)}
			<td style="text-align:left;font-size:1.5rem; line-height:1.5rem;padding-left:60px;">
				<nobr>{$s.price_periodic|round:2} {$currency[$s.currency].sign}</nobr>
				<span style="padding:0 0">/</span>
				<span style="font-size:1rem;color:#4c4c4c;">
				<nobr>
				{if $s.billing_scheme.billing_period_type}
					{if $s.billing_scheme.billing_period_duration > 1}
						{$s.billing_scheme.billing_period_duration}
					{/if}
					{$billing_period}
				{else} {* расчетный период услуги равен расчетному периоду тарифного плана*}
					{if $tariff.billing_scheme.billing_period_duration > 1}
						{$tariff.billing_scheme.billing_period_duration}
					{/if}
					{$tariff_billing_period}
				{/if}
				</nobr>
				</span>
			</td>
			{/if}
		</tr>
	{/if}
	{/foreach}
	</tbody>
</table>
{/function}


<form name="fm_tariff_info" action="" method="post">
	<input type="hidden" name="action_id" value="{$session->action_id}" >
	<input type="hidden" name="tariff_id" value="{$tariff.id}" >

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>{$menu.name}</h1>
			</div>
			{if $tariff_change}
			<div class="success_message">
				<h2>Операция успешно завершена</h2>
                {if $tariff_change == 1}
				<p>Переход на тарифный план &laquo;{$tariff.name}&raquo; выполнен.</p>
                {else}
                <p>Переход на тарифный план &laquo;{$tariff.name}&raquo; запланирован на начало следующего расчетного пеиода.</p>
                {/if}
			</div>
			{/if}
			<div class="form">
				<div class="row">
					<div class="cell col-md-8">
						{if $tariff.id == $session->account.tariff_id}
							<div class="tariff-top">У вас подключен тариф</div>
						{/if}
						<div class="tariff-header">
							<div class="tariff-icon">
								<i class="fa fa-calculator fa-3x" style="color:#4aa0ff;margin-top:-5px;"></i>
							</div>
							<div class="tariff-name-container">
								<div class="tariff-name">{$tariff.name}</div>
								<div class="tariff-comment">
									{if $tariff.info}
										{$tariff.info|nl2br}
									{else}По данному тарифному плану детальная информация отсутствует{/if}
								</div>
							</div>
						</div>
					</div>
					{if $tariff.id == $session->account.account_tariff.tariff.id}
						<div class="cell col-md-4">
							{if $tariff_menu}
								{foreach $tariff_menu.group as $m}
									{if $m.position < 1000}
									<div class="ui-link" style="width:190px;float: right;">
										<div class="ui-link-icon">
											<i class="fa {$m.icon}"></i>
										</div>
										<a class="ui-link-name" action_id="{$m.id}">{$m.name}</a>
									</div>
									{/if}
								{/foreach}
							{/if}
						</div>
					{else}
						<div class="cell col-md-4 cell-align-rtl-md">
                        	{if $tariff_change == 2}
                            	<button name="btn_main_menu" type="button" class="btn btn-secondary btn-wide">На Главную</button>
                            {else}
								{if $allow_tariff_change}
                                <button name="btn_tariff_change" type="button" class="btn" 
                                    action_id=".account.tariff_select.tariff_info.tariff_change">Перейти на тариф
                                </button>
								{/if}
                            {/if}
						</div>
					{/if}

				</div>
				<div class="row">
					<div class="cell col-lg-12">
					<br>
						<table class="table">
							<tbody>
								{if $tariff.id != $session->account.account_tariff.tariff.id}
								<tr>
									<td>
										Стоимость подключения тарифного плана
									</td>
									<td style="width:50%;text-align:right;font-size:1.5rem; line-height:1.5rem">
										{$tariff_transition_cost= 0}
										{if $tariff_transition}
											{$tariff_transition_cost= $tariff_transition.price_transition}
										{/if}
										{$tariff_transition_cost} {$currency[$tariff.currency].sign}
									</td>
								</tr>
								{/if}
								<tr>
									<td>
										Абонентская плата за расчетный период
									</td>
									<td style="width:50%;text-align:right;font-size:1.5rem; line-height:1.5rem">{$tariff.price_periodic|round:2} {$currency[$tariff.currency].sign}</td>
								</tr>
								<tr>
									<td>Расчетный период</td>
									<td style="text-align:right;font-size:1.5rem; line-height:1.5rem; white-space:nowrap">																
										{if $tariff.billing_scheme.billing_period_duration > 1}
											{$tariff.billing_scheme.billing_period_duration}
										{/if}
										{$tariff_billing_period}
									</td>
								</tr>
								{if $tariff.billing_scheme.charge_period_type}
								<tr>
									<td>Период списаний</td>
									<td style="text-align:right;font-size:1.5rem; line-height:1.5rem; white-space:nowrap">																
										{$tariff.billing_scheme.charge_period_duration}
										{$tariff_charge_period}										
									</td>
								</tr>
								{/if}
								<tr>
									<td>Порядок списания абонентской платы</td>
									<td style="text-align:right;">
										{if $tariff.billing_scheme.charge_period_type == 0}
											{if $tariff.billing_scheme.charge_method == 0}
											Списание абонентской платы выполняется в начале расчетного периода
											{else if $tariff.billing_scheme.charge_method == 1}
											Списание абонентской платы выполняется в конце расчетного периода
											{else if $tariff.billing_scheme.charge_method == 2}
											Резервирование суммы равной абонентской плате выполняется в начале расчетного периода, списание абонентской платы выполняется в конце расчетного периода
											{/if}
										{else}
											Списание абонентской платы выполняется в течение всего расчетного периода равными частями
										{/if}
									</td>
								</tr>
							</tbody>
							<tfoot>
								<tr></tr>
							</tfoot>
						</table>
						<br>
						<h2>Услуги включенные в тарифный план</h2>
							{call name=service_table auto_attach=1}
							
							{foreach $service_group	as $sg}
								{$in_group=0}
								{foreach $service as $s}
									{if $s.visibility != 0 && $s.visibility != 2}{continue}{/if}
									{if $s.service_group_id == $sg.id}{$in_group= 1}{/if}
								{/foreach}
								{if $in_group}
								<div style="font-size:1.5rem;line-height: 2rem;margin-top:4rem">{if $sg.tariff_service_name != ''}{$sg.tariff_service_name}{else}{$sg.name}{/if}</div>
								{call name=service_table service_group_id=$sg.id auto_attach=1}
								{/if}
							{/foreach}

						<br>
						<br>
						<h2>Услуги доступные для подключения</h2>
							{call name=service_table auto_attach=0}
							
							{foreach $service_group	as $sg}
								{$in_group=0}
								{foreach $service as $s}
									{if $s.visibility != 0 && $s.visibility != 2}{continue}{/if}
									{if $s.service_group_id == $sg.id}{$in_group= 1}{/if}
								{/foreach}
								{if $in_group}
								<div style="font-size:1.5rem;line-height: 2rem;margin-top:4rem">{if $sg.tariff_service_name != ''}{$sg.tariff_service_name}{else}{$sg.name}{/if}</div>
								{call name=service_table service_group_id=$sg.id auto_attach=0}
								{/if}
							{/foreach}
							
						<br>
					</div>
				</div>

				<div class="row">
					<div class="cell col-lg-12">
						{if $tariff.id == $session->account.account_tariff.tariff.id}
							{if $tariff_menu}
							<hr style="margin-bottom:30px;" />
							{foreach $tariff_menu.group as $m}
								{if $m.position < 1000}
									<div class="ui-link">
										<div class="ui-link-icon">
											<i class="fa {$m.icon}"></i>
										</div>
										<a class="ui-link-name" action_id="{$m.id}">{$m.name}</a>
									</div>
								{/if}
							{/foreach}
							{/if}
						{else}
							<hr style="margin-bottom:30px;" />
                        	{if $tariff_change == 2}
                            	<button name="btn_main_menu" type="button" class="btn btn-secondary btn-wide">На Главную</button>
                            {else}
								{if $allow_tariff_change}
                                <button name="btn_tariff_change" type="button" class="btn" 
                                    action_id=".account.tariff_select.tariff_info.tariff_change">Перейти на тариф
                                </button>
								{/if}
                            {/if}
						{/if}
					</div>
				</div>

			</div>
		</div>
	</div>
</form>

{/block}


{block name=script}
		<script src="/templates/bl_customer_portal/tariff_info.js"></script>
{/block}


