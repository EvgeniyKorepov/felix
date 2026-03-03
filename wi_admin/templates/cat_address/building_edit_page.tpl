<form name="fm_building" class="form-horizontal" >
	<input name="building[id]" type="hidden" value="{$building.id}" />
	<input name="__trim_input" type="hidden" value="1" />

	<div class="catalog-page-header">
		{if $building.id}
			{if $building.city.name}<span name="label_city_name">{$building.city.name|escape}</span>{/if}{if $building.street.name != ''
			}, <span name="label_street_name">{$building.street.name|escape}</span>{/if}{if $building.name != ''
			}, <span name="label_building_name">{$building.name|escape}</span>{/if}
		{else}
			Добавление нового дома
		{/if}
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Улица</label>
		<div class="col-xs-8">
			<select name="building[street_id]" class="form-control">
				{foreach $street as $s}
				<option value="{$s.id}" {if $building.street_id == $s.id}selected{/if}>{$s.name}</option>
				{/foreach}
			</select>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Номер дома</label>
		<div class="col-xs-3">
			<input name="building[data][number]" type="text" class="form-control" value="{$building.data.number|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Корпус</label>
		<div class="col-xs-3">
			<input name="building[data][korpus]" type="text" class="form-control" value="{$building.data.korpus|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Строение</label>
		<div class="col-xs-3">
			<input name="building[data][stroenie]" type="text" class="form-control" value="{$building.data.stroenie|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Владение</label>
		<div class="col-xs-3">
			<input name="building[data][vladenie]" type="text" class="form-control" value="{$building.data.vladenie|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Обозначение</label>
		<div class="col-xs-3">
			<input name="building[data][oboznachenie]" type="text" class="form-control" value="{$building.data.oboznachenie|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label"></label>
		<div class="col-xs-3">
			<div class="checkbox" style="margin:15px 0">
				<label>
					<input name="building[connected]" type="hidden" value="0" >
					<input name="building[connected]" type="checkbox" {if $building.connected}checked="checked"{/if} value="1"
					>Подключен
				</label>
			</div>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<textarea name="building[comment]" type="text" class="form-control">{$building.comment}</textarea>
		</div>
	</div>
	
	{if $building_extra_fields}
		{foreach $building_extra_fields as $id => $f}
			<div class="form-group">
				<label class="col-xs-4 control-label">{$f.label}</label>
				<div class="col-xs-8">
					{if $f.type == 'select'}
						<select name="building[data][{$id}]" class="form-control" >
							{foreach $f.options as $opt}
								<option value="{$opt.value}"
									{if $building.data[$id] == $opt.value}selected{/if}
								>{$opt.label}</option>
							{/foreach}
						</select>
					{/if}
				</div>
			</div>
		{/foreach}
	{/if}

	{if $address}
	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-section-header">Точки монтажа оборудования</div>
		</div>
	</div>


	<table class="table table-frame table-hover">
		<thead>
			<tr>
				<td style="width:150px">Тип</td><td style="width:150px">Номер</td><td>Размещение</td><td style="width:16px"></td>
			</tr>
		</thead>
		<tbody name="mountpoint_table_container">
			{foreach $address as $a}
			<tr>
				<td>{$address_type[$a.address_type].name}</td>
				<td>{$a.number}</td>
				<td>
					{if $a.entrance != ''}подъезд {$a.entrance}{if $a.floor}, {/if}{/if}{if $a.floor == -1}подвал {/if}{if $a.floor == -2}чердак {/if}{if $a.floor > 0}этаж {$a.floor}{/if}
				</td>
				<td><a name="edit_mountpoint" address_id="{$a.id}" class="pull-right"
				><i class="fa fa-pencil"></i></a></td>
			</tr>
			{/foreach}
		</tbody>
	</table>
	{/if}

	<div class="row">
		<div class="col-sm-12">

			<a {if $building.id}name="add_mountpoint"{/if} class="btn-link {if !$building.id}disabled{/if}" >
				<i class="fa fa-plus fa-green"></i>Добавить точку монтажа оборудования
			</a>

		</div>
	</div>



	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $building.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$building.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данный дом ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>


</form>




	