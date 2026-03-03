
<div id="{$win_id}" class="window modal-fullscreen" ctl="registry_catalog_form" >

	<div class="modal-dialog">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Выгружаемые справочники</h4>
			</div>

			<div class="modal-body">
				<div class="form-horizontal" style="min-height:80vh;min-width: 275px;">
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
								{foreach $sorm_system as $system_id => $ss}
								<li id="sorm_system-{$system_id}" data-sorm_system_id="{$system_id}" class="folder">{if $ss.name}{$ss.name|escape}{else}ИС СОРМ-3{/if}
									{$group=[]}
									{foreach $ss.registry as $id => $r}
										{if $r.upload_mode & $ss.upload_mode}
										{$group[$r.group]= 1}
										{/if}
									{/foreach}
									<ul>
										{foreach $group as $gname => $g}
										<li id="group_id-{$gname}" class="folder" >{$gname}
											<ul>
												{foreach $ss.registry as $id => $r}
													{if $r.upload_mode & $ss.upload_mode && $r.group == $gname}
													<li id="registry_id-{$id}" data-system_id="{$system_id}" data-registry_id="{$id}" >{$r.name}</li>
													{/if}
												{/foreach}
											</ul>
										</li>
										{/foreach}
									</ul>

								</li>
								{/foreach}
							</ul>
						</div>
					</div>

				</div>

				<!-- splitter will be here -->

				<div name="edit_page_container" style="padding-bottom: 30px">
				</div>
			</div>	<!-- /modal-body -->

		</div>  <!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>