{function name=map_tree}
	{foreach $group|@sortby:"name" as $g}
	<optgroup label="{$g.name|escape}">
		{call name=map_tree group=$g.map_group map=$g.map}
	</optgroup>
	{/foreach}
	{foreach $map as $m}
	<option value="{$m.id}" map_name="{$m.name|escape}"
		{if $line.map_id == $m.id}selected{/if}
		>{$m.name}{if $m.comment} {literal}{{/literal}{$m.comment}{literal}}{/literal}{/if}</option>
	{/foreach}
{/function}

{function name=line_type_tree}
	{foreach $line_type as $t}
	<option value="{$t.id}" {if $t.id == $line.line_type_id}selected{/if} line_type_name="{$t.name|escape}">{$t.name}{if $t.comment} {literal}{{/literal}{$t.comment}{literal}}{/literal}{/if}</option>
	{/foreach}
	{foreach $group|@sortby:"name" as $g}
	<optgroup label="{$g.name|escape}">
		{call name=line_type_tree group=$g.line_type_group line_type=$g.line_type}
	</optgroup>
	{/foreach}
{/function}

<div class="window" ctl="line_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_line">
				<input name="line[id]" type="hidden" value="{$line.id}" />
				<input name="line_type_id" type="hidden" value="{$line.line_type_id}" />
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Редактирование ВОЛС
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
					<div class="row" style="margin-top:15px">
						<div class="col-xs-12 form-section">

							<div class="form-group">
								<label class="col-xs-3 control-label">Тип кабеля</label>
								<div class="col-xs-9">
									<select name="line[line_type_id]" class="form-control">
										<option value="0" {if $line.line_type_id == 0}selected{/if}>Нестандартный тип кабеля</option>
										{call name=line_type_tree group=$line_type_group line_type=$line_type}
									</select>
								</div>
							</div>

						</div>
						
						<div name="custom_line_container" class="col-xs-12 form-section">
							{if $line.line_type_id == 0}
							{include file="bl_fiber/line_type/line_type_table.tpl"}
							{/if}
						</div>

						<div class="col-xs-12 form-section">

							<div class="form-group">
								<label class="col-xs-3 control-label">Схема ВОЛС</label>
								<div class="col-xs-9">
									<select name="line[map_id]" class="form-control">
										{call name=map_tree group=$map_group map=$map}
									</select>
								</div>
							</div>

						</div>
					
					
					</div>
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
							{if $bind_id}
							<div class="pull-left panel-std-btn">
								<input name="btn_detach" type="button" bind_id="{$bind_id}" confirm="Вы действительно хотите разорвать соединение с данной ВОЛС ?" class="btn btn-link btn-delete" value="Разорвать соединение" />
							</div>
							{/if}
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
