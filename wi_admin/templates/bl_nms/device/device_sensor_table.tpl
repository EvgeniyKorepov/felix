<table class="table table-striped table-hover" style="margin-bottom:0;border-top: 3px solid #ddd; border-bottom: 3px solid #ddd;"
	   device_state="{$device.state}" device_state_name="{$sensor_state[$device.state]}" 
>
	<tbody>
		<tr style="display: none"></tr>
		{foreach $device_sensor as $ds}
		<tr>
			<td width="30%">Сенсор &quot;{$ds.sensor.name}&quot;:</div></td>
			<td><div class="pull-left"><i class="fa fa-circle fa-device-state" state="{$ds.state}"></i>{$sensor_state[$ds.state]}</div></td>
		</tr>
		{/foreach}
	</tbody>
</table>
