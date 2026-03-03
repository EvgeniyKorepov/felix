{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Настройки универсального протокола управления подписками &laquo;Softline&raquo;
			</div>
		</div>
		<div class="form-group" ctl="service_softline_module_edit_page">

        	<div class="col-md-12 col-sm-12">
                <div class="form-group" >
                    <label class="col-xs-4 control-label">корневой URL Subscription-API</label>
                    <div class="col-xs-8">
                        <input name="module_config[subscription_url]" type="text" class="form-control"
                        value="{$module_config.subscription_url}"
                        placeholder="http://test-partner.demo.platform-api.dev.enaza.ru/api/subscription"
                        >
                    </div>
                </div>
                <div class="form-group" >
                    <label class="col-xs-4 control-label">Cекретный ключ</label>
                    <div class="col-xs-8">
                        <input name="module_config[secret_key]" type="password" class="form-control"
                        value="{$module_config.secret_key|escape}"
                        validate="non-empty"
                        >
                    </div>
                </div>
			</div>

			<div class="col-md-8 col-sm-12">
                <div class="form-group" style="margin-top:30px" >
                    <label class="col-xs-8 control-label">Период синхронизации с сервером Softline (сек)</label>
                    <div class="col-xs-4">
                        <input name="module_config[update_period]" type="text" class="form-control"
                        value="{$module_config.update_period}"
                        validate="positive"
                        placeholder="5"
                        >
                    </div>
                </div>

	        </div>
        </div>

{/block}