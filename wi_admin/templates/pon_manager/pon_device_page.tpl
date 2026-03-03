<div class="form-horizontal" id="{$win_id}" >

	<ul name="pon_device_tablist" class="nav nav-tabs">

		<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_onu_select]">Список ONU</a></li>
		{if $admin_session.admin_priv['PON_MANAGER.CONFIG_TMPL.GET']}
			<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_config]">Шаблоны конфигураций</a></li>
		{/if}
		
		<li name="settings" class="pull-right"><a class="btn btn-link"><i class="fa fa-gear fa-gray"></i>Настройки</a></li>
		<li name="refresh_onu_list" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
		{if $pon_device.url}
		<li name="url" class="pull-right"><a class="btn btn-link" target="_blank" href="{$pon_device.url}"><i class="fa fa-external-link"></i>Открыть</a></li>
		{/if}
	</ul>


	<div class="tab-content tab-content-frame" style="height: 0; overflow: visible;">

		<div class="tab-pane" name="tab_onu_select">

			<form name="fm_onu_select">
				<input name="pon_device[id]" type="hidden" value="{$pon_device.id}" />

			<div class="row form-inner-lr">

				<div class="col-lg-3 col-md-6 col-sm-12 ">

					<div class="form-group">
						<label class="col-xs-4 control-label" style="padding-left:0">Слот&nbsp;/&nbsp;Порт</label>
						<div class="col-xs-8">
							<div class="input-group">
								<span class="input-group-btn" style="width:auto">
								<select name="onu[slot]" class="form-control">
									<option value="">любой</option>
									{for $i= 0 to 16}
									<option value="{$i}">{$i}</option>
									{/for}
								</select>
								</span>
								<span class="input-group-addon" style="font-size: 2rem; padding: 0 5px; border:none; background-color:transparent;">/</span>
								<span class="input-group-btn" style="width:auto">
								<select name="onu[port]" class="form-control">
									<option value="">любой</option>
									{for $i= 0 to 32}
									<option value="{$i}">{$i}</option>
									{/for}
								</select>
								</span>
							</div>
						</div>
					</div>

				</div>

				<div class="col-lg-3 col-md-6 col-sm-12 ">

					<div class="form-group">
						<label class="col-xs-4 control-label">Статус&nbsp;ONU</label>
						<div class="col-xs-8">
							<select name="onu[state_id]" class="form-control">
								<option value="">любой</option>
								<option value="1">OK</option>
								<option value="0">OFFLINE</option>
								<option value="-1">ERROR</option>
								<option value="-127">UNCFG</option>
							</select>
						</div>
					</div>

				</div>

				<div class="col-lg-4 col-md-6 col-sm-12 ">
					<div class="form-group has-feedback has-feedback-left">
						<div class="col-lg-10 col-lg-offset-1 col-md-8 col-md-offset-4 col-xs-8 col-xs-offset-4">
							<div class="input-group">
								<input name="filter" type="text" class="form-control" placeholder="Поиск" style="padding-left:32px;z-index:0">
								<span class="input-group-addon" name="clear_filter" style="cursor:pointer;border-left:0">
									<i class="fa fa-eraser" style="margin-right:0;"></i>
								</span>						  
								<i class="form-control-feedback fa fa-search" style="left:0;top:8px;"></i>
							</div>
						</div>
					</div>
				</div>

				<div class="col-lg-2 col-md-6 col-sm-12 ">
					<div class="form-group">
						<div class="col-xs-8 col-xs-offset-4">
							<div class="checkbox">
								<label><input name="autoupdate" type="checkbox" value="1"> Автообновление</label>
							</div>
						</div>
					</div>
				</div>

				<div class="col-xs-12">
				<div style="border-bottom:1px solid #d7d7d7; height:13px;margin-left:-40px;margin-right:-40px;">&nbsp;</div>
				</div>

			</div>

			<div name="onu_list_hidden" style="display:none">
				<table class="table table-bordered table-striped table-sortable table-hover" style="margin-bottom:0; margin-top:30px;">
					<thead>
					<tr>
						<td field="state" style="width:120px">Статус ONU</td>
						<td field="onu_number" style="width:120px"><span field="slot">Слот / </span>Порт : Номер ONU</td>
						<td field="type" style="width:120px">Тип</td>
						<td field="serial_number" style="width:160px">Серийный номер</td>
						<td field="mac" style="width:160px">MAC</td>
						<td field="address" >Адрес подключения</td>
						<td field="descr" >Описание</td>
						<td field="signal_level" style="width:150px">Уровень сигнала</td>
						<td field="basic_signal_level" style="width:150px">Базовый уровень</td>
					</tr>
					</thead>
					<tbody>
					</tbody>
				</table>
				<div style="padding:10px 0 30px 0">
				Выбрано ONU : <span name="onu_count"></span>
				</div>
			</div>

			<div name="onu_list" style="margin-top:10px"></div>

			</form>
			<a hide_tree><i class="fa fa-chevron-left"></i></a>
			<a show_tree style="display: none;"><i class="fa fa-chevron-right"></i></a>
			<div name="spinner" style="display:none;padding-top: 200px; top:50px"><i class="fa fa-refresh fa-spin fa-3x fa-fw"></i></div>
		</div> <!-- /tab-pane -->






		<div class="tab-pane" name="tab_config">
					<div class="form-horizontal" style="min-width:276px;height: calc(100vh - 192px - 30px);">

						<div class="form-inline">
							<!--div class="btn-group btn-group-sm" style=" visibility:hidden">
								<button name="edit_pon_device" type="button" class="btn btn-default" style="line-height:1.3;" disabled>
								  <span style="font-size:14px;"><i class="fa fa-download" style="margin-right:8px;"></i> Сохранить&nbsp;&nbsp; </span>
								</button>
							</div-->
							<div class="btn-group btn-group-sm">
								<button name="add_config_tmpl_onu" type="button" class="btn btn-default" style="line-height:1.3;">
								  <span style="font-size:14px;"><i class="fa fa-plus fa-green"></i> Добавить шаблон конфигурации <!--/span>&nbsp;<span class="caret"></span-->
								</button>
								<!--ul class="dropdown-menu">
								  <li name="add_config_tmpl_onu"><a>Добавить шаблон конфигурации ONU</a></li>
								</ul-->
							</div>
						</div>

						<div class="form-group">
							<div name="pon_device_config_tree" class="fancytree-fullscreen-height pon-device-config-tree">
								<ul id="treeData" style="display:none;">
									<li id="config_tmpl-1" data-config_tmpl="1" class="folder">{$config_tmpl_type[1].name}
										<ul>
											{foreach $config_tmpl as $ct}
											<li id="config_tmpl_id-{$config_tmpl.id}" data-config_tmpl_id="{$ct.id}" 
												>{$ct.name} <i>{$ct.comment}</i>
											</li>
											{/foreach}
										</ul>
									</li>
								</ul>
							</div>
						</div>
					</div>

					<!-- splitter will be here -->
	
					<div name="config_tmpl_page_container">
					</div>


		</div> <!-- /tab-pane -->




	</div> <!-- /tab-content -->

</div>
		
