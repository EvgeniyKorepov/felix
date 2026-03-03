{include file='common/i18n/i18n.tpl'}

<div id="{$win_id}" class="window" ctl="account_tariff_change_form" >

	<div class="modal-dialog modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Смена тарифного плана
				</h4>
			</div>

			<div class="modal-body">
				<form name="fm_account_tariff_change">

					<div class="form-horizontal form-inner">
	
						<input name="account_id" type="hidden" value="{$account_id}" />
	
						<div class="row">
							<div class="col-md-6 col-sm-12">
								<div class="form-group">
									<label class="col-xs-5 control-label">Порядок смены тарифного плана</label>
									<div class="col-xs-7">
										{if $tariff_change_mode == ''}{$tariff_change_mode= $account_tariff_change_form.tariff_change_mode}{/if}
										<select name="tariff_change_mode" class="form-control">
											<option value="change_later" {if $tariff_change_mode != 'change_now'}selected{/if}>
											В начале следующего расчетного периода
											</option>
											<option value="change_now" {if $tariff_change_mode == 'change_now'}selected{/if}>
											Сейчас
											</option>
										</select>
									</div>
								</div>
							</div>
						</div>
					</div>	
	
					<ul name="tariff_select_tablist" class="nav nav-tabs">
						<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_pricelist_tariff]">Тарифы доступные абоненту</a></li>
						<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_all_tariff]">Все тарифные планы</a></li>
					</ul>
					
					<div class="tab-content">
						<div class="tab-pane" name="tab_pricelist_tariff">
							<div class="form-horizontal form-inner-lrt" style="max-height:40vh; overflow-y:scroll;margin-top:15px;">
	
								<div class="row">
									<div class="col-xs-12">
										<table class="table table-frame table-hover">
											<thead>
											<tr>
												<td style="width:0px"></td>
												<td>Название</td>
												<td style="width:200px">Стоимость перехода</td>
												<td style="width:200px">Периодическое списание</td>
												<td style="width:160px">Расчетный период</td>
												<td style="width:0px"></td>
											</tr>
											</thead>
										
											{foreach $pricelist_tariff as $pt}
												{$tariff_transition_cost= 0}
												{foreach $tariff_transition as $tt}
													{if $tt.to_tariff_id == $pt.tariff_id}
														{$tariff_transition_cost= $tt.price_transition}
													{/if}
												{/foreach}
											<tr>
												<td><input name="tariff_id" type="radio" value="{$pt.tariff_id}" style="margin:0 5px;" 
													{if $pt.tariff_id == $account.account_tariff.tariff_id }disabled{/if} 
													{if $tariff_change_mode != 'change_now'}
														{if $pt.tariff_id == $account.account_tariff.next_tariff.id }checked{/if} 
													{/if}
													/>
												</td>
												<td>{$pt.tariff.name} <i class="comment">{$pt.tariff.comment}</i></td>
												<td>{$tariff_transition_cost} {$currency[$pt.tariff.currency].short_name}</td>
												<td>{$pt.tariff.price_periodic} {$currency[$pt.tariff.currency].short_name}</td>
												<td>										
												{$pt.tariff.billing_scheme.billing_period_duration}
												{call 	name=print_period_unit 
														unit=$pt.tariff.billing_scheme.billing_period_unit 
														duration=$pt.tariff.billing_scheme.billing_period_duration
												}
												</td>
												<td>
													<a name="tariff_info" tariff_id="{$pt.tariff_id}"><i class="fa fa-info-circle" style="margin-left:8px;"></i></a>
												</td>
											</tr>
											{/foreach}
										</table>
									</div>
								</div>
							</div>
						</div>
						
						<div class="tab-pane form-inner" name="tab_all_tariff" style="min-height:40vh;margin-top:15px">

						{function name=tariff_tree}
							{if $group}
							<ul>
								{foreach $group|@sortby:"name" as $g}
								{if !$g.hidden}
								<li id="tariff_group_id-{$g.id}" data-tariff_group_id="{$g.id}" class="folder">
									{$g.name|escape}{if $g.comment} <i>{$g.comment}</i>{/if}
									{call name=tariff_tree group=$g.tariff_group}
								</li>
								{/if}
								{/foreach}
							</ul>
							{/if}

						{/function}
								
							<div class="form-horizontal scrollable" style="margin-left: -30px;">

								<div class="form-group">
									<div name="tree">
										<ul id="treeData" style="display:none;">
											<li id="root-0" class="folder" data-tariff_group_id="0">Тарифы
											{call name=tariff_tree group=$tariff_group}
											</li>
										</ul>
									</div>
								</div>

							</div>

							<!-- splitter will be here -->

							<div name="edit_page_container" class="scrollable" style="margin-top: -30px;">
							</div>			

						</div>
					
					</div>
	
					<div class="form-horizontal form-inner-lr" style="margin-top:15px;border-top: 1px solid #ccc;padding-top: 15px;">
						<div class="row">
							<div class="col-xs-12" style="margin-left: 5px;">
							{if $tariff_change_mode == 'change_now'}
								<div class="checkbox">
								<label>
									<input name="options[remove_financial_block]" type="checkbox" value="1">
									Снять финансовую блокировку перед подключением тарифного плана
								</label>
								</div>
								<div class="checkbox">
								<label>
									<input name="options[ignore_money_shortage]" type="checkbox" value="1">
									Разрешить подключение тарифа с &quot;уходом в минус&quot; больше чем кредит лицевого счета
								</label>
								</div>
								<div class="checkbox">
								<label>
									<input name="options[no_charge]" type="checkbox" value="1">
									Подключить тариф без списания денежных средств
								</label>
								</div>
							{else}
								<div class="radio">
								<label>
									<input name="tariff_id" type="radio" value="0" {if $account.account_tariff.next_tariff.id == 0}checked{/if} >
									Не изменять тарифный план
								</label>
								</div>
							{/if}
							</div>
						</div>
					</div>

				</form>

			</div><!-- /.modal-body -->
		
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" disabled value="ОК" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div><!-- /.modal-footer -->

		</div><!-- /.modal-content -->
	</div><!-- /.modal-dialog -->
</div>
