{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb()}
{/block}



{block name=page}
{include file="common/i18n/i18n.tpl"}
{include file='bl_customer_portal/i18n.tpl'}

{$service_menu= $session->get_menu()}

{call 	name=print_period_unit 
		unit=$tariff.billing_scheme.billing_period_unit 
		duration=$tariff.billing_scheme.billing_period_duration
		assign=tariff_billing_period}

{function name=service_table}
<table class="table">
	<thead>
		<tr>
			<th style="width:50%">Название</th>
			<th style="width:17.5%;" class="hidden-xs-down">Подключение</th>
			<th style="width:17.5%;" class="hidden-xs-down">Абонентская плата</th>
			<th style="width:15%;" class="hidden-xs-down"></th>
		</tr>
	</thead>
	<tbody>
		{foreach $service as $s}
			{if $s.visibility != 0 && $s.visibility != 2}{continue}{/if}

			{if $service_group_id}
				{if $s.service_group_id != $service_group_id}{continue}{/if}
			{else}
				{if $s.service_group.tariff_service_group && $s.service_group.tariff_service_group != 0}{continue}{/if}
			{/if}

		
			{$attached= 0}
			{foreach $account_service as $as}
				{if $s.id == $as.service.id}
					{assign var=attached value=$attached+1}
					{if $s.instance_limit == 1}
						{break}
					{/if}
				{/if}
			{/foreach}

			{if !$attached || $s.instance_limit == 0 || $s.instance_limit > $attached}

				{if $s.billing_scheme.billing_period_type}
					{call 	name=print_period_unit 
							unit=$s.billing_scheme.billing_period_unit 
							duration=$s.billing_scheme.billing_period_duration
							assign=billing_period}
				{/if}

				<tr>
					<td class="select-service-info">
						<div class="service-name">
							<a class="link"
							name="btn_service_ctl"
							action_id=".account.service.info"
							service_id="{$s.id}"
							>{$s.name}</a>
						</div>
						<div class="service-status-detached">
							{if !$attached}
							Услуга не подключена
							{else}
							Доступно дополнительных подключений:
								{$s.instance_limit - $attached}
							{/if}
						</div>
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
						<div class="service-periodic-price hidden-sm-up">
							<div>Абон. плата:</div>
							<span>
							<nobr>{$s.price_periodic|round:2} {$currency[$s.currency].sign}</nobr>
							{if $s.billing_scheme_id}
								<span style="padding:0 0">/</span>
								<span style="font-size:1rem;color:#4c4c4c;">
								<nobr>
								{if $s.billing_scheme.billing_period_type}
									{if $s.billing_scheme.billing_period_duration > 1}
										{$s.billing_scheme.billing_period_duration}
									{/if}
									{$billing_period}
								{else} {* расчетный период услуги расчетному периоду тарифного плана*}
									{if $tariff.billing_scheme.billing_period_duration > 1}
										{$tariff.billing_scheme.billing_period_duration}
									{/if}
									{$tariff_billing_period}
								{/if}
								</nobr>
								</span>
							{/if}
							</span>
						</div>
						<div class="service-attach-price hidden-sm-up">
							<div>Подключение:</div>
							<span>
								<nobr>{$s.price_attach|round:2} {$currency[$s.currency].sign}</nobr>
							</span>
						</div>
						<div class="service-attach hidden-sm-up">
							<button name="btn_service_ctl" type="button" class="btn btn-primary" 
							action_id=".account.service.attach" service_id="{$s.id}" style="width: 9rem;padding:10px 0;"
							{if !($s.permissions & 1)}disabled{/if}
							>
							Подключить
							</button>
						</div>
					</td>
					<td style="font-size:1.5rem; line-height:1.5rem; vertical-align:middle"
					class="hidden-xs-down"
					>
						<nobr>{$s.price_attach|round:2} {$currency[$s.currency].sign}</nobr>
					</td>
					<td style="font-size:1.5rem; line-height:1.5rem; vertical-align:middle"
					class="hidden-xs-down"
					>
						<nobr>{$s.price_periodic|round:2} {$currency[$s.currency].sign}</nobr>
						{if $s.billing_scheme_id}
							<span style="padding:0 0">/</span>
							<span style="font-size:1rem;color:#4c4c4c;">
							<nobr>
							{if $s.billing_scheme.billing_period_type}
								{if $s.billing_scheme.billing_period_duration > 1}
									{$s.billing_scheme.billing_period_duration}
								{/if}
								{$billing_period}
							{else} {* расчетный период услуги расчетному периоду тарифного плана*}

								{if $tariff.billing_scheme.billing_period_duration > 1}
									{$tariff.billing_scheme.billing_period_duration}
								{/if}
								{$tariff_billing_period}
							{/if}
							</nobr>
							</span>
						{/if}
					</td>
					<td style="text-align:right;vertical-align:middle"
					class="hidden-xs-down"
					>
						<button name="btn_service_ctl" type="button" class="btn btn-primary" 
						action_id=".account.service.attach" service_id="{$s.id}" style="width: 9rem;padding:10px 0;"
						{if !($s.permissions & 1)}disabled{/if}
						>
						Подключить
						</button>
					</td>
				</tr>
			{/if}

		{/foreach}
	</tbody>
