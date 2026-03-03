{function name=admin_tree}
	{if $group || $admin}
	<ul>
		{foreach $group as $g}
		<li id="admin_group_id-{$g.id}" data-admin_group_id="{$g.id}" data-position="0" class="folder">
			{$g.name|escape}{if $g.comment} <i>{$g.comment}</i>{/if}
			{call name=admin_tree group=$g.admin_group admin=$g.admin}
		</li>
		{/foreach}
		{foreach $admin as $t}
		<li data-admin_id="{$t.id}" data-position="{$t.position}" {if $admin_used[$t.id] == 1}class="selected"{/if}>
			{$t.name}{if $t.comment} <i>{$t.comment}</i>{/if}
		</li>
		{/foreach}
	</ul>
	{/if}

{/function}


<div id="{$win_id}" class="window" ctl="report_admin_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Отчет &laquo;{$report.name|escape}&raquo;
				</h4>
			</div>

			<div class="modal-body" style="min-height:70vh">

				<form name="fm_report_admin" class="form-horizontal scrollable">
					<input name="report_id" type="hidden" value="{$report_id}" />
					<input name="admin_list" type="hidden" value="" />

					<div class="form-group" style="padding: 15px 15px 15px 15px;border-bottom: 1px solid #e5e5e5;background-color: #e3f6ff;margin-top: -15px;">
						Выберите администраторов для которых будет доступен отчет <b>&laquo;{$report.name|escape}&raquo;</b>
					</div>
					
					<div class="form-group">
						<div name="tree">
							<ul id="treeData" style="display:none;">
								<li id="root-0" class="folder" data-service_group_id="0">Администраторы
								{call name=admin_tree group=$admin_group admin=$admin}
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
