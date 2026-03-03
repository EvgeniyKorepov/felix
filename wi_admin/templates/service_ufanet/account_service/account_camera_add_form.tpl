<div class="window" ctl="account_camera_add_form">
	<div class="modal-dialog modal-md2">
		<div class="modal-content">
			<form name="fm_account_name">
				<input name="account_camera[account_id]" type="hidden" value="{$account_id}" />
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<a name="update_camera_list" class="btn btn-link pull-right" style="padding: 3px 50px 0 0;"><i class="fa fa-refresh fa-green"></i>Обновить</a>
					<h4 class="modal-title">
					Выберите камеры для предоставления доступа
					</h4>
					
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">
						<div class="col-sm-5">
							<div class="form-group">
								<label class="col-xs-2 control-label">Права</label>
								<div class="col-xs-8">
									<select name="account_camera[permission]" class="form-control">
										<option value="online">Просмотр online</option>
										<option value="archive">Просмотр online и архива</option>
									</select>
								</div>
							</div>
						</div>
						<div class="col-sm-7">
							<div class="input-group">
								<input name="filter" type="text" class="form-control" placeholder="Поиск" style="padding-left:32px;z-index:0">
								<span class="input-group-addon" name="clear_filter" style="cursor:pointer;border-left:0">
									<i class="fa fa-eraser" style="margin-right:0;"></i>
								</span>						  
								<i class="form-control-feedback fa fa-search" style="left:0;top:8px;"></i>
							</div>
						</div>
					</div>
					<div class="row form-inner-lrb" >
						<div name="camera_list" class="col-sm-12" style="max-height: 500px;overflow-y: scroll;padding-right: 10px;margin-left: -15px;padding-left: 25px;">
							<table class="table table-frame table-hover" style="margin-bottom: 0;">
								<thead>
									<tr>
										<td>Номер камеры</td>
										<td>Название</td>
										<td>Адрес</td>
										<td>Статус камеры</td>
										<td style="width:1px">
										</td>
									</tr>							
								</thead>
								{if $camera}
								<tbody>
									{foreach $camera as $c}
									{if $c.id|in_array:$added_camera_id}{continue}{/if}
									<tr>
										<td>{$c.id}</td>
										<td>{$c.title|escape}</td>
										<td>{$c.address|escape}</td>
										<td>{if $c['is_active']}
											<i class="fa fa-circle account-block-0"></i>Включена
											{else}
											<i class="fa fa-circle account-block-4"></i>Выключена
											{/if}
										</td>
										<td><input name="account_camera[camera_id][]" value="{$c.id}" type="checkbox"></td>
									</tr>
									{/foreach}
								</tbody>
								{/if}
							</table>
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