</table>
{/function}

<form name="fm_service_select" action="" method="post">
	<input type="hidden" name="action_id" value="" >
	<input type="hidden" name="service_id" value="" >
	<input type="hidden" name="account_service_id" value="" >

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>Опции и услуги</h1>
			</div>
			{if $service_attach || $service_detach}
			<div class="success_form">
				<h2>Операция успешно завершена</h2>
				{if $service_attach}
				Услуга &laquo;{$attached_service.name}&raquo; была успешно подключена.
				{/if}
				{if $service_detach}
				Услуга &laquo;{$detached_service.name}&raquo; была успешно отключена.
				{/if}
			</div>
			{/if}
			<div class="form">
				<div class="row">
					<div class="cell col-lg-12">
						<h2>Подключенные услуги</h2>
						<table class="table">
							<thead>
								<tr>
									<th style="width:67.5%;">Название</th>
									<th style="width:17.5%;" class="hidden-xs-down">Абонентская плата</th>
									<th style="width:15%;" class="hidden-xs-down"></th>
								</tr>
							</thead>
							<tbody>
								{foreach $account_service as $as}
									{$s= $as.service}
									
									{if $s.visibility != 0 && $s.visibility != 1}{continue}{/if}

									{if $s.billing_scheme.billing_period_type}
										{call 	name=print_period_unit 
												unit=$s.billing_scheme.billing_period_unit 
												duration=$s.billing_scheme.billing_period_duration
												assign=billing_period}
									{/if}

									<tr>
										<td class="select-service-info">
											<div class="service-name">
												<a class="link"
												name="btn_service_ctl"
												action_id=".account.service.info"
												service_id="{$s.id}"
												account_service_id="{$as.id}"
												>{$s.name}</a>
											</div>
											<div class="service-status-attached">
												<i class="check-mark-green"></i> Услуга подключена
												{$as.date_attach|date_format:$i18n.date_format.date}
												&nbsp;в&nbsp;
												{$as.date_attach|date_format:$i18n.date_format.time}
											</div>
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
														{$s.info|substr:($br)|nl2br}
													</span>
													<span class="object-info-less">
														свернуть
													</span>
												{else}
													{$s.info}
												{/if}											
											</div>
											<div class="service-periodic-price hidden-sm-up">
												<div>Абон. плата:</div>
												<span>
												<nobr>{$s.price_periodic|round:2} {$currency[$s.currency].sign}</nobr>
												{if $s.billing_scheme_id}
													<span style="padding:0 0">/</span>
													<span style="font-size:1rem;color:#4c4c4c;">
													<nobr>
                                                    {if $s.billing_scheme.billing_period_type}
                                                        {if $s.billing_scheme.billing_period_duration > 1}
                                                            {$s.billing_scheme.billing_period_duration}
                                                        {/if}
                                                        {$billing_period}
                                                    {else} {* расчетный период услуги расчетному периоду тарифного плана*}
                                                        {if $tariff.billing_scheme.billing_period_duration > 1}
                                                            {$tariff.billing_scheme.billing_period_duration}
                                                        {/if}
                                                        {$tariff_billing_period}
                                                    {/if}
													</nobr>
													</span>
												{/if}
												</span>
											</div>
											<div class="service-detach hidden-sm-up">
												{if ($s.permissions & 2)}
												<button name="btn_service_ctl" type="button" class="btn" 
												action_id=".account.service.detach" account_service_id="{$as.id}" service_id="{$s.id}"
												style="width: 9rem; padding:10px 0;"
												
												>
												Отключить
												</button>
												{/if}
											</div>
										</td>
										<td style="font-size:1.5rem; line-height:1.5rem;vertical-align:middle"
										class="hidden-xs-down"
										>
											<nobr>{$s.price_periodic|round:2} {$currency[$s.currency].sign}</nobr>
											{if $s.billing_scheme_id}
												<span style="padding:0 0">/</span>
												<span style="font-size:1rem;color:#4c4c4c;">
												<nobr>
                                                {if $s.billing_scheme.billing_period_type}
                                                    {if $s.billing_scheme.billing_period_duration > 1}
                                                        {$s.billing_scheme.billing_period_duration}
                                                    {/if}
                                                    {$billing_period}
                                                {else} {* расчетный период услуги расчетному периоду тарифного плана*}
                                                    {if $tariff.billing_scheme.billing_period_duration > 1}
                                                        {$tariff.billing_scheme.billing_period_duration}
                                                    {/if}
                                                    {$tariff_billing_period}
                                                {/if}
												</nobr>
												</span>
											{/if}
										</td>
										<td style="text-align:right;vertical-align:middle"
										class="hidden-xs-down"
										>
											<button name="btn_service_ctl" type="button" class="btn" 
											action_id=".account.service.detach" account_service_id="{$as.id}" service_id="{$s.id}"
											style="width: 9rem; padding:10px 0;"
											{if !($s.permissions & 2)}disabled{/if}
											>
											Отключить
											</button>
										</td>
									</tr>

								{/foreach}
							</tbody>
						</table>
						<br>
						<br>
						{if $account_discount}
						<h2>Подключенные скидки</h2>
						<table class="table">
							<thead>
								<tr>
									<th style="width:67.5%;">Название</th>
									<th style="width:17.5%;" class="hidden-xs-down"></th>
									<th style="width:15%;" class="hidden-xs-down"></th>
								</tr>
							</thead>
							<tbody>
								{foreach $account_discount as $ad}
									{$d= $ad.discount}
									
									<tr>
										<td class="select-discount-info" colspan="3">
											<div class="discount-name">
												<a class="link"
												name="btn_discount_ctl"
												action_id=".account.discount.info"
												discount_id="{$d.id}"
												account_discount_id="{$ad.id}"
												>{$d.name}</a>
											</div>
											<div class="discount-status-attached">
												<i class="check-mark-green"></i> Период действия скидки: 
													{if $ad.date_detach}
														{$ad.date_attach|date_format:$i18n.date_format.date}
														&nbsp;&ndash;&nbsp;
														{$ad.date_detach|date_format:$i18n.date_format.date}
													{else}
														с&nbsp;{$ad.date_attach|date_format:$i18n.date_format.date}
													{/if}
											</div>
											<div class="discount-info">
												{assign var="br" value=$d.info|strpos:"\n"}
												{if $br}
													{$d.info|substr:0:$br}
													<span class="object-info-min">
														...
													</span>
													<span class="object-info-more">
														ещё
													</span>
													<span class="object-info-extra">
														{$d.info|substr:($br)|nl2br}
													</span>
													<span class="object-info-less">
														свернуть
													</span>
												{else}
													{$d.info}
												{/if}											
											</div>
										</td>
									</tr>

								{/foreach}
							</tbody>
						</table>
						<br>
						<br>
						{/if}
						<h2>Услуги доступные для подключения</h2>
							{call name=service_table}
							
							{foreach $service_group	as $sg}
								{$in_group=0}
								{foreach $service as $s}
									{if $s.service_group_id == $sg.id}{$in_group= 1}{/if}
								{/foreach}
								{if $in_group}
								<div style="font-size:1.5rem;line-height: 2rem;margin-top:4rem">{if $sg.tariff_service_name != ''}{$sg.tariff_service_name}{else}{$sg.name}{/if}</div>{call name=service_table service_group_id=$sg.id}{/if}
							{/foreach}

					</div>
				</div>
			</div>

		</div>
	</div>
</form>

{/block}



{block name=script}
		<script src="/templates/bl_customer_portal/service_select.js"></script>
{/block}

