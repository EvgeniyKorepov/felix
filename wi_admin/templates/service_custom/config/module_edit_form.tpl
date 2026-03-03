{if !$custom_handler}{$custom_handler=[]}{/if}
<div class="window" ctl="service_custom_module_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_custom_handler">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Редактирование параметров внешнего обработчика
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
					<div class="row">		
						<div class="col-md-10 col-sm-12">
							<div class="form-group" >
								<label class="col-xs-6 control-label">ID</label>
								<div class="col-xs-6">
									<input type="text" class="form-control" readonly
									value="{if $index}{$index-0}{/if}"
									>
								</div>
							</div>

							<div class="form-group" >
								<label class="col-xs-6 control-label">Название обработчика</label>
								<div class="col-xs-6">
									<input name="custom_handler[name]" type="text" class="form-control"
									value="{$custom_handler.name|escape}"
									placeholder="без названия"
									>
								</div>
							</div>
							
							<div class="form-group" >
								<label class="col-xs-6 control-label">Имя файла обработчика</label>
								<div class="col-xs-6">
									<div class="input-group">
										<input name="custom_handler[filename]" type="text" class="form-control"
										value="{$custom_handler.filename|escape}"
										placeholder="пустой обработчик"
										>
										<div class="input-group-btn dropdown">
											<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown">
											<span class="caret"></span>
											</button>											
											<ul class="dropdown-menu dropdown-menu-right">
												{foreach $filename as $f}
												<li name="filename" value="{$f}"><a>{$f}</a></li>
												{/foreach}
											</ul>
										</div>

									</div>
								</div>
							</div>
							
							
						</div>
					</div>
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный внешний обработчик ?" class="btn btn-link btn-delete" value="Удалить"  {if !$custom_handler}disabled{/if}/>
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
