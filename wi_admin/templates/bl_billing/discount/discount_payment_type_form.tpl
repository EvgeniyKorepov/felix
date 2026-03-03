{function name=tariff_tree}
	{foreach $tariff as $t}
	{$disabled=0}
	{if $tariff_transition.from_tariff_id == $t.id}{$disabled=1}{/if}
	<option value="{$t.id}" {if $disabled}disabled{/if} {if $discount_payment_type.tariff_id == $t.id}selected{/if}>{$t.name|escape}{if $t.comment} {literal}{{/literal}{$t.comment}{literal}}{/literal}{/if}</option>
	{/foreach}
	{foreach $group|@sortby:"name" as $g}
	{if !$g.hidden}
	<optgroup label="{$g.name|escape}">
		{call name=tariff_tree group=$g.tariff_group tariff=$g.tariff}
	</optgroup>
	{/if}
	{/foreach}
{/function}

{function name=service_tree}
	{foreach $service as $s}
	<option service_class_id="{$s.service_class_id}" value="{$s.id}"
			{if $discount_payment_type.service_id == $s.id}selected{/if}
			>{$s.name}{if $s.comment} {literal}{{/literal}{$s.comment}{literal}}{/literal}{/if}</option>
	{/foreach}
	{foreach $group|@sortby:"name" as $g}
	{if !$g.hidden}
	<optgroup label="{$g.name|escape}">
		{call name=service_tree group=$g.service_group service=$g.service}
	</optgroup>
	{/if}
	{/foreach}
{/function}


<div class="window" ctl="discount_payment_type_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_discount_payment_type">
				<input name="discount_payment_type[id]" type="hidden" value="{$discount_payment_type.id}" />
				<input name="discount_payment_type[discount_id]" type="hidden" value="{$discount_payment_type.discount_id}" />
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					{if $discount_payment_type.id}
					Редактирование типа платежа
					{else}
					Добавление типа платежа
					{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-xs-5 control-label">Тип платежа</label>
								<div class="col-xs-7">
									<select name="discount_payment_type[payment_type_id]" type="text" class="form-control" >
										<option value="0">любой</option>
										{for $virtual_money= 0 to 1}												
											{if !$virtual_money}<optgroup label="Реальные">
											{else}<optgroup label="Виртуальные">
											{/if}
											{foreach $payment_type as $pt}
											{if $pt.virtual_money == $virtual_money && $pt.oper == -1}
											<option value="{$pt.id}"
													{if $discount_payment_type.payment_type_id == $pt.id}selected{/if}
													>{$pt.name}</option>
											{/if}
											{/foreach}
											</optgroup>
										{/for}
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-5 control-label">Тарифный план</label>
								<div class="col-xs-7">
									<select name="discount_payment_type[tariff_id]" class="form-control">
										<option value="0">любой</option>
										{call name=tariff_tree group=$tariff_group tariff=$tariff}
									</select>
								</div>
							</div>
							<div class="form-group collapse-form-data">
								<label class="col-xs-5 control-label">Дополнительная услуга</label>
								<div class="col-xs-7">
									<select name="discount_payment_type[service_id]" class="form-control">
										<option value="">любая</option>
										{call name=service_tree group=$service_group service=$service}
									</select>
								</div>
							</div>

						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
							<div class="pull-left">
								<input {if $discount_payment_type.id != 0}name="btn_delete"{/if} type="button" confirm="Вы действительно хотите удалить данный тип платежа ?" class="btn btn-link btn-delete {if $discount_payment_type.id == 0}disabled{/if}" value="Удалить" 
									   
								/>
							</div>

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
