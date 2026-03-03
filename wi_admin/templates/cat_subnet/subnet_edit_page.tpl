<form name="fm_subnet" class="form-horizontal" >
	<input name="subnet[id]" type="hidden" value="{$subnet.id}" />
	<input name="__trim_input" type="hidden" value="1" />

	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-page-header">
				{if $subnet.id}
					Подсеть <span name="label_subnet_name">{$subnet.ip}/{$subnet.prefix}</span>{if $subnet.primary_subnet_id} (алиас к базовой подсети){/if}
				{else}
					Добавление новой подсети{if $subnet.primary_subnet_id} (алиас к базовой подсети){/if}
				{/if}
			</div>
		</div>
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">ID</label>
		<div class="col-xs-2">
			<input type="text" class="form-control" value="{if $subnet.id}{$subnet.id}{/if}" disabled>
		</div>
	</div>


	{if $subnet.primary_subnet_id == 0}
	<div class="form-group">
		<label class="col-xs-4 control-label">Группа подсетей</label>
		<div class="col-xs-8">
			<select name="subnet[subnet_group_id]" class="form-control">
				<option value="0">&nbsp;</option>
				{foreach $subnet_group as $sg}
				<option value="{$sg.id}" {if $subnet.subnet_group_id == $sg.id}selected{/if}>{$sg.name}</option>
				{/foreach}
			</select>
		</div>
	</div>
	{else}
	<input type="hidden" name="subnet[subnet_group_id]" value="0" />
	<div class="form-group">
		<label class="col-xs-4 control-label">Базовая подсеть</label>
		<div class="col-xs-8">
			<select name="subnet[primary_subnet_id]" class="form-control">
				<!--option value="0">&nbsp;</option-->
				{foreach $primary_subnet as $ps}
				<option value="{$ps.id}" {if $subnet.primary_subnet_id == $ps.id}selected{/if}>{$ps.ip}/{$ps.prefix}</option>
				{/foreach}
			</select>
		</div>
	</div>
	{/if}
	<!--div class="form-group">
		<label class="col-xs-4 control-label">IP адрес подсети</label>
		<div class="col-xs-8">
			<input name="subnet[ip]" type="text" class="form-control" value="{$subnet.ip}">
		</div>
	</div-->
	<div class="form-group">
		<label class="col-xs-4 control-label">IP адрес шлюза</label>
		<div class="col-xs-8">
			<input name="subnet[gateway]" type="text" class="form-control" value="{$subnet.gateway}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Маска подсети</label>
		<div class="col-xs-8">
			<select name="subnet[netmask]" class="form-control" value="{$subnet.netmask}">
				{foreach $netmask as $m}	
					<option value="{$m}" {if $subnet.netmask == $m }selected{/if}>{$m} - /{$m@index}</option>
				{/foreach}
			</select>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<input name="subnet[comment]" type="text" class="form-control" value="{$subnet.comment|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Доступные к выдаче IP-адреса</label>
		<div class="col-xs-8">
			<input name="subnet[ip_range]" type="text" class="form-control" value="{$subnet.ip_range}" placeholder="Все IP-адреса подсети, кроме шлюза"
			validate="ip-ranges"
			>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">VLAN</label>
		<div class="col-xs-3">
			<input name="subnet[vlan]" type="text" class="form-control" value="{if $subnet.vlan}{$subnet.vlan}{/if}" validate="integer, max:4095, min:0" >
		</div>
	</div>

	{if $subnet.primary_subnet_id == 0}
	<div name="subnet_bind">

		{include file="cat_subnet/subnet_bind_table.tpl"}

	</div>

	<div class="row">
		<div class="col-sm-12">

			<a name="add_subnet_bind" class="btn-link">
				<i class="fa fa-plus fa-green"></i>Добавить адрес подключения
			</a>

		</div>
	</div>
	{/if}


	<hr />

	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">
			
			<div class="form-group">
				<div class="col-xs-offset-4 col-xs-8">
					<nobr>
					{if $subnet.id}
					<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
					{else}
					<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
					{/if}
		
		
					<a name="btn_delete" class="btn-delete {if !$subnet.id}disabled{/if}"
						confirm="Вы действительно хотите удалить данную подсеть ?" >
					<i class="fa fa-remove"></i>Удалить 
					</a>
					</nobr>
				</div>
			</div>
		
		</div>
	</div>
</form>


