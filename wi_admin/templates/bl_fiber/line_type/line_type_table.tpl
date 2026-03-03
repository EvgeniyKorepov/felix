
{if !$line && $line_type}
{$module=$line_type.data.module}
{else}
{$module=$line.data.module}
{/if}
<div name="cable_table_frame">
{foreach $module as $m}
<table class="table table-bordered table-striped" style="width:100%">
	<tr>
		<td colspan="2">Модуль<a name="add_module" class="btn-link pull-right"><i class="fa fa-plus fa-green"></i>Добавить</a></td>
		<td colspan="3">Волокно<a name="add_fiber" class="btn-link pull-right"><i class="fa fa-plus fa-green"></i>Добавить</a></td>
		<td style="width:1px"><a name="remove_module" class="pull-right" ><i class="fa fa-remove"></i></a></td>
	</tr>
	<tr>
		<td>Номер</td>
		<td>Цвет</td>
		<td>Номер</td>
		<td>Цвет</td>
		<td>Метка</td>
		<td></td>
	</tr>
	<tr name="module">
		<td name="module_index" rowspan="{$m.fiber|@count+1}">{$m@index+1}</td>
		<td rowspan="{$m.fiber|@count+1}">
			<select color_select class="form-control">
				<option value="" fcolor="white" style="background-color:white"></option>
				{foreach $fiber_color as $id => $fc}
				{if $fc.active}
				<option {if $id == $m.color}selected{/if} value="{$id}" fcolor="{$fc.color}" style="background-color:{$fc.color}">{$fc.name}</option>
				{/if}
				{/foreach}
			</select>
		</td>
	</tr>
	{foreach $m.fiber as $f}
	<tr name="fiber">
		<td name="fiber_index">{$f@index+1}</td>
		<td>
			<select color_select class="form-control">
				<option value="" fcolor="white" style="background-color:white"></option>
				{foreach $fiber_color as $id => $fc}
				{if $fc.active}
				<option {if $id == $f.color}selected{/if} value="{$id}" fcolor="{$fc.color}" style="background-color:{$fc.color}">{$fc.name}</option>
				{/if}
				{/foreach}
			</select>
		</td>
		<td>
			<select mark_select class="form-control">
				<option value=""></option>
				<option {if $f.mark == 1}selected{/if} value="1">Да</option>
			</select>
		</td>
		<td><a name="remove_fiber" class="pull-right" ><i class="fa fa-remove"></i></a></td>
	</tr>
	{/foreach}
</table>
{/foreach}
</div>