<div name="service_access_code_service_params" ctl="service_access_code_service_params">


	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-section-header">Параметры услуги</div>
		</div>
	</div>

	<div class="row">

		<div class="col-lg-6 col-md-8 col-sm-12">

			<div class="form-group">
				<label class="col-xs-4 control-label">Группа кодов доступа</label>
				<div class="col-xs-8">
					<select name="service[service_params][access_code_group_id]" class="form-control">
						<option></option>
						{foreach $access_code_group as $id => $g}
							<option value="{$g.id}"
									{if $service_params.access_code_group_id == $g.id }selected{/if}
							>{$g.name|escape}</option>
						{/foreach}
					</select>
				</div>
			</div>


			
		</div>
		
		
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
		
	</div>
</div>