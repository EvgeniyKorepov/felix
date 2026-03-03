<div name="service_tvip_service_params" ctl="service_tvip_service_params">


	<div class="row" style="margin-top:30px;">
		<div class="col-lg-6 col-md-8 col-sm-12">
			<div class="catalog-section-header">Параметры услуги</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Тариф(ы)</label>
				<div class="col-xs-8">
					{$tvip_config_id=0}
					{if $tvip_config}
						{if $service_params.tvip_config_id!=''}
							{$tvip_config_id=$service_params.tvip_config_id}
						{else}
							{foreach $tvip_config as $id => $mc}
								{$tvip_config_id=$id}
								{break}
							{/foreach}
						{/if}
					{/if}
					<select name="service[service_params][tvip_tariff_id]" class="form-control">
						{foreach $tariff as $t}
						{$selected= $t.id == $service_params.tvip_tariff_id}
						<option value="{$t.id}" {if $selected}selected{/if}
							tvip_config_id={$t.tvip_config_id}
							{if $t.tvip_config_id != $tvip_config_id}style="display:none"{/if}
						>{$t.id}: {$t.name}{if $t.enabled == 0}  - (архивный){/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
		<div class="col-lg-6 col-md-8 col-sm-12">
			<div class="catalog-section-header">&nbsp;</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Подключение к сервису</label>
				<div class="col-xs-8">
					<select name="service[service_params][tvip_config_id]" class="form-control">
						{if $tvip_config}
							{foreach $tvip_config as $id => $mc}
								<option value="{$id}" {if $id == $service_params.tvip_config_id}selected{/if}>{if $id == 0 && $mc.name == ''}Подключение "по умолчанию"{else}{$mc.name|escape}{/if}</option>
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