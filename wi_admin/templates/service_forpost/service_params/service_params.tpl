<div name="service_forpost_service_params" ctl="service_forpost_service_params">


	<div class="row" style="margin-top:30px;">
		<div class="col-lg-6 col-md-8 col-sm-12">
			<div class="catalog-section-header">Параметры услуги</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Подключение к сервису</label>
				<div class="col-xs-8">
					<select name="service[service_params][forpost_config_id]" class="form-control">
						{if $forpost_config}
							{foreach $forpost_config as $id => $mc}
								<option value="{$id}" {if $id == $service_params.forpost_config_id}selected{/if}>{if $id == 0 && $mc.name == ''}Подключение "по умолчанию"{else}{$mc.name|escape}{/if}</option>
							{/foreach}
						{else}
							<option value="0">Подключение "по умолчанию"</option>
						{/if}
					</select>
				</div>
			</div>
			
			<div class="form-group">
				<label class="col-xs-8 control-label">Максимальное число камер</label>
				<div class="col-xs-4">
					<input name="service[service_params][MaxCameraCount]" class="form-control" value="{if $service_params.MaxCameraCount}{$service_params.MaxCameraCount}{/if}"
						   placeholder="0"
						   validate="non-negative,integer"
						   >
				</div>
			</div>
			
			<div class="form-group">
				<label class="col-xs-8 control-label">Время хранения записей</label>
				<div class="col-xs-2">
					<input name="service[service_params][Quota]" type="hidden" value="{$service_params.Quota}" >
					<input name="service_quota" class="form-control"
						   placeholder="0"
						   validate="non-negative,integer"
						   >
				</div>
				<div class="col-xs-2" style="padding-left:0">
					<select class="form-control" name="service_quota_dimension">
						<option value="86400">дней</option>
						<option value="1440">часов</option>
						<option value="60">минут</option>
						<option value="1">секунд</option>
					</select>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-8 control-label">Максимальное количество пользователей</label>
				<div class="col-xs-4">
					<input name="service[service_params][MaxLoginCount]" class="form-control" value="{if $service_params.MaxLoginCount}{$service_params.MaxLoginCount}{/if}"
						   placeholder="1"
						   validate="positive,integer"
						   >
				</div>
			</div>

		</div>
		<div class="col-lg-6 col-md-8 col-sm-12">
			<div class="catalog-section-header">Ограничение на число одновременных просмотров камеры</div>

			<div class="form-group">
				<label class="col-xs-8 control-label">Всеми пользователями (в реальном времени)</label>
				<div class="col-xs-4">
					<input name="service[service_params][MaxCameraOnlineTranslationCount]" class="form-control" value="{if $service_params.MaxCameraOnlineTranslationCount}{$service_params.MaxCameraOnlineTranslationCount}{/if}"
						   placeholder="2"
						   validate="non-negative,integer"
						   >
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-8 control-label">Всеми пользователями (из архива)</label>
				<div class="col-xs-4">
					<input name="service[service_params][MaxCameraArchivalTranslationCount]" class="form-control" value="{if $service_params.MaxCameraArchivalTranslationCount}{$service_params.MaxCameraArchivalTranslationCount}{/if}"
						   placeholder="2"
						   validate="non-negative,integer"
						   >
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-8 control-label">Одним пользователем (в реальном времени)</label>
				<div class="col-xs-4">
					<input name="service[service_params][MaxCameraUserOnlineTranslationCount]" class="form-control" value="{if $service_params.MaxCameraUserOnlineTranslationCount}{$service_params.MaxCameraUserOnlineTranslationCount}{/if}"
						   placeholder="2"
						   validate="non-negative,integer"
						   >
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-8 control-label">Одним пользователем (из архива)</label>
				<div class="col-xs-4">
					<input name="service[service_params][MaxCameraUserArchivalTranslationCount]" class="form-control" value="{if $service_params.MaxCameraUserArchivalTranslationCount}{$service_params.MaxCameraUserArchivalTranslationCount}{/if}"
						   placeholder="2"
						   validate="non-negative,integer"
						   >
				</div>
			</div>
			
		</div>
	</div>
</div>