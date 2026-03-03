{function name=material_tree}
	{if $group}
	<ul>
		{foreach $group as $g}
		<li id="material_group_id-{$g.id}" data-material_group_id="{$g.id}" class="folder">
			{$g.name|escape}{if $g.comment} <i>{$g.comment}</i>{/if}
			{call name=material_tree group=$g.material_group}
		</li>
		{/foreach}
	</ul>
	{/if}

{/function}


<div id="{$win_id}" class="window" ctl="task_material_catalog_form">
	<div class="modal-dialog modal-md3">
		<div class="modal-content">

			<input name="task_id" type="hidden" value="{$task_id}" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Добавление учитываемых расходных материалов в список
				</h4>
			</div>

			<div class="modal-body" style="min-height:50vh">

				<div class="form-horizontal scrollable" style="float:left">

					<div class="form-group">
						<div name="tree">
							<ul id="treeData" style="display:none;">
								<li id="root-0" class="folder" data-material_group_id="0">Типы расходных материалов
								{call name=material_tree group=$material_group}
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
							<input name="btn_add" type="button" class="btn btn-primary btn-ok" disabled value="Добавить" />
							<input name="btn_close" type="button" class="btn btn-close" value="Отмена" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
