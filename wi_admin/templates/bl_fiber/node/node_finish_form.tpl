{function name=map_tree}
	{foreach $group|@sortby:"name" as $g}
	<optgroup label="{$g.name|escape}">
		{call name=map_tree group=$g.map_group map=$g.map}
	</optgroup>
	{/foreach}
	{foreach $map as $m}
	<option value="{$m.id}" map_name="{$m.name|escape}"
		{if $node.map_id == $m.id}selected{/if}
		>{$m.name}{if $m.comment} {literal}{{/literal}{$m.comment}{literal}}{/literal}{/if}</option>
	{/foreach}
{/function}

<div class="window" ctl="node_finish_form">
	<div class="modal-dialog modal-md1">
		<div class="modal-content">
			<form name="fm_node">
				<input name="node[id]" type="hidden" value="{$node.id}" />
				<input name="get_connection_info" type="hidden" value="0" />
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Конечное подключение
					</h4>
				</div>
	
				<div class="modal-body form-horizontal form-inner">
	
					<div class="row">		
						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-xs-4 control-label">Тип</label>
								<div class="col-xs-8">
									<select name="node[node_type_id]" class="form-control">
										{foreach $node_type as $nt}
										{if $nt.id == 401}
											<option value="{$nt.id}"
											{if $nt.id == $node.node_type_id}selected{/if}
											>{$nt.name}</option>
										{/if}
										{/foreach}
									</select>
								</div>
							</div>

							<div class="form-group">
								<label class="col-xs-4 control-label">Обозначение</label>
								<div class="col-xs-8">
									<input name="node[name]" type="text" class="form-control" value="{$node.name|escape}"
									>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-xs-4 control-label">Схема ВОЛС</label>
								<div class="col-xs-8">
									<select name="node[map_id]" class="form-control">
										{call name=map_tree group=$map_group map=$map}
									</select>
								</div>
							</div>
							
						</div>
					</div>
				
					<div name="connection_frame">
						{include file="bl_fiber/node/connection_table.tpl"}
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
							<div class="pull-right panel-std-btn">
								<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
								<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
							</div>
						</div>
					</div>
				</div>	<!-- /modal-footer -->
	
			</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
