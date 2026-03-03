{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb()}
{/block}


{block name=page}
{include file="common/i18n/i18n.tpl"}

{assign var=payment_history value=$session->get_menu()}

<form name="fm_payment" action="" method="post">
	<input type="hidden" name="action_id" value="" >

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>{$payment_history.name}</h1>
			</div>

			<ul class="nav nav-tabs">
				<li class="nav-item">
					<a class="nav-link active" data-toggle="tab"  href="#pay_in_history_pane">Пополнения счёта</a>
				</li>
				<li class="nav-item">
					<a class="nav-link" data-toggle="tab"  href="#pay_out_history_pane">Списания</a>
				</li>
				{if $menu_settings.payment_history_show_receipt}
				<li class="nav-item">
					<a class="nav-link" data-toggle="tab"  href="#receipt_history_pane">Чеки</a>
				</li>
				{/if}
			</ul>
			<div class="tab-content">
				<div class="tab-pane active form" id="pay_in_history_pane">
					<h2>Последние пополнения счёта</h2>
					<table class="table table-hover payment_history">
						<thead>
							<tr>
								<th style="width:25%;">Дата пополнения</th>
								<th style="width:75%;">Способ платежа</th>
								<th style="width:1%; text-align:right">Сумма</th>
								<th class="td-space"></th>
							</tr>
						</thead>
						<tbody>
							{counter start=0 skip=1 assign="count"}
							{foreach $payment as $p}
							{if $p.oper == 1}
								<tr>
									<td>{call name=date_literal date=$p.date_add} &nbsp;в&nbsp; {$p.date_add|date_format:$i18n.date_format.time}</td>
									<td>
										{$p.payment_type.name}
										{if $p.receipt}
										{foreach $p.receipt as $r}
										<a href="{$r.data.ofd_receipt_url}" target="_blank" class="link" style="float:right"><i class="fa fa-file" style="margin: 0 10px;font-size: 1.2em;"></i><span class="hidden-xs-down">Открыть чек</span></a>{/foreach}{/if}
									</td>
									<td class="sum">{$p.sum|round:2} {$currency[$p.personal_account.currency].sign}</td>
									<td class="td-space"></td>
								</tr>
								{counter}
								{if $count >= 10}{break}{/if}
							{/if}
							{/foreach}
						</tbody>
						<tfoot>
							<tr></tr>
						</tfoot>
					</table>
					<div style="height:4rem"></div>
				</div>
	
				<div class="tab-pane form" id="pay_out_history_pane">
					<h2>Последние списания</h2>
					<table class="table table-hover payment_history">
						<thead>
							<tr>
								<th style="width:25%;">Дата списания</th>
								<th style="width:60%;">Назначение платежа</th>
								<th style="width:15%; text-align:right">Сумма</th>
								<th class="td-space"></th>
							</tr>
						</thead>
						<tbody>
							{counter start=0 skip=1 assign="count"}
							{foreach $payment as $p}
							{if $p.oper == -1}
								<tr>
									<td>{call name=date_literal date=$p.date_add} &nbsp;в&nbsp; {$p.date_add|date_format:$i18n.date_format.time}</td>
		
									<td>
										<div onclick="" class="payment-extra-info-link" style="width:100%; display:table;">
											<div style="display:table-cell;width:95%">
												<span>
												{$p.payment_type.name}
												{if $p.service.id} &laquo;{$p.service.name}&raquo;
												{else}
													{if $p.tariff.id}
														&laquo;{$p.tariff.name}&raquo;
													{/if}
												{/if}
												</span>
												{if $p.comment}
													<i class="comment">{$p.comment}</i>
												{/if}
											</div>
											<div style="display:table-cell; vertical-align:middle;">
											<i class="fa fa-angle-down"></i>
											<i class="fa fa-angle-up"></i>
											</div>
										</div>
											<div class="payment-extra-info" style="margin-left:-85px;margin-right:-100px;margin-top:20px;" >
											{if $p.tariff.id}
												<div><span>Тариф:</span> {$p.tariff.name}</div>
											{/if}
											{if $p.service.id}
												<div><span>Услуга:</span> {$p.service.name}</div>
											{/if}
											{if $p.billing_period.id}
												<div><span>Расчетный период:</span>
												{$p.billing_period.date_open|date_format:$i18n.date_format.date}
													<sup>{$p.billing_period.date_open|date_format:$i18n.date_format.time}</sup>
												&nbsp;&ndash;&nbsp;
												{if $p.billing_period.status}
													{$p.billing_period.date_finish|date_format:$i18n.date_format.date}
														<sup>{$p.billing_period.date_finish|date_format:$i18n.date_format.time}</sup>
												{else}
													{$p.billing_period.date_close|date_format:$i18n.date_format.date}
														<sup>{$p.billing_period.date_close|date_format:$i18n.date_format.time}</sup>
												{/if}
												{if $p.billing_period.delta}
														<nobr>
													{$d=$p.billing_period.delta}
													&nbsp;&nbsp;( {if $d < 0}{$d=-$d}сокращен на{else}продлен на{/if}&nbsp;
													{assign var=duration value=(($d/86400)|round:0)}
													{if $duration}
														{$duration} {$tools->get_number_ending({$duration},array('день','дня','дней'))}
													{else}
														{assign var=duration value=(($d/3600)|round:0)}
														{if $duration}
															{$duration} {$tools->get_number_ending({$duration},array('час','часа','часов'))}
														{else}
															{assign var=duration value=(($d/60)|round:0)}
															{if $duration}
																{$duration} {$tools->get_number_ending({$duration},array('минута','минуты','минут'))}
															{else}
																меньше минуты
															{/if}
														{/if}
													{/if})</nobr>
												{/if}
												{if $p.billing_period.comment}
													<i class="comment">{$p.billing_period.comment}</i>
												{/if}
												</div>
											{/if}
												{$account= $p.account}
												<div><span>Учетная запись:</span>
												{if $account.name}{$account.name}{else}{$account_type[$account.account_type].name}{/if}
												</div>
												{if $p.discount_status == 1}
													<div><span>Скидка:</span> {$p.discount_sum|round:2} {$currency[$p.personal_account.currency].short_name}
													</div>
												{/if}
											</div>
									</td>
									<td class="sum">{$p.sum|round:2} {$currency[$p.personal_account.currency].sign}</td>
									<td class="td-space">{*if $p.discount_status == 1}<i class="fa fa-tags"></i>{/if*}</td>
								</tr>
								{counter}
								{if $count >= 10}{break}{/if}
							{/if}
							{/foreach}
						</tbody>
						<tfoot>
							<tr></tr>
						</tfoot>
					</table>
					<div style="height:4rem"></div>
				</div>
				
				<div class="tab-pane form" id="receipt_history_pane">
					<h2>Последние чеки</h2>
					
					<table class="table table-hover payment_history">
						<thead>
							<tr>
								<th style="width:25%;">Время формирования чека</th>
								<th style="width:15%;">Тип чека</th>
								<th style="width:10%;" class="hidden-md-down">ФН</th>
								<th style="width:10%;" class="hidden-md-down">ФД</th>
								<th style="width:10%;" class="hidden-md-down">ФП</th>
								<th style="width:25%;"></th>
								<th style="width:10%; text-align:right">Сумма</th>
								<th class="td-space"></th>
							</tr>
						</thead>
						<tbody>
							{counter start=0 skip=1 assign="count"}
							{foreach $receipt as $r}
								<tr>
									<td>{$r.data.receipt_datetime|replace:'T':'&nbsp;&nbsp;'}</td>
									<td>{$receipt_type[$r.receipt_type].name}</td>
									<td class="hidden-md-down">{$r.data.fn_number}</td>
									<td class="hidden-md-down">{$r.data.fiscal_document_number}</td>
									<td class="hidden-md-down">{$r.data.fiscal_document_attribute}</td>
									<td>{if $r.data.ofd_receipt_url}<a href="{$r.data.ofd_receipt_url}" target="_blank" class="link" style="float:right"><i class="fa fa-file" style="margin: 0 10px;font-size: 1.2em;"></i><span class="hidden-xs-down">Открыть чек</span></a>{/if}</td>
									<td class="sum">{$r.sum|round:2} {$currency[$personal_account.currency].sign}</td>
									<td class="td-space"></td>
								</tr>
								{counter}
								{if $count >= 10}{break}{/if}
							{/foreach}
						</tbody>
						<tfoot>
							<tr></tr>
						</tfoot>
					</table>
					<div style="height:4rem"></div>
					
				</div>

				
			</div>


		</div>
	</div>

</form>	



{/block}




{block name=script}
		<script src="/templates/bl_customer_portal/payment_history.js"></script>
{/block}


