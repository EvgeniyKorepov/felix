{function name=tariff_tree}
	{if $group || $tariff}
	<ul>
		{foreach $group|@sortby:"name" as $g}
		<li id="tariff_group_id-{$g.id}" data-tariff_group_id="{$g.id}" data-position="0" class="folder"
			data-icon="fancytree-icon-{if $g.hidden}gray-folder{else}std-folder{/if}"
			>
			{$g.name|escape}{if $g.comment} <i>{$g.comment}</i>{/if}
			{call name=tariff_tree group=$g.tariff_group tariff=$g.tariff}
		</li>
		{/foreach}
		{foreach $tariff as $t}
		<li data-tariff_id="{$t.id}" data-position="{$t.position}">
			{$t.name|escape}{if $t.comment} <i>{$t.comment}</i>{/if}
		</li>
		{/foreach}
	</ul>
	{/if}

{/function}

<div id="{$win_id}" class="window modal-fullscreen" ctl="tariff_catalog_form" >

	<div class="modal-dialog">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Тарифные планы</h4>
				
			</div>

			<div class="modal-body">
				<div class="form-horizontal" style="min-height:70vh">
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
							  <li name="add_tariff_group"><a>Добавить группу тарифных планов</a></li>
							  <li name="add_tariff"><a>Добавить тарифный план</a></li>
							</ul>
						</div>
					</div>

					<div class="form-group">
						<div name="tree" class="fancytree-fullscreen-height">
							<ul id="treeData" style="display:none;">
								<li id="root-0" class="folder" data-tariff_group_id="0">Тарифные планы
								{call name=tariff_tree group=$tariff_group tariff=$tariff}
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