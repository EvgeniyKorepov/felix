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
		<li id="inv_item_type_id-{$t.id}" data-inv_item_type_id="{$t.id}" data-serial_item="{$t.serial_item}">
			{$t.name}{if $t.comment} <i>{$t.comment}</i>{/if}
		</li>
		{/foreach}
	</ul>
	{/if}

{/function}

<div id="{$win_id}" class="window" ctl="inv_item_catalog_form" >

	<div class="modal-dialog modal-md2">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Список ТМЦ</h4>
				
			</div>

			<div class="modal-body" style="min-height:540px; position: relative">
				<div class="form-horizontal" style="position: relative">
					<div class="form-inline">
						<div class="input-group" style="width: 100%; padding-right: 25px;">
							<span class="input-group-addon" style="width: 30px">
								<i class="fa fa-search"></i>
							</span>						  
							<input name="search" type="text" class="form-control">
							<span class="input-group-addon" name="reset_search" style="width: 30px">
								<i class="fa fa-trash-o"></i>
							</span>
						</div>
					</div>

					<div class="form-group" style="overflow-y: auto;height:540px;margin-right: 25px;margin-top: 10px;">
						<div name="tree" style="margin:6px;padding:0;margin-bottom:-15px;margin-right: 10px;margin-top:15px">
							<ul id="treeData" style="display:none;">
								<li id="root-0" data-root_id="0" data-inv_item_type_group_id="0" class="folder">Список ТМЦ
								{call name=inv_item_type_tree group=$inv_item_type_group inv_item_type=$inv_item_type}
								</li>
							</ul>
						</div>
					</div>

				</div>

				<!-- splitter will be here -->

				<div name="edit_page_container" 
					location_type= {$inv_item.location_type}
					location_id= {$inv_item.location_id}
					style="position: absolute; top:15px; overflow-y: auto; height: 100%;">
				</div>

			</div>	<!-- /modal-body -->

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="OK" disabled />
							<input name="btn_close" type="button" class="btn btn-close" value="Отмена" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</div>  <!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>