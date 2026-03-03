<div id="{$win_id}" class="window modal-window" ctl="link_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
		<form name="fm_link">
			<input name="link[id]" type="hidden" value="{$link.id}" />
			<input name="link[p0_device_id]" type="hidden" value="{$link.p0_device_id}" />
			<input name="link[p1_device_id]" type="hidden" value="{$link.p1_device_id}" />
			<input name="__trim_input" type="hidden" value="1" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title" style="display:inline">
				{if $link.id}
				Редактирование соединения
				{else}
				Новое соединение
				{/if}
				</h4>
				{if $link.id}
				<a name="btn_card" style="margin-left:60px"><i class="fa fa-address-card-o" style="margin-right:8px;"></i>Карточка соединения</a>
				{/if}
			</div>

			<div class="modal-body form-horizontal form-inner-tb">
				<div class="row">
					<div class="col-sm-12 form-section">

						<div class="form-group">
							<label class="col-xs-6 control-label">{if $p1_device.name != ''}{$p1_device.name} ({$p1_device.ip}) {else}{$p1_device.ip}{/if}</label>
							<div class="col-xs-6">
								<input name="link[p1_name]" value="{$link.p1_name|escape}" type="hidden" >
								<div class="input-group">
									<select name="link[p1_index]" class="form-control">
										<option value="{$link.p1_index}">{$link.p1_name|escape}</option>
									</select>
									<span class="input-group-addon" style="background: transparent;border-color: transparent;">
										<input name="link[p_sensor]" value="1" {if $link.p_sensor}checked{/if} type="radio" style="margin-left: 8px;">
									</span>
								</div>
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-6 control-label">{if $p0_device.name != ''}{$p0_device.name} ({$p0_device.ip}){else}{$p0_device.ip}{/if}</label>
							<div class="col-xs-6">
								<input name="link[p0_name]" value="{$link.p0_name|escape}" type="hidden" >
								<div class="input-group">
									<select name="link[p0_index]" class="form-control">
										<option value="{$link.p0_index}">{$link.p0_name|escape}</option>
									</select>
									<span class="input-group-addon" style="background: transparent;border-color: transparent;">
										<input name="link[p_sensor]" value="0" {if !$link.p_sensor}checked{/if} type="radio" style="margin-left: 8px;">
									</span>
								</div>
							</div>
						</div>
						
						<div class="form-group">
							<label class="col-xs-6 control-label"></label>
							<div class="col-xs-6">
								<label class="checkbox" style="padding-left: 20px;">
								<input name="link[f_invert]" type="hidden" value="0">
								<input name="link[f_invert]" type="checkbox" {if $link.f_invert}checked{/if} value="1">
								Поменять Rx &harr; Tx на схеме
								</label>
							</div>
						</div>
						
					</div>
				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данное соединение ?" class="btn btn-link btn-delete" value="Удалить" />
						</div>
						<div class="pull-right panel-std-btn">

							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
							<input name="btn_save" type="button" class="btn btn-save2" value="Записать" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
