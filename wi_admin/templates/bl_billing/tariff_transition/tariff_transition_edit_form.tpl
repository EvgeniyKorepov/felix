{function name=tariff_tree}
	{foreach $tariff as $t}
	{$disabled=0}
	{if $tariff_transition.from_tariff_id == $t.id}{$disabled=1}{/if}
	<option value="{$t.id}" {if $disabled}disabled{/if} {if $tariff_transition.to_tariff_id == $t.id}selected{/if}>{$t.name|escape}{if $t.comment} {literal}{{/literal}{$t.comment}{literal}}{/literal}{/if}</option>
	{/foreach}
	{foreach $group|@sortby:"name" as $g}
	{if !$g.hidden}
	<optgroup label="{$g.name|escape}">
		{call name=tariff_tree group=$g.tariff_group tariff=$g.tariff}
	</optgroup>
	{/if}
	{/foreach}
{/function}


<div class="window" ctl="tariff_transition_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_tariff_transition">
				<input name="tariff_transition[from_tariff_id]" type="hidden" value="{$tariff_transition.from_tariff_id}" />
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					{if $tariff_transition.to_tariff_id}
					Редактирование стоимости смены тарифного плана
					{else}
					Добавление стоимости смены тарифного плана
					{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-xs-5 control-label">Следующий тарифный план</label>
								<div class="col-xs-7">
									<select name="tariff_transition[to_tariff_id]" class="form-control">
										{call name=tariff_tree group=$tariff_group tariff=$tariff}
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-5 control-label">Размер списания</label>
								<div class="col-xs-7">
									<input name="tariff_transition[price_transition]" type="text" class="form-control" value="{$tariff_transition.price_transition}"
									validate="non-negative"
									placeholder="0"
									>
								</div>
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
