<div class="form-group">
	<label class="col-xs-5 control-label">Объект</label>
	<div class="col-xs-7">
		<select name="operation_history[object_type]" type="text" class="form-control" >
			<option value="">любой</option>
			{if $object_type}
				{$object_type|@asort}
				{foreach $object_type as $id => $ot}
				<option value="{$id}">{$ot}</option>
				{/foreach}
			{/if}
		</select>
	</div>
</div>

<div class="form-group">
	<label class="col-xs-5 control-label">Операция</label>
	<div class="col-xs-7">
		<select name="operation_history[cmd_name]" type="text" class="form-control" >
			<option value="">любая</option>
			{if $operation}
				{$operation|@asort}
				{foreach $operation as $id => $o}
				<option value="{$id}">{$o}</option>
				{/foreach}
			{/if}
		</select>
	</div>
</div>
