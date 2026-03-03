{function name=ippool_tree}
	{foreach $ippool_ as $id => $p}
	<option value="{$p.id}" {if $p.id==$ippool.next_ippool_id}selected{/if}{if $p.id==$ippool.id}disabled{/if}>{$p.name}{if $p.comment} {literal}{{/literal}{$p.comment}{literal}}{/literal}{/if}</option>
	{/foreach}
	{foreach $group|@sortby:"name" as $g}
	<optgroup label="{$g.name|escape}">
		{call name=ippool_tree group=$g.ippool_group ippool_=$g.ippool}
	</optgroup>
	{/foreach}
{/function}



<form name="fm_ippool" class="form-horizontal" >
	<input name="ippool[id]" type="hidden" value="{$ippool.id}" />
	<input name="__trim_input" type="hidden" value="1" />

	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-page-header">
				{if $ippool.id}
					Пул IP-адресов &laquo;<span name="label_ippool_name">{$ippool.name}</span>&raquo;
				{else}
					Добавление нового пула IP-адресов
				{/if}
			</div>
		</div>
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">ID</label>
		<div class="col-xs-2">
			<input type="text" class="form-control" value="{if $ippool.id}{$ippool.id}{/if}" disabled>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Группа пулов IP-адресов</label>
		<div class="col-xs-8">
			<select name="ippool[ippool_group_id]" class="form-control">
				<option value="0">&nbsp;</option>
				{foreach $ippool_group as $g}
				<option value="{$g.id}" {if $ippool.ippool_group_id == $g.id}selected{/if}>{$g.name|escape}</option>
				{/foreach}
			</select>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="ippool[name]" type="text" class="form-control" value="{$ippool.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<input name="ippool[comment]" type="text" class="form-control" value="{$ippool.comment|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Диапазон IP-адресов</label>
		<div class="col-xs-8">
			<input name="ippool[ip_range]" type="text" class="form-control" value="{$ippool.ip_range}"
			validate="ip-ranges"
			>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Следующий пул IP-адресов</label>
		<div class="col-xs-8">
			<select name="ippool[next_ippool_id]" class="form-control">
				<option value="0">&nbsp;</option>
				{call name=ippool_tree group=$ippool_group_ ippool_=$ippool_}
			</select>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">VLAN</label>
		<div class="col-xs-3">
			<input name="ippool[vlan]" type="text" class="form-control" value="{if $ippool.vlan}{$ippool.vlan}{/if}" validate="integer, max:4095, min:0" >
		</div>
	</div>

	<hr />

	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">
			
			<div class="form-group">
				<div class="col-xs-offset-4 col-xs-8">
					<nobr>
					{if $ippool.id}
					<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
					{else}
					<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
					{/if}
		
		
					<a name="btn_delete" class="btn-delete {if !$ippool.id}disabled{/if}"
						confirm="Вы действительно хотите удалить данный пул IP-адресов ?" >
					<i class="fa fa-remove"></i>Удалить 
					</a>
					</nobr>
				</div>
			</div>
		
		</div>
	</div>
</form>


