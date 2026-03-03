
<div id="{$win_id}" class="window modal-fullscreen" ctl="pon_manager_form" >
	<input type="hidden" name="pon_device_id" value="{$pon_device_id}">

	<div class="modal-dialog">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Управление оборудованием PON</h4>
				
			</div>

			<div class="modal-body" style="padding-right:0">
				<div class="form-horizontal" style="min-width:276px;">
					<div class="form-inline">
						<div class="btn-group btn-group-sm">
							<button name="edit_pon_device" type="button" class="btn btn-default" style="line-height:1.3;" disabled>
							  <span style="font-size:14px;"><i class="fa fa-pencil" style="margin-right:8px;"></i> Изменить </span>
							</button>
						</div>
						<div class="btn-group btn-group-sm">
							<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" style="line-height:1.3;margin-left:10px;">
							  <span style="font-size:14px;"><i class="fa fa-plus fa-green"></i> Добавить </span>&nbsp;<span class="caret"></span>
							</button>
							<ul class="dropdown-menu">
							  <li name="add_onu" class="disabled"><a>Добавить абонентский терминал (ONU)</a></li>
							  <li name="add_pon_device"><a>Добавить оборудование PON</a></li>
							</ul>
						</div>
					</div>

					<div class="form-group">
						<div name="tree" class="fancytree-fullscreen-height pon-device-tree">
							<ul id="treeData" style="display:none;">
								<li id="root-0" data-root_id="0" class="folder">Оборудование PON

									<ul>
										{foreach $pon_device as $pd}
											<li id="pon_device_id-{$pd.id}" data-pon_device_id="{$pd.id}" >{$pd.name}
											{if $pd.comment} <i>{$pd.comment}</i>{/if}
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
