{function name=tariff_tree}
	{if $group}
	<ul>
		{foreach $group|@sortby:"name" as $g}
		{if !$g.hidden}
		<li id="tariff_group_id-{$g.id}" data-tariff_group_id="{$g.id}" class="folder">
			{$g.name|escape}{if $g.comment} <i>{$g.comment}</i>{/if}
			{call name=tariff_tree group=$g.tariff_group}
		</li>
		{/if}
		{/foreach}
	</ul>
	{/if}

{/function}


<div id="{$win_id}" class="window" ctl="pricelist_tariff_catalog_form">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">

			<input name="pricelist_id" type="hidden" value="{$pricelist_id}" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $personal_pricelist}
				Добавление тарифов в персональный прайс-лист
				{else}
				Добавление тарифов в прайс-лист
				{/if}
				</h4>
			</div>

			<div class="modal-body" style="min-height:70vh">

				<div class="form-horizontal scrollable" style="float:left">

					<div class="form-group">
						<div name="tree">
							<ul id="treeData" style="display:none;">
								<li id="root-0" class="folder" data-tariff_group_id="0">Тарифы
								{call name=tariff_tree group=$tariff_group}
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
						<div class="form-inline">
							<input name="btn_add" type="button" class="btn btn-primary btn-ok" disabled value="Добавить в прайс-лист" />
							<input name="btn_close" type="button" class="btn btn-close" value="Отмена" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
