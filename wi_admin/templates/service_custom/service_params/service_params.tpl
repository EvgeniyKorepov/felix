<div name="service_custom_service_params" ctl="service_custom_service_params">


	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-section-header">Параметры услуги</div>
		</div>
	</div>

	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">
	
			<div class="form-group">
				<label class="col-xs-4 control-label"></label>
				<div class="col-xs-8" style="padding-right:0">
					<div class="checkbox">
						<label><input name="instance_limit" type="checkbox" value="1"
						{if $service.instance_limit != 1}checked{/if}
						>Разрешить подключение более одного экземпляра услуги</label>
					</div>
				</div>
			</div>
	
			<div class="form-group" name="service_instance_limit_">
				<label class="col-xs-4 control-label">Максимальное количество</label>
				<div class="col-xs-8">
					<input class="form-control" type="text" name="service[instance_limit]" 
						value="{if $service.instance_limit > 1}{$service.instance_limit}{/if}" placeholder="Без ограничений" />
				</div>
			</div>
	
		</div>
		
		<div class="col-lg-6 col-md-8 col-sm-12">
	
			<div class="form-group">
				<label class="col-xs-4 control-label"></label>
				<div class="col-xs-8">
					<input name="service[ignore_account_block]" type="hidden" value="0">
					<div class="checkbox">
						<label><input name="service[ignore_account_block]" type="checkbox" value="1"
						{if $service.ignore_account_block != 0}checked{/if}
						>Не останавливать услугу при блокировке учетной записи</label>
					</div>
				</div>
			</div>
	
			<div class="form-group" name="service_price_on_block_">{*
				<label class="col-xs-9 control-label">Сумма периодического списания при блокировке</label>
				<div class="col-xs-3">
					<input class="form-control" type="text" name="service[price_on_block]" 
						value="{if $service.price_on_block != ""}{$service.price_on_block}{/if}" placeholder="по умолчанию" />
				</div>
			*}</div>
			
			
		</div>
		
	</div>

	{if $custom_handler}
	<div class="row">
		
		<div class="col-lg-6 col-md-8 col-sm-12">

			<div class="form-group">
				<label class="col-xs-4 control-label">Внешний обработчик</label>
				<div class="col-xs-8">
					<select name="service[service_params][custom_handler_id]" class="form-control">
						<option value="0" {if $service_params.custom_handler_id == '0'}selected{/if}>не используется</option>
						{foreach $custom_handler as $id => $h}
							<option value="{$id}" {if $id == $service_params.custom_handler_id}selected{/if}>{if $h.name != ''}{$h.name|escape}{else}ID: {$id}{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
		
	</div>
	{/if}
	
	
</div>