
<div id="{$win_id}" class="window modal-fullscreen" ctl="billing_scheme_catalog_form" >

	<div class="modal-dialog">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Схемы тарификации</h4>
				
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
							  <li name="add_billing_scheme"><a>Добавить схему тарификации</a></li>
							</ul>
						</div>
					</div>

					<div class="form-group">
						<div name="tree" class="fancytree-fullscreen-height">
							<ul id="treeData" style="display:none;">
								<li id="root-0" data-root_id="0" class="folder">Схемы тарификации

									<ul>
                                    	<li id="scheme_type_1" data-scheme_type="1" class="folder">Тарификация пакета услуг
                                            <ul>
                                            {foreach $billing_scheme as $bs}
                                            	{if $bs.scheme_type == 1}
                                                <li id="billing_scheme_id-{$bs.id}" data-billing_scheme_id="{$bs.id}" >{$bs.name}
                                                {if $bs.comment} <i>{$bs.comment}</i>{/if}
                                                </li>
                                                {/if}
                                            {/foreach}
                                            </ul>
                                        </li>
                                    	<li id="scheme_type_0" data-scheme_type="0" class="folder">Тарификация отдельной услуги
                                            <ul>
                                            {foreach $billing_scheme as $bs}
                                            	{if $bs.scheme_type == 0}
                                                <li id="billing_scheme_id-{$bs.id}" data-billing_scheme_id="{$bs.id}" >{$bs.name}
                                                {if $bs.comment} <i>{$bs.comment}</i>{/if}
                                                </li>
                                                {/if}
                                            {/foreach}
                                            </ul>
                                        </li>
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