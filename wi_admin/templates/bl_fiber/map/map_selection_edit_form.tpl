{function name=map_tree}
	{foreach $group|@sortby:"name" as $g}
	<optgroup label="{$g.name|escape}">
		{call name=map_tree group=$g.map_group map=$g.map}
	</optgroup>
	{/foreach}
	{foreach $map as $m}
	<option value="{$m.id}" map_name="{$m.name|escape}"
		{if $map_id == $m.id}selected{/if}
		>{$m.name}{if $m.comment} {literal}{{/literal}{$m.comment}{literal}}{/literal}{/if}</option>
	{/foreach}
{/function}


<div class="window" ctl="fiber_map_selection_edit_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
		<form name="fm_map_selection">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Перемещение выбранных объектов
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row" style="margin-top:15px">
					<div class="col-xs-12 form-section">

						<div class="form-group">
							<label class="col-xs-3 control-label">Схема ВОЛС</label>
							<div class="col-xs-8">
								<select name="selection[map_id]" class="form-control">
									{call name=map_tree group=$map_group map=$map}
								</select>
							</div>
						</div>


					</div>
				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
							<input name="btn_close" type="button" class="btn btn-close" value="Отмена" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
