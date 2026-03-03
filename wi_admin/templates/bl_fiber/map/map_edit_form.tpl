<div id={$win_id} class="window" ctl="fiber_map_edit_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
		<form name="fm_map">
			<input name="map[id]" type="hidden" value="{$map.id}" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $map.id}
				Редактирование схемы ВОЛС
				{else}
				Новая схема ВОЛС
				{/if}
				</h4>
			</div>

			<div class="modal-body">

				<ul name="map_tablist" class="nav nav-tabs">
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_common]">Общие настройки</a></li>
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_numeric]">Нумерация объектов</a></li>
				</ul>
				
				<div class="tab-content tab-content-frame">
	
					<div class="tab-pane" name="tab_common">
						<div class="form-horizontal">
							<div class="row" style="margin-top:15px">
								<div class="col-xs-12 form-section">

									<div class="form-group">
										<label class="col-xs-3 control-label">Группа схем</label>
										<div class="col-xs-8">
											<select name="map[map_group_id]" class="form-control">
												<option>&nbsp;</option>
												{foreach $map_group as $g}
												<option value="{$g.id}" {if $map.map_group_id == $g.id}selected{/if}>{$g.name|escape}</option>
												{/foreach}
											</select>
										</div>
									</div>

									<div class="form-group">
										<label class="col-xs-3 control-label">Название</label>
										<div class="col-xs-8">
											<input name="map[name]" value="{$map.name|escape}" type="text" class="form-control">
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3 control-label">Комментарий</label>
										<div class="col-xs-8">
											<input name="map[comment]" value="{$map.comment|escape}" type="text" class="form-control">
										</div>
									</div>

								</div>
							</div>
						</div>
					</div>
					
					<div class="tab-pane" name="tab_numeric">
						<table class="table table-bordered table-striped" style="width:100%">
							<thead>
								<tr>
									<td style="width:170px">Тип объекта</td><td>Формат номера</td>
								</tr>
							</thead>
							<tbody>
								{foreach $node_type as $nt}
								{if $nt.id > 100 && $nt.id < 200}
								<tr>
									<td>{$nt.name}</td>
									<td><input name="map[data][num_format][{$nt.id}]" class="form-control" value="{$map.data.num_format[$nt.id]}" placeholder="{$nt.data.num_format}"></td>
								</tr>
								{/if}
								{/foreach}
							</tbody>
						</table>
					</div>
					
				</div>
				
				
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данную схему ВОЛС ?" class="btn btn-link btn-delete {if !$map.id}disabled{/if}" value="Удалить" />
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
