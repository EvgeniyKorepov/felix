{function name=settings_tree}
	{if $settings}
	<ul>
		{foreach $settings as $_id => $s}
			{if $id}{$_id="`$id`.`$_id`"}{/if}			
			<li id="{$_id}" data-settings_id="{$s.id}" class="folder" 
			data-handler_get="{$s.handler.get}"
			data-handler_set="{$s.handler.set}"
			{if $s.group}data-group="1"{/if}
			>{$s.name}
				{if $s.group}
					{call name=settings_tree settings=$s.group id=$_id}
				{/if}
			</li>
		{/foreach}
	</ul>
	{/if}

{/function}

<div id="{$win_id}" class="window modal-fullscreen" ctl="settings_catalog_form" >

	<div class="modal-dialog">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Настройки</h4>
			</div>

			<div class="modal-body">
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
					</div>

					<div class="form-group">
						<div name="tree" class="fancytree-fullscreen-height">
							<ul id="treeData" style="display:none;">
								<li id="root-0" data-root_id="0" class="folder">Все настройки
								{call name=settings_tree settings=$admin_priv}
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