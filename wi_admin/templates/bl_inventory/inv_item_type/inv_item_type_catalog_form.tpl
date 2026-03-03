{function name=inv_item_type_tree}
	{if $group || $inv_item_type}
	<ul>
		{foreach $group as $g}
		<li id="inv_item_type_group_id-{$g.id}" data-inv_item_type_group_id="{$g.id}" class="folder"
		data-icon="fancytree-icon-{if $g.tariff_inv_item_type_group}green-folder{else}std-folder{/if}">
			{$g.name|escape}{if $g.comment} <i>{$g.comment}</i>{/if}
			{call name=inv_item_type_tree group=$g.inv_item_type_group inv_item_type=$g.inv_item_type}
		</li>
		{/foreach}
		{foreach $inv_item_type as $t}
		<li data-inv_item_type_id="{$t.id}">
			{$t.name}{if $t.comment} <i>{$t.comment}</i>{/if}
		</li>
		{/foreach}
	</ul>
	{/if}

{/function}

<div id="{$win_id}" class="window modal-fullscreen" ctl="inv_item_type_catalog_form" >

	<div class="modal-dialog">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Номенклатура</h4>
				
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
						  	  <li name="add_inv_item_type_group"><a>Добавить группу типов ТМЦ</a></li>
							  <li name="add_inv_item_type"><a>Добавить тип ТМЦ</a></li>
							</ul>
						</div>
					</div>

					<div class="form-group">
						<div name="tree" class="fancytree-fullscreen-height">
							<ul id="treeData" style="display:none;">
								<li id="root-0" data-root_id="0" data-inv_item_type_group_id="0" class="folder">Номенклатура
								{call name=inv_item_type_tree group=$inv_item_type_group inv_item_type=$inv_item_type}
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