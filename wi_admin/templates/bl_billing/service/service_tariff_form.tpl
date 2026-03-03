{function name=tariff_tree}
	{if $group || $tariff}
	<ul>
		{foreach $group|@sortby:"name" as $g}
		{if !$g.hidden}
		<li id="tariff_group_id-{$g.id}" data-tariff_group_id="{$g.id}" data-position="0" class="folder">
			{$g.name|escape}{if $g.comment} <i>{$g.comment}</i>{/if}
			{call name=tariff_tree group=$g.tariff_group tariff=$g.tariff}
		</li>
		{/if}
		{/foreach}
		{foreach $tariff as $t}
		<li data-tariff_id="{$t.id}" data-position="{$t.position}" {if $tariff_used[$t.id] == 1}class="selected"{/if}>
			{$t.name|escape}{if $t.comment} <i>{$t.comment}</i>{/if}
		</li>
		{/foreach}
	</ul>
	{/if}

{/function}


<div id="{$win_id}" class="window" ctl="service_tariff_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Услуга &laquo;{$service.name|escape}&raquo;
				</h4>
			</div>

			<div class="modal-body" style="min-height:70vh">

				<form name="fm_service_tariff" class="form-horizontal scrollable">
					<input name="service_id" type="hidden" value="{$service_id}" />
					<input name="tariff_list" type="hidden" value="" />

					<div class="form-group" style="padding: 15px 15px 15px 15px;border-bottom: 1px solid #e5e5e5;background-color: #e3f6ff;margin-top: -15px;">
						Выберите тарифы в которых доступна услуга <b>&laquo;{$service.name|escape}&raquo;</b>
					</div>
					
					<div class="form-group">
						<div name="tree">
							<ul id="treeData" style="display:none;">
								<li id="root-0" class="folder" data-service_group_id="0">Тарифные планы
								{call name=tariff_tree group=$tariff_group tariff=$tariff}
								</li>
							</ul>
						</div>
					</div>

				</form>

			</div>	<!-- /modal-body -->

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_apply" type="button" class="btn btn-primary btn-ok" value="Применить" />
							<input name="btn_close" type="button" class="btn btn-close" value="Отмена" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
