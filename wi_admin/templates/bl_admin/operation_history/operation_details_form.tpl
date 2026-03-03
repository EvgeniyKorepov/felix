<div class="window" ctl="operation_details_form">

	{include file="common/i18n/i18n.tpl"}
	{$o= $operation}

	<div class="modal-dialog modal-md">
		<div class="modal-content">
		<form name="fm_operation_details">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Подробная информация по операции
				</h4>
			</div>

			<div class="modal-body form-horizontal">				
				<div class="row form-inner">
					<div class="col-md-12 col-sm-12">
						<table class="table table-condensed table-border-bottom">
							<tbody>
								<tr>
									<td style="width:200px;">Операция:</td>
									<td>{if $o.title}{$o.title}{else}{$o.cmd_name}{/if}</td>
								</tr>
								<tr>
									<td>ID операции:</td>
									<td>{$o.id}</td>
								</tr>
								<tr>
									<td>Дата/время:</td>
									<td>{$o.date_add|date_format:$i18n.date_format.date}&nbsp;<sup>{$o.date_add|date_format:$i18n.date_format.time}</sup></td>
								</tr>
								<tr>
									<td>Модуль:</td>
									<td>{$o.module_name|upper} - {$module[$o.module_name].name}</td>
								</tr>
								<tr>
									<td>Объект:</td>
									<td>{$o.object_type_name}{if $o.object_id} ( id: {$o.object_id} ){/if}
										{if !$disable_object_history}
										<a 	
											object_id="{$o.object_id}"
											object_type="{$o.object_type}"
											module_name="{$o.module_name}"
											object_type_name="{$o.object_type_name}"
											class="pull-right {if !$o.object_id}disabled{/if}">
										<i class="fa fa-history" style="margin-right:8px;"></i>История изменений
										</a>
										{/if}
									</td>
								</tr>
								<tr>
									<td>Инициатор:</td>
									<td>
										{$initiator_type[$o.initiator_type]}
										{if $o.initiator_type == 1}
											( {if $o.admin.name}{$o.admin.name}{else}{$o.admin.login}{/if} )
										{else if $o.initiator_type == 2}
											( id: {$o.initiator_id} )
										{/if}
									</td>
								</tr>
								<tr>
									<td>Входные параметры:</td>
									<td style="overflow-x: scroll;display: inline-block;width: 500px;">{$o.cmd_params|escape}</td>
								</tr>
								<tr>
									<td>Результат выполнения:</td>
									<td style="overflow-x: scroll;display: inline-block;width: 500px;">{$o.cmd_result|escape}</td>
								</tr>
							</tbody>
						</table>
					</div>
				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
