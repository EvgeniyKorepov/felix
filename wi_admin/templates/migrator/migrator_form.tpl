<div id="{$win_id}" class="window modal-fullscreen" ctl="migrator_form">
	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header" style="display:none">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Миграция данных</h4>
			</div>

			<div class="modal-body">
				<div class="row">
					<div name="mg_page" class="col-lg-6 col-md-8 col-sm-12 col-centered" >
						<input name="mg_scheme" type="hidden" value="{$mg_scheme}">
						<input name="mg_mode" type="hidden" value="{$mg_mode}">
						
						
						{if $mg_page == 'scheme'}
						<div mg_page="scheme">
							<div class="row form">
								<div class="form-section-name2" style="padding: 30px 0 0 0;">
									Выбор схемы миграции данных<a style="margin-left:15px;" target="_blank" href="https://wiki.felix-billing.ru/#/docs/admin/migration"><i class="fa fa-question-circle-o"></i></a>
								</div>
								<hr />
								<div class="form-group">
									<label class="col-xs-3 control-label">Схема миграции данных</label>
									<div class="col-xs-5">
										<select name="migrator[type]" class="form-control">
											{foreach $scheme as $id => $s}
											<option value="{$id}" description="{$s.description|escape}"
													{if $mg_scheme == $id}selected{/if}
													>{$s.name}</option>
											{/foreach}
										</select>

									</div>
								</div>
								<div class="form-group" style="padding: 50px 0 15px 0;">
									<label class="col-xs-3 control-label"></label>
									<div class="col-xs-9" style="padding-left: 42px;">
										<i class="fa fa-info-circle" style="font-size:18px;color: #96c5de;left: 16px;position: absolute;"></i>
										<span name="scheme_description"></span>
									</div>
								</div>
								<div class="form-group" style="padding: 50px 0 15px 0;">
									<label class="col-xs-3 control-label">Метод миграции</label>
									<div class="col-xs-5">
										<select name="migrator[mode]" class="form-control">
											{if $mg_mode == ''}{$mg_mode= 'overwrite'}{/if}
											{foreach $mode as $id => $m}
											<option value="{$id}" description="{$m.description|escape}"
													{if $mg_mode == $id}selected{/if}
													>{$m.name}</option>
											{/foreach}
										</select>

									</div>
								</div>
								<div class="form-group" style="padding: 50px 0 15px 0;">
									<label class="col-xs-3 control-label"></label>
									<div class="col-xs-9" style="padding-left: 42px;">
										<i class="fa fa-exclamation-triangle" style="font-size:18px;color: #F4AA1F;left: 16px;position: absolute;"></i>
										<span name="mode_description"></span>
									</div>
								</div>


								<hr style="margin-top:60px" />
							</div>
							<div class="row form-horizontal">
								<div class="col-xs-12">
									<a name="btn_next" class="btn btn-ok pull-right">
										Далее <i class="fa fa-arrow-circle-right" style="margin-left:8px"></i>
									</a>
								</div>
							</div>
						</div>
						{/if}
						
						
						
						{if $mg_page == 'data'}
						<div mg_page="data"
							upload_max_filesize="{$upload_max_filesize}"
							upload_overlimit_message="Ошибка загрузки. Максимальный размер файла: {$upload_max_filesize}"
						>
							<div class="row form">
								<div class="form-section-name2" style="padding: 30px 0 0 0;">
									Загрузка исходных данных<a style="margin-left:15px;" target="_blank" href="https://wiki.felix-billing.ru/#/docs/admin/migration"><i class="fa fa-question-circle-o"></i></a>
								</div>
								<div style="float:right;text-align:center;background-color: #f1f1f1;padding: 4px;" class="col-xs-4">Статус загрузки</div>
								<hr />
								{*<pre>{$scheme|@print_r}</pre>*}
								{$files= $scheme[$mg_scheme].files}
								{foreach $files as $f}
								<form name="fm_upload" enctype="multipart/form-data" method="post">
									<input name="name" type="hidden" value="{$f.name}" />
									<input name="mg_scheme" type="hidden" value="{$mg_scheme}" />
									<div class="form-group row" style="padding-right: 15px;padding-left: 15px;">
										<div class="number_in_circle">{$f@index+1}</div>
										<label class="col-xs-3 control-label" style="border-bottom: 1px solid #ccc;padding: 5px;">{$f.label}</label>
										<div class="col-xs-5">
											<div class="input-group">
												<label class="input-group-btn" name="file_btn">
													<span class="btn btn-primary">
															Файл …<input name="migrator_file" style="display: none;" type="file" accept=".csv" 
															>
													</span>
												</label>
												<input class="form-control" readonly="" type="text" name="filename" {if $f['loaded']}value="{$f.name}.csv"{/if}>
												<span class="input-group-btn">
													<span name="delete_file" class="btn btn-create" style="width:auto">
														<i class="fa fa-times"></i>
													</span>
												</span>
											</div>
										</div>
										<div class="col-xs-4" style="border-bottom:1px solid #ccc;padding:5px;text-align: center;height: 30px;">
											<div name="upload_progress" class="progress" style="display:none;margin-top: -5px;height: 28px;">
				  								<div class="progress-bar progress-bar-striped active" style="width:0;padding: 5px;">&nsp;</div>
											</div>
											<div name="result_ok" class="result" style="{if $f['loaded'] != '1'}display:none{/if}">
												<i class="fa fa-check-circle fa-stage-status-ok"></i>Файл загружен
											</div>
											<div name="result_fail" class="result" style="display:none">
												<i class="fa fa-exclamation-circle fa-stage-status-fail" ></i>Ошибка загрузки. <a style="margin-left:8px;" name="error_details">Подробности...</a>
											</div>
											&nbsp;
										</div>
									</div>
								</form>
								{/foreach}
								<hr />
							</div>
							
							<div class="row form-horizontal">
								<div class="col-xs-12">
									<a name="btn_prev" class="btn btn-ok pull-left">
										<i class="fa fa-arrow-circle-left" style="margin-right:8px"></i> Назад
									</a>

									<a name="btn_next" class="btn btn-ok pull-right">
										Далее <i class="fa fa-arrow-circle-right" style="margin-left:8px"></i>
									</a>
								</div>
							</div>
						</div>
						{/if}

						{if $mg_page == 'migrate'}
						<div mg_page="migrate">
							<div class="row form">
								<div class="form-section-name2" style="padding: 30px 0 0 0;">
									Миграция данных в БД<a style="margin-left:15px;" target="_blank" href="https://wiki.felix-billing.ru/#/docs/admin/migration"><i class="fa fa-question-circle-o"></i></a>
								</div>
								<hr />
								<table class="table">
									<thead>
										<tr>
											<th class="active" width="50%">Стадия</th>
											<th class="active" width="50%" style="text-align:center">Статус</th>
										</tr>
									</thead>
									<tbody>
										{$stages=$scheme[$mg_scheme]['stages']}
										{foreach $stages as $s}
										{if $s['mode'][$mg_mode] == '1'}
										<tr>
											<td>{$s.label|escape}</td>
											<td stage name="{$s.name}" style="border-left:1px solid #dddddd;text-align:center">
												<span status="0" style="display:none"></span>
												<span status="1" style="display:none">
													<div name="migrate_progress" class="progress" style="margin-top: -4px;height: 28px;margin-bottom:-5px">
														<div class="progress-bar progress-bar-striped active" style="width:0;padding: 5px;"></div>
													</div>
												</span>
												<span status="2" style="display:none"><i class="fa fa-check-circle fa-stage-status-ok"></i>Успешно выполнено</span>
												<span status="3" style="display:none"><i class="fa fa-exclamation-circle fa-stage-status-fail"></i>Возникла ошибка</span>
												<span status="4" style="display:none"><i class="fa fa-stop fa-stage-status-fail"></i>Остановлено</span>
											</td>
										</tr>
										{/if}
										{/foreach}
									</tbody>
									<tfoot>
										<tr>
											<td colspan="2" class="active"><b>Статус:</b><span stage name="status" style="margin-left: 40px;">
													<span status="0" style="display:none"></span>
													<span status="1" style="display:none"><i class="fa fa-gear fa-spin fa-stage-progress"></i>Выполняется</span>
													<span status="2" style="display:none"><i class="fa fa-check-circle fa-stage-status-ok"></i>Успешно выполнено</span>
													<span status="3" style="display:none"><i class="fa fa-exclamation-circle fa-stage-status-fail"></i>Возникла ошибка</span>
													<span status="4" style="display:none"><i class="fa fa-stop fa-stage-status-fail"></i>Остановлено</span>

												</span>
												<div info name="status_info" style="display:none"></div>
											</td>
										</tr>
									</tfoot>
								</table>
								<hr />
							</div>
							
							<div class="row form-horizontal">
								<div class="col-xs-12">
									<a name="btn_prev" class="btn btn-ok pull-left">
										<i class="fa fa-arrow-circle-left" style="margin-right:8px"></i> Назад
									</a>

									<a name="btn_migrate" class="btn btn-ok pull-right">
										Начать миграцию в БД <i class="fa fa-database" style="margin-left:8px"></i>
									</a>
									<a name="btn_stop" class="btn btn-ok pull-right disabled" style="margin-right:8px">
										<i class="fa fa-stop" style="margin-right:8px"></i>Остановить
									</a>
								</div>
							</div>
						</div>
						{/if}
						
						
					</div>
				</div>
				
				
			</div>	<!-- /modal-body -->
		
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
