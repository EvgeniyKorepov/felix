<div id="{$win_id}" class="window modal-window" ctl="link_card_form">
	<div class="modal-dialog modal-md3" style="min-width: 1100px">
		<div class="modal-content">
		<form name="fm_link">
			<input name="link[id]" type="hidden" value="{$link.id}" />
			<input name="__trim_input" type="hidden" value="1" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title" style="display:inline">
				Карточка соединения 
					<span name="link_descr" style="margin-left:20px">
						{if $p0_device.name != ''}{$p0_device.name}{else}{$p0_device.ip}{/if}
						{if $link.p0_name != ''} : {$link.p0_name}{/if} - 
						{if $p1_device.name != ''}{$p1_device.name}{else}{$p1_device.ip}{/if}
						{if $link.p1_name != ''} : {$link.p1_name}{/if}
					</span>
				</h4>
				<a name="btn_edit" style="margin-left:60px"><i class="fa fa-pencil-square-o" style="margin-right:8px;"></i>Редактировать</a>
			</div>

			<div class="modal-body" style="padding-bottom: 0;">
				
				<ul class="nav nav-tabs">
					<li name="add_graph" class="pull-right"><a class="btn btn-link dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false"><i class="fa fa-plus fa-green"></i>Добавить график</a>
						<ul class="dropdown-menu">
						</ul>
					</li>
				</ul>
	
				<div class="tab-content tab-content-frame" style="padding-top:10px;min-height:50vh">
				</div>
				
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
