{function name=service_tree}
	{if $group}
	<ul>
		{foreach $group as $g}
		{if !$g.hidden}
		<li id="service_group_id-{$g.id}" data-service_group_id="{$g.id}" class="folder"
		data-icon="fancytree-icon-{if $g.tariff_service_group}green-folder{else}std-folder{/if}">
			{$g.name|escape}{if $g.comment} <i>{$g.comment}</i>{/if}
			{call name=service_tree group=$g.service_group}
		</li>
		{/if}
		{/foreach}
	</ul>
	{/if}

{/function}


<div id="{$win_id}" class="window" ctl="tariff_service_catalog_form">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">

			<input name="tariff_id" type="hidden" value="{$tariff_id}" />
			<input name="tariff_currency" type="hidden" value="{$tariff_currency}" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Добавление услуг в тарифный план
				</h4>
			</div>

			<div class="modal-body" style="min-height:70vh">

				<div class="form-horizontal scrollable" style="float:left">

					<div class="form-group">
						<div name="tree">
							<ul id="treeData" style="display:none;">
								<li id="root-0" class="folder" data-service_group_id="0">Услуги
								{call name=service_tree group=$service_group}
								</li>
							</ul>
						</div>
					</div>

				</div>

				<!-- splitter will be here -->

				<div name="edit_page_container" class="scrollable">
				</div>			
			</div>	<!-- /modal-body -->

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_add" type="button" class="btn btn-primary btn-ok" disabled value="Добавить в тариф" />
							<input name="btn_close" type="button" class="btn btn-close" value="Отмена" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
