<div name="service_24htv_service_params" ctl="service_24htv_service_params">


	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-section-header">Параметры услуги</div>
		</div>
	</div>

	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">

			<div class="form-group">
				<label class="col-xs-4 control-label">Пакет каналов</label>
				<div class="col-xs-8">
					<select name="service[service_params][packet_id]" type="text" class="form-control">
						<option value="" base_packets="">Только регистрация (без подключения пакетов)</option>
						{foreach [1, 0] as $b}
							<optgroup label="{if $b}Базовые{else}Дополнительные{/if}">
							{foreach $packet as $p}
								{if $p.base == $b}
									{if !$p.deleted || $p.id == $service_params.packet_id}
									<option value="{$p.id}" packet_name="{$p.name}"
									base_packets='{foreach $p.base_packets as $id => $name name=base_packets}{if $smarty.foreach.base_packets.index}, {/if}{$name}{/foreach}'
									description='{$p.description|escape}'
									{if $p.id == $service_params.packet_id}selected{/if}
									>{$p.name} ( {$p.price} ) - id:{$p.id}</option>
									{/if}
								{/if}
							{/foreach}
							</optgroup>							
						{/foreach}
					</select>
				</div>
			</div>
			
			<div class="form-group">
				<label class="col-xs-4 control-label"></label>
				<div class="col-xs-8"><a name="copy_description" class="btn-link"><i class="fa fa-copy" style="margin-right: 8px"></i>Копировать описание пакета в описание услуги</a></div>
			</div>
			
		</div>

		<div class="col-lg-6 col-md-8 col-sm-12" name="base_packets_info" style="display: none;">

			<div class="form-group">
				<label class="col-xs-10 control-label" style="text-align: left">Требует подключения одного из следующих базовых пакетов:</label>
				<div class="col-xs-2">
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label"></label>
				<div class="col-xs-8">
				<b name="base_packets_list"></b>
				</div>
			</div>

		</div>

	</div>
</div>
