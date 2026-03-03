{include file="common/i18n/i18n.tpl"}

<div class="window" ctl="service_access_code_edit_form">

	<div class="modal-dialog modal-md3">
		<div class="modal-content">
		<form name="fm_access_code_set" enctype="multipart/form-data" >
			<input name="__trim_input" type="hidden" value="1" />

			<input name="access_code_set[id]" type="hidden" value="{if $access_code_set.id}{$access_code_set.id}{else}0{/if}" >
			<input name="access_code_set[group_id]" type="hidden" value="{$access_code_set.group_id}" >

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $access_code_set.id}
				Редатирование набора кодов доступа
				{else}
				Новый набор кодов доступа
				{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal">				
				<div class="form-inner">
					<div class="row">
						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-xs-2 control-label">Описание</label>
								<div class="col-xs-10">
									<input class="form-control" type="text" name="access_code_set[comment]" value="{$access_code_set.comment|escape}">
								</div>
							</div>
						</div>

						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-xs-2 control-label"></label>
								<div class="col-xs-10">
									<input class="form-control" type="hidden" name="access_code_set[block]" value="0">
									<div class="checkbox">
										<label>
										<input type="checkbox" name="access_code_set[block]" value="1"
										   {if $access_code_set.block}checked{/if}
										   >Блокировка набора кодов доступа
										</label>
									</div>
								</div>
							</div>
						</div>

						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-xs-2 control-label">Коды доступа{if !$access_code_set.id}<br><i class="comment">(построчно)</i>{/if}</label>
								<div class="col-xs-10">
									
								{if !$access_code_set.id}
									<textarea rows="15" class="form-control" name="access_code_set[entry]"></textarea>
								{else}
									<table class="table table-frame table-hover" confirm="Вы действительно хотите удалить данный код доступа ?" >
										<thead>
										<tr>
											<td>Код доступа</td>
											<td style="width:150px">Дата выдачи</td>
											<td width="1px"></td>
										</tr>
										</thead>
										<tbody name="settings_table_container">
											{foreach $access_code_entry as $e}
											<tr>
												<td>
													{$e.code|escape}
												</td>
												<td>{if $e.date_of_issue}
													{$e.date_of_issue|date_format:$i18n.date_format.date}
														<sup>{$e.date_of_issue|date_format:$i18n.date_format.time}</sup>
													{else}
													-
													{/if}
												</td>
												<td><a name="del_access_code_entry" class="btn-link" access_code_entry_id="{$e.id}"><i class="fa fa-remove"></i></a></td>
											</tr>
											{/foreach}
										</tbody>
									</table>
									<a name="add_access_code_entry" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить коды доступа</a>
								{/if}

								</div>
							</div>
						</div>

					</div>
				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						{if $access_code_set.id}
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный набор кодов доступа ?" class="btn btn-link btn-delete" value="Удалить">
						</div>
						{/if}
						<div class="pull-right">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="{if $access_code_set.id}OK{else}Добавить{/if}" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
