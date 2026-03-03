{$win_id='24242d10-735e-11ea-ba45-35038ac41091'}

<form name="fm_sensor" class="form-horizontal" id="{$win_id}">
	<input name="sensor[id]" type="hidden" value="{$sensor.id}" />
	<input name="__trim_input" type="hidden" value="1"  />

	<div class="catalog-page-header">
		{if $sensor.id}
			Сенсор &laquo;<span name="label_sensor_name">{$sensor.name|escape}</span>&raquo;
		{else}
			Добавление нового сенсора
		{/if}
	</div>

	<ul name="sensor_tablist" class="nav nav-tabs">
		<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_common]">Общие настройки</a></li>
		<!--li><a data-toggle="tab" data-target="#{$win_id} [name=tab_notify]">Уведомления</a></li-->
	</ul>
	
	<div class="tab-content tab-content-frame">

		<div class="tab-pane" name="tab_common" style="padding-top:30px">

			<div class="form-group">
				<label class="col-xs-4 control-label">Название</label>
				<div class="col-xs-8">
					<input name="sensor[name]" type="text" class="form-control" value="{$sensor.name|escape}">
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Комментарий</label>
				<div class="col-xs-8">
					<input name="sensor[comment]" type="text" class="form-control" value="{$sensor.comment|escape}">
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Статус события</label>
				<div class="col-xs-8">
					<select name="sensor[alert_state]" class="form-control" >
						{foreach $sensor_state as $id => $name}
							{if $id <= 0}
							<option value="{$id}" {if $sensor.alert_state == $id}selected{/if}>{$name}</option>
							{/if}
						{/foreach}
					</select>
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Название события</label>
				<div class="col-xs-8">
					<input name="sensor[alert_name]" type="text" class="form-control" value="{$sensor.alert_name|escape}">
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Отправка уведомлений</label>
				<div class="col-xs-8">
					<select name="sensor[data][notifier]" multiple="multiple" class="form-control multiselect">
					{foreach $notifier as $id => $n}
						{if $n.active || $sensor.data.notifier[$id]}
						<option value="{$id}" {if $sensor.data.notifier[$id]}selected{/if}>{$n.name}</option>
						{/if}
					{/foreach}		
					</select>
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Тип сенсора</label>
				<div class="col-xs-8">
					<select name="sensor[sensor_type]" class="form-control" >
						{foreach $sensor_type as $id => $name}
							<option value="{$id}" {if $sensor.sensor_type == $id}selected{/if} {if $id > 2}disabled{/if}>{$name}</option>
						{/foreach}
					</select>
				</div>
			</div>

			<div sensor_type="1" name="ICMP" style="{if $sensor.sensor_type != 1}display:none{/if}" >

				<div class="form-group">
					<label class="col-xs-4 control-label">Размер данных (байт)</label>
					<div class="col-xs-4">
						<input name="sensor[data][payload_size]" type="text" class="form-control" placeholder="4" value="{$sensor.data.payload_size}"
						validate="integer,non-negative,max-value:65507"
						>
					</div>
				</div>

				<div class="form-group">
					<label class="col-xs-4 control-label">Размер пакета (байт)</label>
					<div class="col-xs-4">
						<input name="icmp_packet_size" type="text" class="form-control" disabled value="{if $sensor.data.payload_size == ''}{4+28}{else}{$sensor.data.payload_size+28}{/if}">
					</div>
				</div>

				<div class="form-group">
					<label class="col-xs-4 control-label">TTL</label>
					<div class="col-xs-4">
						<input name="sensor[data][ttl]" type="text" class="form-control" placeholder="64" value="{$sensor.data.ttl}"
						validate="integer,positive"
						>
					</div>
				</div>

				<div class="form-group">
					<label class="col-xs-4 control-label">Таймаут [мс]</label>
					<div class="col-xs-4">
						<input name="sensor[data][timeout]" type="text" class="form-control" placeholder="1000" value="{$sensor.data.timeout}"
						validate="integer,positive"
						>
					</div>
				</div>

				<div class="form-group">
					<label class="col-xs-4 control-label">Число попыток</label>
					<div class="col-xs-4">
						<input name="sensor[data][retry_count]" type="text" class="form-control" placeholder="3" value="{$sensor.data.retry_count}"
						validate="integer,positive">
					</div>
				</div>

				<div class="form-group">
					<label class="col-xs-4 control-label">Период опроса [сек]</label>
					<div class="col-xs-4">
						<input name="sensor[data][poll_period]" type="text" class="form-control" placeholder="30" value="{$sensor.data.poll_period}"
						validate="integer,positive">
					</div>
				</div>

			</div>

			<div sensor_type="2" name="SNMP" style="{if $sensor.sensor_type != 2}display:none{/if}" >

				<div class="form-group">
					<label class="col-xs-4 control-label">Период опроса [сек]</label>
					<div class="col-xs-4">
						<input name="sensor[data][poll_period]" type="text" class="form-control" placeholder="30" value="{$sensor.data.poll_period}"
						validate="integer,positive">
					</div>
				</div>

				<div class="catalog-section-header2">Условие срабатывания сенсора</div>		

				<div class="form-group">
					<label class="col-xs-4 control-label">OID</label>
					<div class="col-xs-8">
						<input name="sensor[data][oid]" type="text" class="form-control" value="{$sensor.data.oid}">
					</div>
				</div>

				<div class="form-group">
					<label class="col-xs-4 control-label">Оператор сравнения</label>
					<div class="col-xs-8">
						<select name="sensor[data][op]" class="form-control">
							<option {if $sensor.data.op == "=="}selected{/if} value="==">== (равно)</option>
							<option {if $sensor.data.op == "!="}selected{/if} value="!=">!= (не равно)</option>
							<option {if $sensor.data.op == "<"}selected{/if} value="<">&lt; (меньше)</option>
							<option {if $sensor.data.op == "<="}selected{/if} value="<=">&lt;= (меньше или равно)</option>
							<option {if $sensor.data.op == ">"}selected{/if} value=">">&gt; (больше)</option>
							<option {if $sensor.data.op == ">="}selected{/if} value=">=">&gt;= (больше или равно)</option>
						</select>
					</div>
				</div>

				<div class="form-group">
					<label class="col-xs-4 control-label">Значение</label>
					<div class="col-xs-8">
						<input name="sensor[data][value]" type="text" class="form-control" value="{$sensor.data.value}">
					</div>
				</div>

			</div>

			<div sensor_type="3" name="TCP" style="{if $sensor.sensor_type != 3}display:none{/if}" >
				TCP
			</div>

			<div sensor_type="4" name="UDP" style="{if $sensor.sensor_type != 4}display:none{/if}" >
				UDP
			</div>
		
		</div>
		
		<div class="tab-pane" name="tab_notify" style="padding-top:30px">
			NOTIFY
		</div>

	</div>

	
	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $sensor.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$sensor.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данный сенсор ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
	