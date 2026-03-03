<div name="service_wink_service_params" ctl="service_wink_service_params">


	<div class="row" style="margin-top:30px;">
		<div class="col-lg-6 col-md-8 col-sm-12">
			<div class="catalog-section-header">Параметры услуги</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Код тарифа</label>
				<div class="col-xs-8">
					<input name="service[service_params][wink_tariff_name]" class="form-control" value="{$service_params.wink_tariff_name|escape}">
				</div>
			</div>
		</div>
		<div class="col-lg-6 col-md-8 col-sm-12">
			<div class="catalog-section-header">&nbsp;</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Подключение к сервису</label>
				<div class="col-xs-8">
					<select name="service[service_params][wink_config_id]" class="form-control">
						{if $wink_config}
							{foreach $wink_config as $id => $mc}
								<option value="{$id}" {if $id == $service_params.wink_config_id}selected{/if}>{if $id == 0 && $mc.name == ''}Подключение "по умолчанию"{else}{$mc.name|escape}{/if}</option>
							{/foreach}
						{else}
							<option value="0">Подключение "по умолчанию"</option>
						{/if}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>