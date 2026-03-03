
{$config_list_save= 0}
{$config_list_template= 0}

{foreach $config as $c}
	{if $c.type == 'save'}{$config_list_save= 1}{/if}
	{if $c.type == 'template'}{$config_list_template= 1}{/if}
	{if $config_list_save && $config_list_template}{break}{/if}
{/foreach}


<div id="{$win_id}" class="window" ctl="config_load_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Загрузка конфигурации
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row">
					<form name="fm_config">
					<div class="col-sm-12">

						<ul name="config_tablist" class="nav nav-tabs">
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_save]">Сохраненные конфигурации</a></li>
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_template]">Шаблоны</a></li>
						</ul>
					
						<div class="tab-content">
							<div class="tab-pane" name="tab_save" style="padding-top:30px">		
								{if $config_list_save}
								<table class="table table-frame table-hover">
									<thead>
										<tr>
											<td style="width:30px"></td><td>Конфигурация</td><!--td>Дата</td--><td></td>
										</tr>
									</thead>
									<tbody>
										{foreach $config as $c}
										{if $c.type == 'save'}
										<tr>
											<td>
												<input type="radio" name="config_list" config_type="{$c.type}" value="{$c.name}">
											</td>
											<td>
												{$c.name}<i class="comment">{$c.comment|escape}</i>
											</td>
											<!--td>
												{$c.modification_date}
											</td-->
											<td>
												<a name="del_config" config_name="{$c.name}" class="pull-right"
												confirm="Вы действительно хотите удалить выбранную конфигурацию ?"
												><i class="fa fa-remove"></i></a>
											</td>
										</tr>
										{/if}
										{/foreach}
									</tbody>
								</table>
								{else}
									<div style="height: 100px;text-align: center;padding: 30px;">Нет сохраненных конфигураций</div>
								{/if}
							</div>
							<div class="tab-pane" name="tab_template" style="padding-top:30px">		
								{if $config_list_template}
								<table class="table table-frame table-hover">
									<thead>
										<tr>
											<td style="width:30px"></td>
											<td style="width:200px">Шаблон конфигурации</td>
											<td>Описание</td>
										</tr>
									</thead>
									<tbody>
										{foreach $config as $c}
										{if $c.type == 'template'}
										<tr>
											<td>
												<input id="config_template_{$c@iteration}" type="radio" name="config_list" config_type="{$c.type}" value="{$c.name|escape}">
											</td>
											<td>
												<label for="config_template_{$c@iteration}" style="margin-bottom:0">{$c.name|escape}</label>
											</td>
											<td>
												<label for="config_template_{$c@iteration}" style="margin-bottom:0">{$c.info|escape}</label>
												{if $c.link}
												<a class="btn-link pull-right" href="{$c.link}" target="_blank">Подробнее<i style="margin-left:8px" class="fa fa-external-link"></i></a>
												{/if}
											</td>
										</tr>
										{/if}
										{/foreach}
									</tbody>
								</table>
								{else}
									<div style="height: 100px;text-align: center;padding: 30px;">Нет шаблонов конфигураций</div>
								{/if}
							</div>
						</div>

					</div>
					</form>
				</div>
			</div>	<!-- /modal-body -->
		
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_load" type="button" class="btn btn-ok" value="Загрузить" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
