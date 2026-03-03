{function name=element_type_tree}
	{foreach $element_type as $t}
	<option value="{$t.id}" {if $t.id == $element.element_type_id}selected{/if} label="{$t.label|escape}"
		element_class_id="{$t.element_class_id}"
	>{$t.name}{if $t.comment} {literal}{{/literal}{$t.comment}{literal}}{/literal}{/if}</option>
	{/foreach}
	{foreach $group|@sortby:"name" as $g}
	<optgroup label="{$g.name|escape}">
		{call name=element_type_tree group=$g.element_type_group element_type=$g.element_type}
	</optgroup>
	{/foreach}
{/function}


<div class="window" ctl="element_edit_form" element_type_id="{$element.element_type_id}">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_element">
				<input name="element[id]" type="hidden" value="{$element.id}" />
				<input name="element_type_id" type="hidden" value="{$element.element_type_id}" />
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Редактирование оптического элемента
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
					<div class="row" style="margin-top:15px">
						<div class="col-xs-12 form-section">

							<div class="form-group">
								<label class="col-xs-3 control-label">Тип элемента</label>
								<div class="col-xs-9">
									<select name="element[element_type_id]" class="form-control"
											errstr= "Нельзя использовать выбранный тип элемента. Количество выводов/портов меньше  соединенных на схеме."
									>
										<!--option value="0" {if $element.element_type_id == 0}selected{/if}>Нестандартный тип элемента</option-->
										{call name=element_type_tree group=$element_type_group element_type=$element_type}
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-3 control-label"><a name="rotation_tootip" style="margin-right:8px" title="Для быстрого поворота элемента зажмите клавишу SHIFT при клике мышкой на названии элемента." class="red-tooltip"><i class="fa fa-info-circle"></i></a> Поворот</label>
								<div class="col-xs-9">
									<select name="element[rotation]" class="form-control">
										<option value="0" {if $element.data.rotation == 0}selected{/if}>0&deg;</option>
										<option value="90" {if $element.data.rotation == 90}selected{/if}>90&deg;</option>
										<option value="180" {if $element.data.rotation == 180}selected{/if}>180&deg;</option>
										<option value="270" {if $element.data.rotation == 270}selected{/if}>270&deg;</option>
									</select>
								</div>
							</div>

							
							<div element_class_id="201" {if $element.element_type.element_class_id != 201}style="display:none"{/if}> <!-- Активное оборудование -->
								<div class="form-group">
									<label class="col-xs-3 control-label">IP-адрес</label>
									<div class="col-xs-9">
										<div class="input-group">
											<input name="element[state_ip]" type="hidden">
											<input name="element[state_id]" type="hidden">
											<input name="element[ip]" class="form-control" value="{if $element.ip != '0.0.0.0'}{$element.ip}{/if}"
											validate="ip">
											
											<span class="input-group-btn">
												<button type="button" class="btn btn-default" name="ip_select"
												{if !$address_id}disabled{/if}
												>
													<i class="fa fa-search"></i>
												</button>
											</span>											
										</div>
									</div>
								</div>
							</div>
							
						</div>
						
						<!--div name="custom_element_container" class="col-xs-12 form-section">
							{if $element.element_type_id == 0}
							{include file="bl_fiber/element_type/element_type_table.tpl"}
							{/if}
						</div-->

					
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
element