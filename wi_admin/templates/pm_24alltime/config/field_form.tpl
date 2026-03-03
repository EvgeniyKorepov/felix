<div class="window" ctl="pm_24alltime_field_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
			<form name="fm_pm_24alltime_field_form">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
						{if $field}
						Редактирование дополнительного поля
						{else}
						Добавление дополнительного поля
						{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">

					<div class="row form-inner">		
						<div class="col-sm-12">

							<div class="form-group">
								<label class="col-xs-2 control-label">Имя</label>
								<div class="col-xs-10">
									<input name="field[name]" class="form-control" value="{$field.name|escape}"
									validate="non-empty"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-2 control-label">Значение</label>
								<div class="col-xs-10">
									<textarea rows="3" name="field[value]" class="form-control">{$field.value}</textarea>
									<a name="add_var" class="btn-link dropdown-toggle" style="display: block;margin-top: 20px;" data-toggle="dropdown">
									<i class="fa fa-plus fa-green"></i>Параметр</a>

									<ul class="dropdown-menu dropdown-menu-left">
										{literal}
										<li name="parameter" value="{$name}"><a><b>{$name}</b> - ФИО абонента</a></li>
										<li name="parameter" value="{$balance}"><a><b>{$balance}</b> - Баланс лицевого счета</a></li>
										<li name="parameter" value="{$personal_account_num}"><a><b>{$personal_account_num}</b> - Номер лицевого счета</a></li>
										<li name="parameter" value="{$address}"><a><b>{$address}</b> - Адрес подключения абонента</a></li>
										{/literal}
								</div>
							</div>
						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
							{if $field}
							<div class="pull-left panel-std-btn">
								<input name="btn_delete" type="button" 
								confirm="Вы действительно хотите удалить данное дополнительное поле ?" 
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
