
{if $connection_type_id == ''}{$connection_type_id= $connection.connection_type}{/if}

{$ct= $connection_type[$connection_type_id]}
{foreach $ct.params as $p}
<div class="form-group">
	<label class="col-xs-5 control-label">{$p.label}</label>
	<div class="col-xs-7">
		{if $p.id == 'sw_name+port'}
			<div class="input-group">
				<input name="connection[data][sw_ip]" type="hidden" value="{$connection.data['sw_ip']}">
				
				<input name="connection[data][sw_name]" type="text" class="form-control" value="{$connection.data['sw_name']}" style="width: 66%;float: left;background-color: #fff;" readonly>
				<span class="input-group-addon" style="padding:6px 2px;position: relative;float: left;width: 4%;height: 30px;font-weight: bold;">:</span>
				<input name="connection[data][sw_port]" type="text" class="form-control" value="{$connection.data['sw_port']}" style="width: 30%;float: left;background-color: #fff;" readonly>
				<span class="input-group-btn">
					<button type="button" class="btn btn-default" name="ip_port_select" {*if !$module['bl_nms']}disabled{/if*} >
						<i class="fa fa-search"></i>
					</button>
				</span>
			</div>
		{else if $p.id == 'sw_ip+port'}
			<div class="input-group">
				<input name="connection[data][sw_ip]" type="text" class="form-control" value="{$connection.data['sw_ip']}" style="width: 66%;float: left;background-color: #fff;">
				<span class="input-group-addon" style="padding:6px 2px;position: relative;float: left;width: 4%;height: 30px;font-weight: bold;">:</span>
				<input name="connection[data][sw_port]" type="text" class="form-control" value="{$connection.data['sw_port']}" style="width: 30%;float: left;background-color: #fff;">
				<span class="input-group-btn">
					<button type="button" class="btn btn-default" name="ip_port_select" {*if !$module['bl_nms']}disabled{/if*} >
						<i class="fa fa-search"></i>
					</button>
				</span>
			</div>
		{else if $p.id == 'connection_sw'}
			<input type="text" class="form-control" readonly value="{if $connection.data['bras_port']!=''}{$connection.data['bras_port']}:{/if}{if $connection.data['s_vlan']!=''}{$connection.data['s_vlan']}-{/if}{$connection.data['c_vlan']}">
		{else if $p.id == 'sw_port_used'}
			<input name="sw_port_used" type="text" class="form-control" readonly value="" >
		{else if $p.id == 'sw_ip'}
			<div class="input-group">
				<input name="connection[data][{$p.id}]" type="text" class="form-control" value="{$connection.data[$p.id]}" 
					 placeholder="{$p.placeholder}"
					 {if $p.validate}validate="{$p.validate}"{/if} >
				<span class="input-group-btn">
					<button type="button" class="btn btn-default" name="ip_select" >
						<i class="fa fa-search"></i>
					</button>
				</span>
			</div>
		{else}
			<input name="connection[data][{$p.id}]" type="text" class="form-control" value="{$connection.data[$p.id]}" 
				 placeholder="{$p.placeholder}"
				 {if $p.validate}validate="{$p.validate}"{/if} >
		{/if}
	</div>
</div>
{/foreach}
