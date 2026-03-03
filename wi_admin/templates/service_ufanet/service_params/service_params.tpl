<div name="service_ufanet_service_params" ctl="service_ufanet_service_params">


	<div class="row" style="margin-top:30px;">
		<div class="col-lg-6 col-md-8 col-sm-12">
			<div class="catalog-section-header">Параметры услуги</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Подключение к сервису</label>
				<div class="col-xs-8">
					<select name="service[service_params][ufanet_config_id]" class="form-control">
						{if $ufanet_config}
							{foreach $ufanet_config as $id => $mc}
								<option value="{$id}" {if $id == $service_params.ufanet_config_id}selected{/if}>{if $id == 0 && $mc.name == ''}Подключение "по умолчанию"{else}{$mc.name|escape}{/if}</option>
							{/foreach}
						{else}
							<option value="0">Подключение "по умолчанию"</option>
						{/if}
					</select>
				</div>
			</div>
			
			<div class="form-group">
				<label class="col-xs-4 control-label"></label>
				<div class="col-xs-8" style="padding-right:0">
					<div class="checkbox">
						<input name="service[service_params][address_match_required]" type="hidden" value="0">
						<label><input name="service[service_params][address_match_required]" type="checkbox" value="1"
							{if $service_params.address_match_required}checked{/if}
							>Соответствие адреса дома обязательно</label>
					</div>
				</div>
			</div>			

		</div>
		<div class="col-lg-6 col-md-8 col-sm-12">
			
		</div>
	</div>
</div>