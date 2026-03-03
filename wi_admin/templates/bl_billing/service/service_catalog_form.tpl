{function name=service_tree}
	{if $group || $service}
	<ul>
		{foreach $group as $g}
		<li id="service_group_id-{$g.id}" data-service_group_id="{$g.id}" data-position="{$g.position}" class="folder"
		data-icon="fancytree-icon-{if $g.hidden}gray-folder{else}{if $g.tariff_service_group}green-folder{else}std-folder{/if}{/if}">
			{$g.name|escape}{if $g.comment} <i>{$g.comment}</i>{/if}
			{call name=service_tree group=$g.service_group service=$g.service}
		</li>
		{/foreach}
		{foreach $service as $s}
		<li data-service_id="{$s.id}" data-position="{$s.position}">
			{$s.name}{if $s.comment} <i>{$s.comment}</i>{/if}
		</li>
		{/foreach}
	</ul>
	{/if}

{/function}

<div id="{$win_id}" class="window modal-fullscreen" ctl="service_catalog_form" >

	<div class="modal-dialog">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Дополнительные услуги</h4>
				
			</div>

			<div class="modal-body">
				<div class="form-horizontal" style="min-height:70vh;">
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
							  <li name="add_service_group"><a>Добавить группу услуг</a></li>
							  <li name="add_service"><a>Добавить услугу</a></li>
							</ul>
						</div>
					</div>

					<div class="form-group">
						<div name="tree" class="fancytree-fullscreen-height">
							<ul id="treeData" style="display:none;">
								<li id="root-0" class="folder" data-service_group_id="0">Услуги
								{call name=service_tree group=$service_group service=$service}
								</li>
							</ul>
						</div>
					</div>

				</div>

				<!-- splitter will be here -->

				<div class="form-horizontal" name="edit_page_container">
				</div>
			</div>	<!-- /modal-body -->

		</div>  <!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>