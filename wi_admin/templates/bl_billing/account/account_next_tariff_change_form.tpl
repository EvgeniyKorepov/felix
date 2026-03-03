{function name=tariff_tree}
	{foreach $tariff as $t}
	<option value="{$t.id}">{$t.name|escape}{if $t.comment} {literal}{{/literal}{$t.comment}{literal}}{/literal}{/if}</option>
	{/foreach}
	{foreach $group|@sortby:"name" as $g}
	{if !$g.hidden}
	<optgroup label="{$g.name|escape}">
		{call name=tariff_tree group=$g.tariff_group tariff=$g.tariff}
	</optgroup>
	{/if}
	{/foreach}
{/function}

{* формируем список тарифных планов подключенных у абонентов *}
{$tariff_account= []}
{$tariff_name= []}
{foreach $account as $a}
	{if !$tariff_account[$a.account_tariff.tariff_id]}
		{$tariff_account[$a.account_tariff.tariff_id]= []}
		{$tariff_name[$a.account_tariff.tariff_id]= $a.account_tariff.tariff.name}
	{/if}
	{$tariff_account[$a.account_tariff.tariff_id][]= $a.id-0}
{/foreach}

<div id="{$win_id}" class="window" ctl="account_next_tariff_change_form" >

	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Установка/смена следующего тарифа для выбранных абонентов
				</h4>
			</div>

			<div class="modal-body">
				<form name="fm_account_next_tariff_change">

					<div class="form-horizontal form-inner-lr">

						<div class="row">
							<div class="col-xs-12">
								<table class="table table-frame table-first-column">
									<thead>
									<tr>
										<td>Текущий тариф</td><td>Установить следующий тариф</td>
									</tr>
									</thead>
									<tbody>
											{foreach $tariff_name as $tariff_id => $name}
											<tr>
												<td>{$name|escape}</td>
												<td>
													<select name="account_tariff_change" class="form-control">
														<option value="">не изменять</option>
														<option disabled>──────────</option>
														<option value="0">Отменить смену тарифного плана</option>
														<option disabled>──────────</option>
														{call name=tariff_tree group=$tariff_group tariff=$tariff}
													</select>
													<input name="account_next_tariff" type="hidden"
													tariff_id= "{$tariff_id}"
													accounts="{$tariff_account[$tariff_id]|json_encode}">
												</td>
											</tr>
											{/foreach}
									</tbody>
								</table>
							</div>
						</div>

				</form>

			</div><!-- /.modal-body -->
		
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<div name="account_progress" style="display:none">Обработано <span name="account_done"></span> из <span name="account_total"></span> абонентов</div>
						</div>
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" disabled value="Изменить" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div><!-- /.modal-footer -->

		</div><!-- /.modal-content -->
	</div><!-- /.modal-dialog -->
</div>
