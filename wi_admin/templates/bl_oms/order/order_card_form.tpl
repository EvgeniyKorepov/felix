{include file="common/i18n/i18n.tpl"}
<div id="{$win_id}" class="window modal-fullscreen" ctl="order_card_form" >

	<div class="modal-dialog">
		<div class="modal-content">
			<form name="fm_order">
				<input name="order_id" type="hidden" value="{$order.id}" />		
			</form>
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title" style="display:inline">Заявка № <span name="order_id">{$order.id}</span> - {$order.order_type.name}</h4>
			</div>

			<div class="modal-body form-horizontal">
				<ul name="customer_tablist" class="nav nav-tabs" style="margin-top:-60px;">
					<li name="refresh_order" class="pull-right"><a class="btn btn-link" style="border-bottom: 1px"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
				</ul>
				
				<div class="row" style="padding:30px">
					<div class="col-lg-6 col-md-12 form-section">
						<div class="form-section-name">Параметры заявки</div>

						<div class="form-group">
							<div name="order_info_block" class="col-xs-12" >
								{include file="bl_oms/order/order_info_block.tpl"}
							</div>
							{if $order_task || $work_order}
							<div name="order_comment_block" class="col-xs-12" >
								{include file="bl_oms/order/order_comment_block.tpl"}
							</div>
							{/if}
						</div>
					</div>
					
					{if !$order_task}
					<div class="col-lg-6 col-md-12 form-section">
						
							<a name="add_task" class="pull-right" style="font-size: 14px; position: relative; bottom:-10px; height: 0; z-index:1">
								<i class="fa fa-plus fa-green" style="margin-right:8px;"></i> Добавить работу
							</a>
						
						
						{if !$work_order}
						<div class="form-section-name">&nbsp;</div>
						<div class="form-group">
							<div name="order_comment_block" class="col-xs-12" >
								{include file="bl_oms/order/order_comment_block.tpl"}
							</div>
						</div>
						{/if}
					</div>
					{/if}

					{if $order_task}
					<div class="col-lg-6 col-md-12 form-section">
						<div class="form-section-name">Список работ</div>
						{include file="bl_oms/order/order_task_block.tpl"}
					</div>
					{/if}
					
					{if $work_order}
					<div class="col-lg-6 col-md-12 form-section">
						<div class="form-section-name">Заказ-наряды</div>
						{include file="bl_oms/order/order_wo_block.tpl"}
					</div>
					{/if}
					
				
				</div>

	
			</div>	<!-- /modal-body -->

		</div>  <!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
	
</div>
