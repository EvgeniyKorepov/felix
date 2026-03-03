{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Параметры интеграции с ОТТ сервисом &laquo;MEGOGO&raquo;
			</div>
		</div>
		<div class="form-group" ctl="service_megogo_module_edit_page">

        	<div class="col-md-8 col-sm-12">
                <div class="form-group" >
                    <label class="col-xs-6 control-label">Идентификатор партнера (partnerID)</label>
                    <div class="col-xs-6">
                        <input name="module_config[partner_id]" type="text" class="form-control"
                        value="{$module_config.partner_id}"
                        validate="non-empty"
                        >
                    </div>
                </div>
                <div class="form-group" >
                    <label class="col-xs-6 control-label">Шаблон логина для подписки</label>
                    <div class="col-xs-6">
						<div class="input-group">
							<input name="module_config[login_format]" type="text" 
							class="form-control" value="{$module_config.login_format|escape}"
							placeholder="{literal}{rnd:6:n}@domain.com{/literal}"
							>
							<div class="input-group-btn dropdown">
								<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown">
								<i class="fa fa-code"></i> <span class="caret"></span>
								</button>	
								<ul class="dropdown-menu dropdown-menu-right">
									{literal}
									<li name="num_format" value="{rnd:8:n}"><a><b>{rnd:8:n}</b> - случайное число (8 цифр)</a></li>
									<li name="num_format" value="{rnd:8:ncC}"><a><b>{rnd:8:ncC}</b> - случайная строка, (8 символов)</a></li>
									<li name="num_format" value="{date:%Y}"><a><b>{date:%Y}</b> - текущий год (4 цифры)</a></li>
									<li name="num_format" value="{date:%y}"><a><b>{date:%y}</b> - текущий год (2 цифры)</a></li>
									<li name="num_format" value="{date:%d.%m.%Y}"><a><b>{date:%d.%m.%Y}</b> - текущая дата</a></li>
									{/literal}
								</ul>
							</div>
						</div>
                    </div>
                </div>
                <div class="form-group" >
                    <label class="col-xs-6 control-label">Шаблон пароля для подписки</label>
                    <div class="col-xs-6">
						<div class="input-group">
							<input name="module_config[password_format]" type="text" 
							class="form-control" value="{$module_config.password_format|escape}"
							placeholder="{literal}{rnd:6:n}{/literal}"
							>
							<div class="input-group-btn dropdown">
								<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown">
								<i class="fa fa-code"></i> <span class="caret"></span>
								</button>	
								<ul class="dropdown-menu dropdown-menu-right">
									{literal}
									<li name="num_format" value="{rnd:8:n}"><a><b>{rnd:8:n}</b> - случайное число (8 цифр)</a></li>
									<li name="num_format" value="{rnd:8:ncC}"><a><b>{rnd:8:ncC}</b> - случайная строка, (8 символов)</a></li>
									<li name="num_format" value="{date:%Y}"><a><b>{date:%Y}</b> - текущий год (4 цифры)</a></li>
									<li name="num_format" value="{date:%y}"><a><b>{date:%y}</b> - текущий год (2 цифры)</a></li>
									<li name="num_format" value="{date:%d.%m.%Y}"><a><b>{date:%d.%m.%Y}</b> - текущая дата</a></li>
									{/literal}
								</ul>
							</div>
						</div>
                    </div>
                </div>
                <div class="form-group" >
                    <label class="col-xs-6 control-label">Шаблон ID пользователя</label>
                    <div class="col-xs-6">
						<div class="input-group">
							<input name="module_config[identifier_format]" type="text" 
							class="form-control" value="{$module_config.identifier|escape}"
							placeholder="{literal}{$account_id}{/literal}"
							>
							<div class="input-group-btn dropdown">
								<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown">
								<i class="fa fa-code"></i> <span class="caret"></span>
								</button>	
								<ul class="dropdown-menu dropdown-menu-right">
									{literal}
									<li name="num_format" value="{rnd:8:n}"><a><b>{rnd:8:n}</b> - случайное число (8 цифр)</a></li>
									<li name="num_format" value="{rnd:8:ncC}"><a><b>{rnd:8:ncC}</b> - случайная строка, (8 символов)</a></li>
									<li name="num_format" value="{date:%Y}"><a><b>{date:%Y}</b> - текущий год (4 цифры)</a></li>
									<li name="num_format" value="{date:%y}"><a><b>{date:%y}</b> - текущий год (2 цифры)</a></li>
									<li name="num_format" value="{date:%d.%m.%Y}"><a><b>{date:%d.%m.%Y}</b> - текущая дата</a></li>
									<li name="num_format" value="{$account_id}"><a><b>{$account_id}</b> - ID учетной записи</a></li>
									{/literal}
								</ul>
							</div>
						</div>
                    </div>
                </div>
                <div class="form-group" style="margin-top:60px" >
                    <label class="col-xs-8 control-label">Период синхронизации с сервером MEGOGO (сек)</label>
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