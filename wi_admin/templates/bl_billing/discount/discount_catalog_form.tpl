{function name=discount_tree}
	{if $group || $discount}
	<ul>
		{foreach $group as $g}
		<li id="discount_group_id-{$g.id}" data-discount_group_id="{$g.id}" data-position="{$g.position}" class="folder"
		data-icon="fancytree-icon-std-folder">
			{$g.name|escape}{if $g.comment} <i>{$g.comment}</i>{/if}
			{call name=discount_tree group=$g.discount_group discount=$g.discount}
		</li>
		{/foreach}
		{foreach $discount as $s}
		<li data-discount_id="{$s.id}" data-position="{$s.position}">
			{$s.name}{if $s.comment} <i>{$s.comment}</i>{/if}
		</li>
		{/foreach}
	</ul>
	{/if}

{/function}

<div id="{$win_id}" class="window modal-fullscreen" ctl="discount_catalog_form" >

	<div class="modal-dialog">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Скидки</h4>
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
							  <li name="add_discount_group"><a>Добавить группу скидок</a></li>
							  <li name="add_discount"><a>Добавить скидку</a></li>
							</ul>
						</div>
					</div>

					<div class="form-group">
						<div name="tree" class="fancytree-fullscreen-height">
							<ul id="treeData" style="display:none;">
								<li id="root-0" class="folder" data-discount_group_id="0">Скидки
								{call name=discount_tree group=$discount_group discount=$discount}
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