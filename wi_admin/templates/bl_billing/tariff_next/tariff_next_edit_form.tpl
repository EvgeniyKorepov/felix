
{$next_tariff_id= 0}
{if $next_method == 1}
	{$next_tariff_id= $tariff.next_tariff_id}
{else if $next_method == 2}
	{$next_tariff_id= $tariff.on_block_tariff_id}
{/if}

{function name=tariff_tree}
	{foreach $tariff as $t}
	<option value="{$t.id}" {if $t.id == $next_tariff_id}selected{/if}>{$t.name|escape}</option>
	{/foreach}
	{foreach $group|@sortby:"name" as $g}
	{if !$g.hidden}
	<optgroup label="{$g.name|escape}">
		{call name=tariff_tree group=$g.tariff_group tariff=$g.tariff}
	</optgroup>
	{/if}
	{/foreach}
{/function}

<div class="window" ctl="tariff_next_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_tariff_next">
				<input name="tariff[id]" type="hidden" value="{$tariff.id}" />
				<input name="tariff[old_next_method]" type="hidden" value="{$next_method}" />
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					{if $next_method}
					Редактирование условия автоматической смены тарифного плана
					{else}
					Добавление условия автоматической смены тарифного плана
					{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-xs-5 control-label">Следующий тарифный план</label>
								<div class="col-xs-7">
									<select name="tariff[next_tariff_id]" class="form-control">
										<option value="0"></option>
										{call name=tariff_tree group=$tariff_tree.tariff_group tariff=$tariff_tree.tariff}
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-5 control-label">Условие смены тарифа</label>
								<div class="col-xs-7">
									<select name="tariff[next_method]" class="form-control">
										<option value="0"></option>
										<option value="1" {if $next_method == 1}selected{/if}>Через N расчетных периодов</option>
										<option value="2" {if $next_method == 2}selected{/if}>При фин. блокировке</option>
									</select>
								</div>
							</div>
							<div name="next_in_period" class="form-group" {if $next_method != 1}style="display: none;"{/if}>
								<label class="col-xs-5 control-label">N расчетных периодов</label>
								<div class="col-xs-2">
									<input name="tariff[next_in_period]" type="text" class="form-control" {if $next_method != 1}disabled{/if} 
									value="{$tariff.next_in_period}" validate="integer,positive,non-empty" >
								</div>
								<label class="col-xs-5 control-label" style=" text-align: left">
									после подключения тарифа
								</label>
							</div>

						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
							<div class="pull-right panel-std-btn">
								<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
								<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
							</div>
						</div>
					</div>
				</div>	<!-- /modal-footer -->
	
			</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
