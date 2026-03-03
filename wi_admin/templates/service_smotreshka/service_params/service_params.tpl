<div name="service_smotreshka_service_params" ctl="service_smotreshka_service_params">


	<div class="row" style="margin-top:30px;">
		<div class="col-lg-6 col-md-8 col-sm-12">
			<div class="catalog-section-header">Параметры услуги</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Пакет каналов</label>
				<div class="col-xs-8">
					<select name="service[service_params][channels_id]" type="text" class="form-control">
						<option></option>
						{foreach $channels as $cs}
						{if !$cs.deleted || $cs.id == $service_params.channels_id}
						<option value="{$cs.id}" {if $cs.id == $service_params.channels_id}selected{/if}>{$cs.id}: {$cs.name}</option>
						{/if}
						{/foreach}
					</select>
				</div>
			</div>
			
			<div class="form-group">
				<label class="col-xs-4 control-label"></label>
				<div class="col-xs-8">
					<div class="checkbox">
						<label><input name="service[service_params][extra_packet]" type="checkbox" value="1"
						{if $service_params.extra_packet == 1}checked{/if}
						>Дополнительный пакет каналов</label>
					</div>
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Подключение к сервису</label>
				<div class="col-xs-8">
					<select name="service[service_params][smotreshka_config_id]" class="form-control">
						{if $smotreshka_config}
							{foreach $smotreshka_config as $id => $mc}
								<option value="{$id}" {if $id == $service_params.smotreshka_config_id}selected{/if}>{if $id == 0 && $mc.name == ''}Подключение "по умолчанию"{else}{$mc.name|escape}{/if}</option>
							{/foreach}
						{else}
							<option value="0">Подключение "по умолчанию"</option>
						{/if}
					</select>
				</div>
			</div>
			
			
		</div>

		<div class="col-lg-6 col-md-8 col-sm-12">
			<div class="catalog-section-header">Данные для отчета агента</div>

			<div class="form-group">
				<label class="col-xs-6 control-label">Стоимость пакета каналов за месяц</label>
				<div class="col-xs-3">
					<input class="form-control" type="text" name="service[service_params][price]" 
						value="{$service_params.price}" validate="integer,non-negative" placeholder="0"
					/>
				</div>
			</div>
		
			<div class="form-group">
				<label class="col-xs-6 control-label">Агентское вознаграждение</label>
				<div class="col-xs-3">
					<input type="hidden" name="service[service_params][agent_fee]" value="">
					<div class="input-group">
					<input class="form-control" type="text" name="service[service_params][agent_fee_percent]" 
						value="{$service_params.agent_fee_percent}" validate="integer,non-negative" placeholder="0"
					/>
						<span class="input-group-addon">
							%
						</span>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>