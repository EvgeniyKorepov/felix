<div class="window" ctl="fiber_map_group_edit_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
		<form name="fm_map_group">
			<input name="map_group[id]" type="hidden" value="{$map_group.id}" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $map_group.id}
				Редактирование группы схем
				{else}
				Новая группа схем
				{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row" style="margin-top:15px">
					<div class="col-xs-12 form-section">

						<div class="form-group">
							<label class="col-xs-3 control-label">Родительская группа</label>
							<div class="col-xs-8">
								<select name="map_group[parent_id]" class="form-control">
									<option>&nbsp;</option>
									{foreach $map_group_ as $g}
									<option value="{$g.id}" {if $map_group.parent_id == $g.id}selected{/if}>{$g.name|escape}</option>
									{/foreach}
								</select>
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-3 control-label">Название</label>
							<div class="col-xs-8">
								<input name="map_group[name]" value="{$map_group.name|escape}" type="text" class="form-control">
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-3 control-label">Комментарий</label>
							<div class="col-xs-8">
								<input name="map_group[comment]" value="{$map_group.comment|escape}" type="text" class="form-control">
							</div>
						</div>

					</div>
				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данную группу схем ?" class="btn btn-link btn-delete {if !$map_group.id}disabled{/if}" value="Удалить" />
						</div>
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
