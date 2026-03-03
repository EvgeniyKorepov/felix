<div class="window" ctl="num_format_edit_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
						{if $index != ''}
						Редактирование формата номера договора
						{else}
						Добавление формата номера договора
						{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">

					<div class="row form-inner">		
						<div class="col-sm-12">

							<div class="form-group">
								<label class="col-xs-4 control-label">Название</label>
								<div class="col-xs-8">
									<input class="form-control" name="name" value="{$name}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Формат номера договора</label>
								<div class="col-xs-8">
									<div class="input-group">
										<input name="num_format" type="text" 
										class="form-control" value="{$num_format|escape}">
										<div class="input-group-btn dropdown">
											<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown">
											<i class="fa fa-code"></i> <span class="caret"></span>
											</button>	
											<ul class="dropdown-menu dropdown-menu-right">
												{literal}
												<li name="num_format" value="{index:5}"><a><b>{index:5}</b> - порядковый номер (5 цифр)</a></li>
												<li name="num_format" value="{rnd:8:n}"><a><b>{rnd:8:n}</b> - случайное число (8 цифр)</a></li>
												<li name="num_format" value="{rnd:8:ncC}"><a><b>{rnd:8:ncC}</b> - случайная строка, (8 символов)</a></li>
												<li name="num_format" value="{date:%Y}"><a><b>{date:%Y}</b> - текущий год (4 цифры)</a></li>
												<li name="num_format" value="{date:%y}"><a><b>{date:%y}</b> - текущий год (2 цифры)</a></li>
												<li name="num_format" value="{date:%d.%m.%Y}"><a><b>{date:%d.%m.%Y}</b> - текущая дата</a></li>
												{/literal}
											</ul>
										</div>
									</div>
								</div>
							</div>

							<div class="form-group">
								<label class="col-xs-4 control-label"></label>
								<div class="col-xs-6">
									<div class="checkbox">
										<label>
											<input name="default" 
											type="checkbox" value="1" {if $default}checked="checked"{/if}>Использовать &quot;по умолчанию&quot;
										</label>
									</div>
								</div>
							</div>
							
							
						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
							{if $index != ''}
							<div class="pull-left panel-std-btn">
								<input name="btn_delete" type="button" 
								confirm="Вы действительно хотите удалить данный формат номера договора ?" 
								class="btn btn-link btn-delete" value="Удалить" />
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
