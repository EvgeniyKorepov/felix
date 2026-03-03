{if !$service_params}{$service_params=[]}{/if}
{if !$iptvportal_config}{$iptvportal_config=[]}{/if}
{if !$package}{$package=[]}{/if}

<div name="service_iptvportal_service_params" ctl="service_iptvportal_service_params">


	<div class="row" style="margin-top:30px;">
		<div class="col-lg-6 col-md-8 col-sm-12">
			<div class="catalog-section-header">Параметры услуги</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Пакет каналов</label>
				<div class="col-xs-8">
					<select name="service_package_id" multiple="multiple" class="form-control" style="display:none">
						{foreach $package as $p}
							{if $service_params.package_id}
								{$selected= in_array($p.id, $service_params.package_id) && $p.iptvportal_config_id|intval == $service_params.iptvportal_config_id|intval}
							{/if}
							{if !$p.deleted || $selected}
							<option iptvportal_config_id="{$p.iptvportal_config_id}" value="{$p.id}" {if $selected}selected{/if}>{$p.id}: {$p.name}</option>
							{/if}
						{/foreach}
					</select>
					
					
					<select name="service[service_params][package_id][]" multiple="multiple" class="form-control">
					</select>
				</div>
			</div>
			
			<div class="form-group">
				<label class="col-xs-4 control-label">Системный профиль</label>
				<div class="col-xs-8">
					<select name="service[service_params][sprofile_id]" class="form-control">
						<option value="" {if $service_params.sprofile_id == ''}selected{/if}>не задан</option>
						{foreach $sprofile as $sp}
							<option iptvportal_config_id="{$sp.iptvportal_config_id}" value="{$sp.id}" {if $service_params.sprofile_id == $sp.id}selected{/if}>{$sp.name|escape}</option>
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
					<select name="service[service_params][iptvportal_config_id]" class="form-control">
						{if $iptvportal_config}
							{foreach $iptvportal_config as $id => $mc}
								<option value="{$id}" {if $id == $service_params.iptvportal_config_id}selected{/if}>{if $id == 0 && $mc.name == ''}Подключение "по умолчанию"{else}{$mc.name|escape}{/if}</option>
							{/foreach}
						{else}
							<option value="0">Подключение "по умолчанию"</option>
						{/if}
					</select>
				</div>
			</div>
			
			<div class="form-group">
				<label class="col-xs-4 control-label">Макс. терминалов</label>
				<div class="col-xs-4">
					<input name="service[service_params][max_terminal]" class="form-control" placeholder="без ограничений"
						   value="{$service_params.max_terminal}">
				</div>
			</div>
			
		</div>

	</div>
</div>