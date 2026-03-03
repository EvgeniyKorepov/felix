{function name=config_template_tree}
	{if $group || $config_template}
	<ul>
		{foreach $group as $g}
		<li id="config_template_group_id-{$g.id}" data-config_template_group_id="{$g.id}" class="folder"
		data-icon="fancytree-icon-std-folder">
			{$g.name|escape}{if $g.comment} <i>{$g.comment}</i>{/if}
			{call name=config_template_tree group=$g.config_template_group config_template=$g.config_template}
		</li>
		{/foreach}
		{foreach $config_template as $t}
		<li data-config_template_id="{$t.id}">
			{$t.name}{if $t.comment} <i>{$t.comment}</i>{/if}
		</li>
		{/foreach}
	</ul>
	{/if}

{/function}

<div id="{$win_id}" class="window modal-fullscreen" ctl="config_template_catalog_form" >

	<div class="modal-dialog">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Шаблоны конфигураций оборудования</h4>
				
			</div>

			<div class="modal-body" >
				<div class="form-horizontal">
					<div class="form-inline">
						<div class="input-group">
							<span class="input-group-addon">
								<i class="fa fa-search"></i>
							</span>						  
							<input name="search" type="text" class="form-control search-text">
							<span class="input-group-addon" name="reset_search">
								<i class="fa fa-trash-o"></i>
							</span>
						</div>
						<div class="btn-group btn-group-sm">
							<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" style="line-height:1.3;margin-left:10px;">
							  <span style="font-size:14px;"><i class="fa fa-plus fa-green"></i> Добавить </span>&nbsp;<span class="caret"></span>
							</button>
							<ul class="dropdown-menu">
						  	  <li name="add_config_template_group"><a>Добавить группу шаблонов конфигураций оборудования</a></li>
							  <li name="add_config_template"><a>Добавить шаблон конфигурации оборудования</a></li>
							</ul>
						</div>
					</div>

					<div class="form-group">
						<div name="tree" class="fancytree-fullscreen-height">
							<ul id="treeData" style="display:none;">
								<li id="root-0" data-root_id="0" data-config_template_group_id="0" class="folder">Шаблоны конфигураций оборудования
								{call name=config_template_tree group=$config_template_group config_template=$config_template}
								</li>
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