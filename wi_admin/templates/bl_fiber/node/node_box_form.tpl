{function name=element_type_tree}
	{if $group || $element_type}
	<ul class="dropdown-menu">
		{foreach $group as $g}
			<li class="dropdown dropdown-submenu" element_type_group_id="{$g.id}">
				<a class="dropdown-toggle" data-toggle="dropdown">{$g.name|escape}{if $g.comment} <i>{$g.comment}</i>{/if}</a>
				{call name=element_type_tree group=$g.element_type_group element_type=$g.element_type}
			</li>
		{/foreach}
		{foreach $element_type as $t}
		
		<li class="menu_handler" element_type_id="{$t.id}">
			<a>{$t.name}{if $t.comment} <i>{$t.comment}</i>{/if}</a>
		</li>
		{/foreach}
	</ul>
	{/if}

{/function}


<div class="window" ctl="node_box_form node_box_binds node_box_links node_box_elements node_box_labels node_box_map">
	<div class="modal-dialog modal-lg" style="min-width:1200px">
		<div class="modal-content">
			<form name="fm_node">
				<input name="node[id]" type="hidden" value="{$node.id}" />
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<button name="btn_maximize" type="button" class="close resize"><i class="fa fa-window-maximize"></i></button>
					<button name="btn_restore" type="button" class="close resize" style="display:none"><i class="fa fa-window-restore"></i></button>
					
					<h4 class="modal-title">
						<span node_type_id="101" {if $node.node_type_id != 101}style="display:none"{/if}
						>Кабельная муфта</span>
						<span node_type_id="102" {if $node.node_type_id != 102}style="display:none"{/if}
						>Узел связи</span>
						<span node_type_id="103" {if $node.node_type_id != 103}style="display:none"{/if}
						>PON-бокс</span>
						<span class="node-changed-marker">*</span>
					</h4>
				</div>
	
				<div class="modal-body form-horizontal node_box_page" style="padding:0;height:auto;background-color:white">
	
					<div class="toolbox">
						<span>
							<input type="button" name="btn_new_link" class="btn btn-close" value="Соединение">
							<input type="button" name="btn_delete" class="btn btn-close" value="Удалить">
							<div name="btn_element" class="dropdown" style="display: inline-block;">
								<button class="btn btn-close dropdown-toggle" type="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
								Элемент
								<span class="caret"></span>
								</button>
								{call name=element_type_tree group=$element_type_group element_type=$element_type}
							</div>
							<input type="button" name="btn_label" class="btn btn-close" value="Текст">
						</span>
						<span style="float:right;padding-right:15px;margin-right: 88px;">
							<input type="button" name="btn_print" class="btn btn-close" value="Печать">
							<input type="button" name="btn_export" class="btn btn-close" value="Экспорт">
						</span>
						<span style="float:right;padding-right:15px;width:177px">
							<div class="btn-group">
								<button name="btn_minus" type="button" class="btn btn-close">
									<i class="fa fa-minus"></i>
								</button>

								<div name="btn_scale" class="btn-group dropdown" style="display: inline-block;">
									<button class="btn btn-close dropdown-toggle" type="button" data-toggle="dropdown" style="background-color:white;width: 90px;">
									<span name="scale" style="padding:0 8px">100%</span>
									<span class="caret"></span>
									</button>
									
									<ul class="dropdown-menu">
										<li class="menu_handler" scale="-1"><a>По ширине</a></li>
										<li role="separator" class="divider"></li>
										<li class="menu_handler" scale="0.5"><a>50%</a></li>
										<li class="menu_handler" scale="0.6"><a>60%</a></li>
										<li class="menu_handler" scale="0.7"><a>70%</a></li>
										<li class="menu_handler" scale="0.8"><a>80%</a></li>
										<li class="menu_handler" scale="0.9"><a>90%</a></li>
										<li class="menu_handler" scale="1"><a>100%</a></li>
									</ul>
								</div>
								
								<button name="btn_plus" type="button" class="btn btn-close">
									<i class="fa fa-plus"></i>
								</button>
							</div>
						</span>
					</div>
					
					
					<div name="active_tooltip" class="tooltip-hidden tooltip" role="tooltip">
					  <div class="tooltip-arrow"></div>
					  <div class="tooltip-inner">
						  <div class="tooltip-header" style="padding-bottom:10px">Оборудование</div>
						  <i class="fa fa-server" style="padding: 0 8px 0 0;color:#5DCB01"></i><span name="element_name"></span><br>
						  порт: <span name="element_port"></span><br><br>
						  <span name="node_type_name"></span>: <span name="node_num"></span><span name="node_name_frame"> (<span name="node_name"></span>)</span><br>
						  <span name="map_name_frame">Схема ВОЛС: <span name="map_name"></span></span>
					  </div>
					</div>
					
					<div name="info_tooltip" class="tooltip-hidden tooltip" role="tooltip">
					  <div class="tooltip-arrow"></div>
					  <div class="tooltip-inner">						  
						  <div class="tooltip-header" style="padding-bottom:10px">Заметки к волокну</div>
						  <div name="local_info_frame">
							  <i class="fa fa-info-circle" style="padding:0 8px;color:#00CF64"></i><span name="local_info"></span><i class="fa fa-arrow-right" style="padding-left:8px"></i>
						  </div>
						  <div name="space_frame" style="height:5px">&nbsp;</div>
						  <div name="remote_info_frame">
						  		<i class="fa fa-info-circle" style="padding:0 8px;color:#006dcf"></i><span name="remote_info"></span><br><br>
							  	<span name="node_type_name"></span>: <span name="node_num"></span><span name="node_name_frame"> (<span name="node_name"></span>)</span><br>
						  		<span name="map_name_frame">Схема ВОЛС: <span name="map_name"></span></span>
						  </div>
					  </div>
					</div>
					
					<div name="error_tooltip" class="tooltip-hidden tooltip" role="tooltip">
					  <div class="tooltip-arrow"></div>
					  <div class="tooltip-inner">
						  <div class="tooltip-header" style="padding-bottom:10px">Ошибка</div>
						  <i class="fa fa-exclamation-triangle" style="padding: 0 8px 0 0;color:#E3002A"></i><span name="errstr"></span>
					  </div>
					</div>
					
					
					<div class="svg_frame">
						<div class="node_box_info">
							{include file="bl_fiber/node/node_box_info_table.tpl"}
						</div>

						<svg>
						</svg>
					</div>
					
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
							<div class="pull-right panel-std-btn">
								<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
								<input name="btn_apply" type="button" class="btn btn-close" value="Применить" />
								<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" 
									   confirm="Данные были изменены. Сохранить изменения ?"
									   buttons='["Да","Нет"]'
									   />
							</div>
						</div>
					</div>
				</div>	<!-- /modal-footer -->
	
			</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
