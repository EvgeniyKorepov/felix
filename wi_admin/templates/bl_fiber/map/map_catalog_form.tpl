{function name=map_tree}
	{if $group || $map}
	<ul>
		{foreach $group as $g}
		<li id="map_group_id-{$g.id}" data-map_group_id="{$g.id}" class="folder">
			{$g.name|escape}{if $g.comment} <i>{$g.comment}</i>{/if}
			{call name=map_tree group=$g.map_group map=$g.map}
		</li>
		{/foreach}
		{foreach $map as $nm}
		<li data-map_id="{$nm.id}" id="map_id-{$nm.id}" data-icon="fancytree-icon-fiber">
			{$nm.name}{if $nm.comment} <i>{$nm.comment}</i>{/if}
		</li>
		{/foreach}
	</ul>
	{/if}

{/function}

<div id="{$win_id}" class="window modal-fullscreen" ctl="fiber_map_catalog_form" >
	<input name="selected_map_id" type="hidden" value="{$selected_map_id}">
	<input name="selected_node_id" type="hidden" value="{$selected_node_id}">

	<div class="modal-dialog">
		<div class="modal-content">

			<div class="modal-header" style="padding: 0">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title" style="display: none">Схемы ВОЛС</h4>
				
			</div>

			<div class="modal-body" style="padding-right:0">
				<div class="form-horizontal" style="min-width:276px;">
					<div class="form-inline">
						<div class="btn-group btn-group-sm">
							<button name="edit_node" type="button" class="btn btn-default" style="line-height:1.3;" disabled>
							  <span style="font-size:14px;"><i class="fa fa-pencil" style="margin-right:8px;"></i> Изменить </span>
							</button>
						</div>
						<div class="btn-group btn-group-sm">
							<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" style="line-height:1.3;margin-left:10px;">
							  <span style="font-size:14px;"><i class="fa fa-plus fa-green"></i> Добавить </span>&nbsp;<span class="caret"></span>
							</button>
							<ul class="dropdown-menu">
								<li name="add_map"><a>Добавить схему ВОЛС</a></li>
								<li name="add_group"><a>Добавить группу схем</a></li>
							</ul>
						</div>
					</div>

					<div class="form-group">
						<div name="tree" class="fancytree-fullscreen-height2">
							<ul id="treeData" style="display:none;">
								<li id="root-0" class="folder" data-root_id="0">Схемы ВОЛС
								{call name=map_tree group=$map_group admin=$map}
								</li>
							</ul>
						</div>
					</div>

				</div>

				<!-- splitter will be here -->

				<div name="map_container">
				</div>
			</div>	<!-- /modal-body -->

		</div>  <!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
