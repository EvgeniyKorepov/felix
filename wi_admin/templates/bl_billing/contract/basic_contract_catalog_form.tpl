
<div id="{$win_id}" class="window modal-fullscreen" ctl="basic_contract_catalog_form" >

	<div class="modal-dialog">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Базовые договоры и прайс-листы</h4>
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
						<div class="btn-group btn-group-sm">
							<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" style="line-height:1.3;margin-left:10px;">
							  <span style="font-size:14px;"><i class="fa fa-plus fa-green"></i> Добавить </span>&nbsp;<span class="caret"></span>
							</button>
							<ul class="dropdown-menu">
							  <li name="add_contract"><a>Добавить базовый договор</a></li>
							  <li name="add_pricelist"><a>Добавить прайс-лист</a></li>
							</ul>
						</div>
					</div>

					<div class="form-group">
						<div name="tree" class="fancytree-fullscreen-height">
							<ul id="treeData" style="display:none;">
								<li id="root-0" data-root_id="0" class="folder">Базовые договоры и прайс-листы

									<ul>
										{foreach $contract as $c}
											<li id="contract_id-{$c.id}" data-contract_id="{$c.id}" class="folder" >{$c.num}
											{if $c.comment} <i>{$c.comment}</i>{/if}
												<ul>
													{foreach $c.pricelist as $pl}
														<li id="pricelist_id-{$pl.id}" data-pricelist_id="{$pl.id}" >{$pl.name}
														{if $pl.comment} <i>{$pl.comment}</i>{/if}
														</li>
													{/foreach}
												</ul>
											</li>
										{/foreach}
									</ul>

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