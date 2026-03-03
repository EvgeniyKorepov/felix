<div class="window" ctl="agent_radius_guest_data_saving_form">
	<div class="modal-dialog modal-md2">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
						{if $service == 'service_inet'}
						Настройки сохранения дополнительных параметров гостевой сессии
						{else if $service == 'service_dhcp'}
						Настройки сохранения дополнительных параметров гостевого доступа
						{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
					
					<div class="row form-inner">		
						<div class="col-sm-12">
					
							<table class="table table-frame table-hover">
								<thead>
									<tr>
										<td width="200px">Имя параметра</td><td>Значение</td><td>Комментарий</td><td width="1px"></td>
									</tr>
								</thead>
								<tbody>
									{foreach $guest_data_saving.params as $p}
									{if $p}
									<tr>
										<td>${$p.name|escape}</td>
										<td>{if $p.value != ''}{$p.value|escape}{else if $p.default != ''}<i class="comment">{$p.default|escape}</i>{/if}</td>
										<td>{$p.comment|escape}</td>
										<td><a name="edit_guest_param" class="btn-link" index="{$p@index}"><i class="fa fa-pencil"></i></a></td>
									</tr>
									{/if}
									{/foreach}
								</tbody>
							</table>
							<div>
								<a name="add_guest_param" class="btn-link">
									<i class="fa fa-plus fa-green"></i>Добавить параметр
								</a>
							</div>
							
						</div>					
					</div>	
					
					
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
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
