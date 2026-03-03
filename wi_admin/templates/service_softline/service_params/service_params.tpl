<div name="service_24htv_service_params" ctl="service_softline_service_params">


	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-section-header">Параметры услуги</div>
		</div>
	</div>

	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">

			<div class="form-group">
				<label class="col-xs-4 control-label">Код продукта</label>
				<div class="col-xs-8">
					<input name="service[service_params][product_code]" type="text" class="form-control"
							value="{$service_params.product_code}">
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Для активации подписки требуется указать</label>
				<div class="col-xs-8">
					<select name="service[service_params][input_required]" class="form-control">
						<option value="0" {if $service_params.input_required == 0}selected{/if}>-</option>
						<option value="1" {if $service_params.input_required == 1}selected{/if}>Email</option>
						<option value="2" {if $service_params.input_required == 2}selected{/if}>Номер телефона</option>
						<option value="3" {if $service_params.input_required == 3}selected{/if}>Номер телефона(приоритет) или Email</option>
						<option value="4" {if $service_params.input_required == 4}selected{/if}>Email(приоритет) или номер телефона</option>
					</select>
				</div>
			</div>	
			
			<div class="form-group">
				<label class="col-xs-4 control-label"></label>
				<div class="col-xs-8">
					<input name="service[service_params][ignore_shipping_data]" type="hidden" value="0">
					<div class="checkbox">
						<label><input name="service[service_params][ignore_shipping_data]" type="checkbox" value="1" {if $service_params.ignore_shipping_data}checked{/if}>Не отображать ключи и ссылки на дистрибутивы в ЛК абонента</label>
					</div>
				</div>
			</div>			
			
		</div>
		
		<div class="col-lg-6 col-md-8 col-sm-12">

			<div class="form-group">
				<label class="col-xs-4 control-label">Информация перед регистрацией</label>
				<div class="col-xs-8">
					<a name="service_info_expand" class="form-control btn-link info">
					<span>
					{if $service_params.info_before_attach}
						{$service_params.info_before_attach|escape|truncate:40:"...":true}
					{else}
						Добавить
					{/if}
					</span>
					<i class="fa fa-pencil"></i></a>
					<textarea name="service[service_params][info_before_attach]" rows="10" type="text" class="form-control" style="display:none" >{$service_params.info_before_attach|escape}</textarea>
					<a name="service_info_collapse" style="display:none"><i class="fa fa-chevron-circle-up"></i></a>
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Дополнительная информация после подключения</label>
				<div class="col-xs-8">
					<a name="service_info_expand" class="form-control btn-link info">
					<span>
					{if $service_params.info_after_attach}
						{$service_params.info_after_attach|escape|truncate:40:"...":true}
					{else}
						Добавить
					{/if}
					</span>
					<i class="fa fa-pencil"></i></a>
					<textarea name="service[service_params][info_after_attach]" rows="10" type="text" class="form-control" style="display:none" >{$service_params.info_after_attach|escape}</textarea>
					<a name="service_info_collapse" style="display:none"><i class="fa fa-chevron-circle-up"></i></a>
				</div>
			</div>

		</div>
		
	</div>
</div>
