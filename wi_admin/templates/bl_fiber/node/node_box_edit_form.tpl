{function name=map_tree}
	{foreach $group|@sortby:"name" as $g}
	<optgroup label="{$g.name|escape}">
		{call name=map_tree group=$g.map_group map=$g.map}
	</optgroup>
	{/foreach}
	{foreach $map as $m}
	<option value="{$m.id}" map_name="{$m.name|escape}"
		{if $node.map_id == $m.id}selected{/if}
		>{$m.name}{if $m.comment} {literal}{{/literal}{$m.comment}{literal}}{/literal}{/if}</option>
	{/foreach}
{/function}

<div class="window" ctl="node_box_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_node_file" style="display:none" enctype="multipart/form-data" method="post"
				upload_max_filesize="{$upload_max_filesize}"
				upload_overlimit_message="Ошибка загрузки. Максимальный размер файла: {$upload_max_filesize}"
			>
				<input name="node_id" type="hidden" value="{$node.id}" />
				<input name="node_file" style="display: none;" type="file"/>
			</form>
			<form name="fm_node">
				<input name="node[id]" type="hidden" value="{$node.id}" />
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					{if $node.node_type_id == 101}
						Редактирование параметров кабельной муфты
					{else if $node.node_type_id == 102}
						Редактирование параметров узла связи
					{else if $node.node_type_id == 103}
						Редактирование параметров PON-бокса
					{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-xs-4 control-label">Тип</label>
								<div class="col-xs-8">
									<select name="node[node_type_id]" class="form-control">
										{foreach $node_type as $nt}
										{if $nt.id >= 100 && $nt.id < 200}
											<option value="{$nt.id}"
											{if $nt.id == $node.node_type_id}selected{/if}
											>{$nt.name}</option>
										{/if}
										{/foreach}
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Номер</label>
								<div class="col-xs-8">
									<input name="node[num]" type="text" class="form-control" value="{$node.num|escape}"
									validate="non-empty">
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Обозначение</label>
								<div class="col-xs-8">
									<input name="node[name]" type="text" class="form-control" value="{$node.name|escape}"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Геолокация (широта, долгота)</label>
								<div class="col-xs-8">
									<input name="node[latlng]" type="text" class="form-control" value="{$node.lat}, {$node.lng}" validate="non-empty">
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Схема ВОЛС</label>
								<div class="col-xs-8">
									<select name="node[map_id]" class="form-control">
										{call name=map_tree group=$map_group map=$map}
									</select>
								</div>
							</div>
							<div class="form-group" name="node_address" {if $node.node_type_id != 102}style="display:none"{/if}>
								<input name="node[address_id]" type="hidden" value="{$node.address_id}" >
								<label class="col-xs-4 control-label">Адрес размещения</label>
								<div class="col-xs-8">
									<span name="node_address_name">{if $node.address_id}{$node.address.name|escape}{/if}</span>
									<a name="edit_node_address" class="btn btn-link" ><i class="fa fa-pencil" style="margin-right:8px;"></i><span name="edit_node_address_label" {if $node.address_id}style="display:none"{/if}>Указать</span></a>
								</div>
							</div>

							<div class="form-group">
								<label class="col-xs-4 control-label">Комментарий</label>
								<div class="col-xs-8">
									<textarea class="form-control" name="node[comment]">{$node.comment|escape}</textarea>
								</div>
							</div>
							<div class="form-group">
								<div class="col-xs-offset-4 col-xs-8" name="node_file_table" >
									{include file="bl_fiber/node/node_file_table.tpl"}
								</div>
							</div>
						

						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
							<div class="pull-right panel-std-btn">
								<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
								<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
							</div>
						</div>
					</div>
				</div>	<!-- /modal-footer -->
	
			</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
