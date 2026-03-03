
<div id="{$win_id}" class="window modal-fullscreen" ctl="config_catalog_form" >

	<div class="modal-dialog">
		<div class="modal-content">

			<div class="modal-header">
				<h4 class="modal-title" style="float:left">Конфигурация</h4>
				<div name="config_changes_info" style="padding:10px 30px;width: 700px;font-size: 1.2em;margin-top: -17px;margin-left: auto;margin-right: auto;padding-bottom: 7px;padding-top:0;border-bottom: 1px solid #cccccc; text-align:center; {if !$config_status.modified}display:none;{/if}" >
					Конфигурация была изменена. <a name="apply_config_changes" class="btn btn-ok" style="margin-left:30px">Применить изменения</a>
				</div>
			</div>


			<div class="modal-body">
				<div class="form-horizontal" style="min-height:83vh;">
					<div class="form-inline" style="margin-bottom:0;">
						<div class="btn-group btn-group-sm">
							<button name="load_config" type="button" class="btn btn-default" style="line-height:1.3;">
							  <span style="font-size:14px;"><i class="fa fa-download" style="margin-right:8px;"></i> Загрузить ... </span>
							</button>
						</div>
						<div class="btn-group btn-group-sm">
							<button name="save_config" type="button" class="btn btn-default" style="line-height:1.3;">
							  <span style="font-size:14px;"><i class="fa fa-upload" style="margin-right:8px;"></i> Сохранить ... </span>
							</button>
						</div>
						<div class="btn-group btn-group-sm">
							<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" style="line-height:1.3;">
							  <span style="font-size:14px;"><i class="fa fa-plus fa-green"></i> Добавить </span>&nbsp;<span class="caret"></span>
							</button>
							<ul class="dropdown-menu">
							  	<li name="add_daemon"><a>Добавить демона</a></li>
							  	<li name="add_module"><a>Добавить модули</a></li>
							</ul>
						</div>
					</div>

					<div class="form-group" style="max-height: 78vh;overflow-y: auto;margin-right: 18px;margin-top: 10px;">
						<div name="tree" style="margin-top: -5px;">
							<ul id="treeData" style="display:none;">
								{foreach $config.daemons as $d}
								{if $d.name != 'SYSTEM'}
								<li data-daemon_name="{$d.name}" class="folder">{$d.name} <i class="comment">{$d.comment}</i>
									<ul>
                                    	{foreach $module_group as $id => $g}
                                        	{$module_group[$id].visible= 0}
                                        {/foreach}
                                        {foreach $d.modules as $m}
                                        	{$module_group[$module[$m.name].module_group].visible= 1}
                                        {/foreach}
                                    	{foreach $module_group as $id => $g}
                                            {if $g.visible}
                                            <li data-module_group="{$id}" class="folder">{$g.name|escape}
                                                <ul>
                                                    {foreach $d.modules as $m}
                                                    {if $module[$m.name].module_group == $id}
                                                    {$mc= $module_config[$m.name]}
                                                    <li data-module_name="{$m.name}"                                                    	
                                                        data-handler_get="{$mc.handler.get}"
                                                        data-handler_set="{$mc.handler.set}"
                                                    >{$m.name} <i class="comment">{$module[$m.name].name}</i>
                                                    </li>
                                                    {/if}
                                                    {/foreach}
                                                </ul>
                                            </li>
                                        	{/if}
										{/foreach}
									</ul>
								</li>
								{/if}
								{/foreach}
							</ul>
						</div>
					</div>

				</div>

				<!-- splitter will be here -->

				<div name="edit_page_container">
				</div>
			</div>	<!-- /modal-body -->

		</div>  <!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
