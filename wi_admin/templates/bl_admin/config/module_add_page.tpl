<form name="fm_config_edit" class="form-horizontal" style="max-width:1400px" >
	<input name="daemon_name" type="hidden" value="{$daemon_name}">

	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-page-header pull-left">
				Добавление модулей в конфигурацию демона &laquo;<span>{$daemon_name}</span>&raquo;
			</div>
		</div>
	</div>

    <!-- устанавливаем конфигурацию "по умолчанию" для добавляемых модулей -->
    <input name="default_config" type="hidden" value="1" />

	<div class="row">
		<div class="col-xs-12">

			<ul name="module_tablist" class="nav nav-tabs">
				<li><a data-toggle="tab" data-target="[name=fm_config_edit] [name=tab_module_list]">Модули доступные для подключения</a></li>
				<li><a data-toggle="tab" data-target="[name=fm_config_edit] [name=tab_module_buy]">Модули доступные для покупки</a></li>
			</ul>
			<div class="tab-content" style="margin-top:15px">
				<div class="tab-pane" name="tab_module_list">
                    {foreach $modules as $name => $m}
                    	{if $m.license && $name != 'bl_admin' && $name != 'watchdog' && !$m.daemon_config}
	                        {$module_group[$m.module_group].visible= 1}
                        {/if}
                    {/foreach}
                    {foreach $module_group as $id => $g}
                        {if $g.visible == 1}
                        <div class="form-section-name2">{$g.name|escape}</div>
                        <table class="table table-frame table-hover" style="margin-bottom:15px;">			
                            <thead>
                                <tr>
                                    <td></td><td width="40%">Название</td><td width="60%">Описание</td><td></td>
                                </tr>
                            </thead>
                            <tbody>
                                {foreach $modules as $name => $m}
                                {if !$m.daemon_config && $name != 'bl_admin' && $name != 'watchdog' && $m.module_group == $id}
                                    {if $m.license}
                                    <tr>
                                        <td>
                                            <input type="checkbox" name="module_name[]" comment="{$m.name|escape}" value="{$name}" 
                                            	module_group_id="{$id}"
                                                module_group_name="{$g.name|escape}"
                                                handler_get="{$module_config_params[$name].handler.get}"
                                                handler_set="{$module_config_params[$name].handler.set}"
                                            >
                                        </td>
                                        <td>
                                            {$name}<i class="comment">{$m.name|escape}</i>
                                        </td>
                                        <td>
                                            {$m.description|escape}
                                        </td>
                                        <td>
                                            <nobr><a class="btn-link pull-right" href="https://wiki.felix-billing.ru/#/docs/module/{$name}" target="_blank">Документация<i style="margin-left:8px" class="fa fa-external-link"></i></a></nobr>
                                        </td>
                                    </tr>
                                    {/if}
                                {/if}
                                {/foreach}
                            </tbody>
                        </table>
                        {/if}
                    {/foreach}
				</div>

				<div class="tab-pane" name="tab_module_buy">
                	{foreach $module_group as $id => $g}
                    	{$module_group[$id].visible= 0}
                    {/foreach}
                    {foreach $modules as $name => $m}
                    	{if !$m.license && $name != 'bl_admin'}
	                        {$module_group[$m.module_group].visible= 1}
                        {/if}
                    {/foreach}

                    {foreach $module_group as $id => $g}
                        {if $g.visible == 1}
                        <div class="form-section-name2">{$g.name|escape}</div>
                        <table class="table table-frame table-hover" style="margin-bottom:15px;">			
                            <thead>
                                <tr>
                                    <td></td><td width="40%">Название</td><td width="60%">Описание</td><td></td>
                                </tr>
                            </thead>
                            <tbody>
                                {foreach $modules as $name => $m}
                                {if !$m.daemon_config && $name != 'bl_admin' && $m.module_group == $id}
                                    {if !$m.license}
                                    <tr>
                                        <td>
                                            <input type="checkbox" disabled>
                                        </td>
                                        <td>
                                            {$name}<i class="comment">{$m.name|escape}</i>
                                            <a class="btn-link pull-right" href="https://www.felix-billing.ru/costs" target="_blank">Купить</a>
                                        </td>
                                        <td>
                                            {$m.description|escape}
                                        </td>
                                        <td>
                                            <nobr><a class="btn-link pull-right" href="https://wiki.felix-billing.ru/#/docs/module/{$name}" target="_blank">Документация<i style="margin-left:8px" class="fa fa-external-link"></i></a></nobr>
                                        </td>
                                    </tr>
                                    {/if}
                                {/if}
                                {/foreach}
                            </tbody>
                        </table>
                        {/if}
                    {/foreach}
				</div>
			</div>

		</div>
    </div>

	<hr />

	<div class="row">
		<div class="col-sm-12">
			
			<div class="form-group">
				<div class="col-xs-offset-1 col-xs-8">
					<nobr>
						<input name="btn_save" type="button" class="btn btn-create" value="Добавить" disabled />
					</nobr>
				</div>
			</div>
		
		</div>
	</div>
</form>

	