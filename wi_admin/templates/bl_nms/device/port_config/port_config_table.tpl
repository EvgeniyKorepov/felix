<table class="table table-frame table-striped">
	<thead>
	<tr>
		<td style="width:200px">№ порта</td><td style="width:300px">Назначение порта</td><td>VLAN</td><td style="width:1px"><input name="all_ports" type="checkbox"></td>
	</tr>
	</thead>
	<tbody>
		{foreach $device.port_config as $c}
		<tr>
			<td name="number" number="{$c.number}" if_index="{if $c.if_index != ''}{$c.if_index}{else}{$c.connection_if_index}{/if}"
				connection_if_index="{$c.connection_if_index}"
				pon_rack="{$c.pon_rack}" pon_slot="{$c.pon_slot}" pon_port="{$c.pon_port}" pon_onu_vlan="{$c.pon_onu_vlan}">
				<span>{$c.number}</span><i class="comment"></i><a edit_port><i class="fa fa-pencil"></i></a>
			</td>
			<td style="padding: 3px 8px;">
				<select name="usage" class="form-control">
					{foreach $port_usage as $id => $u}
					<option value="{$id}" {if $id == $c.usage}selected{/if}>{$u.name|escape}</option>
					{/foreach}
				</select>
			</td>
			<td name="vlan" vlan='{$c.vlan|@json_encode}'></td>
			<td><input name="cb_port" type="checkbox"></td>
		</tr>
		{/foreach}
	</tbody>
</table>
