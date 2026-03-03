{include file="common/i18n/i18n.tpl"}

{$wcw=$admin_settings.work_calendar_worker}

{function name=worker_tree}
	{if $group || $worker}
	<ul>
		{foreach $group as $g}
		<li class="folder">
			{$g.name|escape}{if $g.comment} <i>{$g.comment}</i>{/if}
			{call name=worker_tree group=$g.worker_group worker=$g.worker}
		</li>
		{/foreach}
		{foreach $worker as $w}
		<li data-id="{$w.id}" {if $wcw != '' && in_array($w.id, $wcw)}class="selected"{/if} >
			{$w.name}{if $w.comment} <i>{$w.comment}</i>{/if}
		</li>
		{/foreach}
	</ul>
	{/if}

{/function}

<div id="{$win_id}" class="window {if $work_order.id == ''}modal-fullscreen{else}top{/if}" ctl="work_calendar_form" >

	<div class="modal-dialog {if $work_order.id != ''}modal-lg{/if}" {if $work_order.id != ''}style="height:100%;width:98vw"{/if}>
		<div class="modal-content" {if $work_order.id != ''}style="height:100%"{/if}>

			<div class="modal-header" {if $work_order.id == ''}style="padding: 0"{/if}>
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title" style="display:none">Календарь работ</h4>
				
			</div>

			<div class="modal-body">
				<div class="form-horizontal" style="min-width: 306px;">
					<input type="hidden" name="work_order[id]" value="{$work_order.id}">
					{$work_order_status_id=$work_order.work_order_status_id}
					{if !$work_order_status_id}{$work_order_status_id= 0}{/if}
					<input name="order[address][name]" type="hidden" value='<i class="fa fa-circle work_order-status-{$work_order_status_id}"></i>{$order.address.name}' />
					<!--input type="hidden" name="calendar_date" value="{$calendar_date}"-->
					
					<div class="form-group">
						<div name="calendar_date_inline" style="width: 304px;height: 248px;"></div>
					</div>

					<div class="form-group">
						<div name="tree" class="fancytree-fullscreen-height" style="height: calc(100vh - 400px);">
							<ul id="treeData" style="display:none;">
								<li id="root-0" class="folder" data-worker_group_id="0">Ответственные
								{call name=worker_tree group=$worker_group worker=$worker}
								</li>
							</ul>
						</div>
					</div>

				</div>

				<!-- splitter will be here -->

				<div name="work_calendar_page" >
					{include file="bl_oms/work_calendar/work_calendar_page.tpl"}
				</div>
			</div>	<!-- /modal-body -->

		</div>  <!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
