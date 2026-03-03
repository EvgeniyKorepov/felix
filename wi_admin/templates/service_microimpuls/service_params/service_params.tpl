<div name="service_microimpuls_service_params" ctl="service_microimpuls_service_params">


	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-section-header">Параметры услуги</div>
		</div>
	</div>

	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">

			<div class="form-group">
				<label class="col-xs-4 control-label">Тарифы</label>
				<div class="col-xs-8">
					<select name="service[service_params][tariff_id]" type="text" class="form-control">
						<option value="" >Только регистрация (без подключения тарифа)</option>
						{foreach $tariff as $t}
						{$selected= $t.id == $service_params.tariff_id}
						<option value="{$t.id}" {if $selected}selected{/if}
						>{$t.id}: {$t.name} - {literal}{{/literal}активация : {$t.activation_price} руб. / подписка : {$t.price} руб.{literal}}{/literal}</option>
						{/foreach}
					</select>
				</div>
			</div>
					
		</div>

	</div>
</div>
