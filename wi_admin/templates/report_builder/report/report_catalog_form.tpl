{function name=report_tree}
	{if $group || $report}
	<ul>
		{foreach $group as $g}
		<li id="report_group_id-{$g.id}" data-report_group_id="{$g.id}" data-position="0" class="folder">
			{$g.name|escape}{if $g.comment} <i>{$g.comment}</i>{/if}
			{call name=report_tree group=$g.report_group report=$g.report}
		</li>
		{/foreach}
		{foreach $report as $t}
		<li data-report_id="{$t.id}" data-position="{$t.position}">
			{$t.name}{if $t.comment} <i>{$t.comment}</i>{/if}
		</li>
		{/foreach}
	</ul>
	{/if}

{/function}

<div id="{$win_id}" class="window modal-fullscreen" ctl="report_catalog_form" >

	<div class="modal-dialog">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Конструктор отчетов</h4>
				
			</div>

			<div class="modal-body">
				<div class="form-horizontal" style="min-height:70vh;{if !$admin_session.admin_priv['REPORT_BUILDER.REPORT.SET']}min-width: 306px;{/if}">
					<div class="form-inline">
						{if $admin_session.admin_priv['REPORT_BUILDER.REPORT.SET']}
						<input name="splitter_limit" type="hidden" value="400">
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
							  <li name="add_report_group"><a>Добавить группу отчетов</a></li>
							  <li name="add_report"><a>Добавить отчет</a></li>
							</ul>
						</div>
						{else}
						<input name="splitter_limit" type="hidden" value="200">
						<div class="input-group" style="width:300px; padding-right:20px">
							<span class="input-group-addon">
								<i class="fa fa-search"></i>
							</span>						  
							<input name="search" type="text" class="form-control search-text" style="width:100% !important">
							<span class="input-group-addon" name="reset_search">
								<i class="fa fa-trash-o"></i>
							</span>
						</div>
						{/if}
					</div>

					<div class="form-group">
						<div name="tree" class="fancytree-fullscreen-height">
							<ul id="treeData" style="display:none;">
								<li id="root-0" class="folder" data-report_group_id="0">Отчеты
								{call name=report_tree group=$report_group report=$report}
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