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


<div id="{$win_id}" class="window" ctl="contract_tariff_catalog_form">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">

			<input name="contract_id" type="hidden" value="{$contract_id}" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Добавление тарифов в список доступных по договору
				</h4>
			</div>

			<div class="modal-body" style="min-height:50vh">

				<div class="form-horizontal" style="position:relative;float:left">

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

				<div class="form-horizontal" name="edit_page_container">
				</div>			
			</div>	<!-- /modal-body -->

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="form-inline">
							<div class="form-group" style="margin-right: 20px;">
								<label class="control-label">Группа учетных записей</label>
						
								<select name="contract_tariff[account_group_id]" class="form-control">
									<option value="0">не задана</option>
									{foreach $account_group as $ag}
									<option value="{$ag.id}">{$ag.name}</option>
									{/foreach}
								</select>
							</div>
							<input name="btn_add" type="button" class="btn btn-primary btn-ok" disabled value="Добавить в список доступных" />
							<input name="btn_close" type="button" class="btn btn-close" value="Отмена" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
