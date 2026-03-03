{$element_class_id= $element_type.element_class_id}

<!-- =============================================================================================== -->
{if $element_class_id == 101}
<div element_class_id="101">
	{$in= $element_type.data.in}
	<table name="in" class="table table-bordered table-striped" style="width:100%">
		<tr>
			<td colspan="4">Входы<!--i a name="add_in" class="btn-link pull-right"><class="fa fa-plus fa-green"></i>Добавить</a--></td>
		</tr>
		<tr>
			<td>Номер</td>
			<td>Обозначение</td>
			<td colspan="2">Цвет</td>
		</tr>
		{foreach $in as $p}
		<tr index="{$p@index+1}">
			<td>{$p@index+1}</td>
			<td><input class="form-control" name="name" value="{$p.name}" placeholder="{$p@index+1}"></td>
			<td>
				<select color_select class="form-control">
					<option value="" fcolor="white" style="background-color:white"></option>
					{foreach $fiber_color as $id => $fc}
					{if $fc.active}
					<option {if $id == $p.color}selected{/if} value="{$id}" fcolor="{$fc.color}" style="background-color:{$fc.color}">{$fc.name}</option>
					{/if}
					{/foreach}
				</select>
			</td>
			<td></td>
		</tr>
		{/foreach}
	</table>

	{$out= $element_type.data.out}
	<table name="out" class="table table-bordered table-striped" style="width:100%">
		<tr>
			<td colspan="4">Выходы<a name="add_out" class="btn-link pull-right"><i class="fa fa-plus fa-green"></i>Добавить</a></td>
		</tr>
		<tr>
			<td>Номер</td>
			<td>Обозначение</td>
			<td colspan="2">Цвет</td>
		</tr>
		{foreach $out as $p}
		<tr index="{$p@index+1}">
			<td>{$p@index+1}</td>
			<td><input class="form-control" name="name" value="{$p.name}" placeholder="{$p@index+1}"></td>
			<td>
				<select color_select class="form-control">
					<option value="" fcolor="white" style="background-color:white"></option>
					{foreach $fiber_color as $id => $fc}
					{if $fc.active}
					<option {if $id == $p.color}selected{/if} value="{$id}" fcolor="{$fc.color}" style="background-color:{$fc.color}">{$fc.name}</option>
					{/if}
					{/foreach}
				</select>
			</td>
			<td style="width:1px"><a name="remove_fiber" class="pull-right" ><i class="fa fa-remove"></i></a></td>
		</tr>
		{/foreach}
	</table>

</div>
{/if}

<!-- =============================================================================================== -->
{if $element_class_id == 102}
<div element_class_id="102">
	{$in= $element_type.data.in}
	<table name="in" class="table table-bordered table-striped" style="width:100%">
		<tr>
			<td colspan="4">Входы<!--i a name="add_in" class="btn-link pull-right"><class="fa fa-plus fa-green"></i>Добавить</a--></td>
		</tr>
		<tr>
			<td>Номер</td>
			<td>Обозначение</td>
			<td colspan="2">Цвет</td>
		</tr>
		{foreach $in as $p}
		<tr index="{$p@index+1}">
			<td>{$p@index+1}</td>
			<td><input class="form-control" name="name" value="{$p.name}" placeholder="{$p@index+1}"></td>			
			<td>
				<select color_select class="form-control">
					<option value="" fcolor="white" style="background-color:white"></option>
					{foreach $fiber_color as $id => $fc}
					{if $fc.active}
					<option {if $id == $p.color}selected{/if} value="{$id}" fcolor="{$fc.color}" style="background-color:{$fc.color}">{$fc.name}</option>
					{/if}
					{/foreach}
				</select>
			</td>
			<td></td>
		</tr>
		{/foreach}
	</table>

	{$out= $element_type.data.out}
	<table name="out" class="table table-bordered table-striped" style="width:100%">
		<tr>
			<td colspan="5">Выходы<a name="add_out" class="btn-link pull-right"><i class="fa fa-plus fa-green"></i>Добавить</a></td>
		</tr>
		<tr>
			<td>Номер</td>
			<td>Обозначение</td>
			<td>%&nbsp;мощности</td>
			<td colspan="2">Цвет</td>
		</tr>
		{foreach $out as $p}
		<tr index="{$p@index+1}">
			<td>{$p@index+1}</td>
			<td><input class="form-control" name="name" value="{$p.name}" placeholder="{$p@index+1}"></td>
			<td><input class="form-control" name="ratio" value="{$p.ratio}" placeholder="auto"></td>
			<td>
				<select color_select class="form-control">
					<option value="" fcolor="white" style="background-color:white"></option>
					{foreach $fiber_color as $id => $fc}
					{if $fc.active}
					<option {if $id == $p.color}selected{/if} value="{$id}" fcolor="{$fc.color}" style="background-color:{$fc.color}">{$fc.name}</option>
					{/if}
					{/foreach}
				</select>
			</td>
			<td style="width:1px"><a name="remove_fiber" class="pull-right" ><i class="fa fa-remove"></i></a></td>
		</tr>
		{/foreach}
	</table>

</div>
{/if}
<!-- =============================================================================================== -->
{if $element_class_id == 103}
<div element_class_id="103">
	{$out= $element_type.data.out}
	<table name="out" class="table table-bordered table-striped" style="width:100%">
		<tr>
			<td colspan="4">Порты<a name="add_out" class="btn-link pull-right"><i class="fa fa-plus fa-green"></i>Добавить</a></td>
		</tr>
		<tr>
			<td>Номер</td>
			<td colspan="2">Обозначение</td>
		</tr>
		{foreach $out as $p}
		<tr index="{$p@index+1}">
			<td>{$p@index+1}</td>
			<td><input class="form-control" name="name" value="{$p.name}" placeholder="{$p@index+1}"></td>
			<td style="width:1px"><a name="remove_fiber" class="pull-right" ><i class="fa fa-remove"></i></a></td>
		</tr>
		{/foreach}
	</table>
</div>
{/if}
<!-- =============================================================================================== -->
{if $element_class_id == 104}
<div element_class_id="104">
	<div class="form-group">
		<label class="col-xs-4 control-label">Затухание [dB]</label>
		<div class="col-xs-8">
			<input name="attenuation" type="text" class="form-control" value="{$element_type.data.attenuation}">
		</div>
	</div>
</div>
{/if}
<!-- =============================================================================================== -->
{if $element_class_id == 201}
<div element_class_id="201">
	{$port= $element_type.data.port}
	<table name="port" class="table table-bordered table-striped" style="width:100%">
		<tr>
			<td colspan="4">Порты<a name="add_out" class="btn-link pull-right"><i class="fa fa-plus fa-green"></i>Добавить</a></td>
		</tr>
		<tr>
			<td>Номер</td>
			<td colspan="2">Обозначение</td>
		</tr>
		{foreach $port as $p}
		<tr index="{$p@index+1}">
			<td>{$p@index+1}</td>
			<td><input class="form-control" name="name" value="{$p.name}" placeholder="{$p@index+1}"></td>
			<td style="width:1px"><a name="remove_fiber" class="pull-right" ><i class="fa fa-remove"></i></a></td>
		</tr>
		{/foreach}
	</table>

</div>
{/if}
<!-- =============================================================================================== -->