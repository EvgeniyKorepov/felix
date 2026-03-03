{include file="common/i18n/i18n.tpl"}
<div class="window" ctl="work_order_card_form" >
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
		<form name="fm_work_order">
			<input name="work_order[id]" type="hidden" value="{$work_order.id}" />
			<input name="work_order[order_id]" type="hidden" value="{$work_order.order_id}" />
			<input name="__trim_input" type="hidden" value="1" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title" style="display:inline">
				Заказ-наряд № {$work_order.id}
				</h4>
				<a name="edit_work_order" style="margin-left:60px"><i class="fa fa-pencil-square-o" style="margin-right:8px;"></i>Редактировать</a>
			</div>

			<div class="modal-body form-horizontal form-inner-tb" style="padding-bottom: 0">
				
				<div class="row">
					<div class="col-lg-6 col-md-12 form-section">
						<div class="form-group">
							<table class="table table-bordered">
								<thead>
									<tr><td colspan="2">Общая информация</td></tr>
								</thead>

								<tbody name="order_info_block">
									<tr>
										<td>Ответственный</td>
										<td>{$work_order.worker.name}{if $work_order.worker.comment}<i class="comment">{$work_order.worker.comment}</i>{/if}</td>
									</tr>
									<tr>
										<td>Статус</td>
										<td><i class="fa fa-circle work_order-status-{$work_order.work_order_status_id}"></i>{$work_order.work_order_status.name}</td>
									</tr>
									<tr>
										<td>Дата начала работ</td>
										<td>{$work_order.date_start|date_format:$i18n.date_format.date} <sup>{$work_order.date_start|date_format:$i18n.date_format.time}</sup></td>
									</tr>
									
									<tr>
										{$h=($work_order.duration/3600)|string_format:"%d"}
										{$m=($work_order.duration%3600)/60}
										<td>Плановая длительность работ</td>
										<td>{if $h}{$h} ч {/if}{if $m}{$m} мин{/if}</td>
									</tr>

									<tr>
										<td>Адрес выполнения работ</td>
										<td>
											{if $work_order.building.connected != ''}<i class="fa fa-circle building-connected-{$work_order.building.connected}"></i>{/if}{$work_order.address.name}
										</td>
									</tr>
									<tr>
										<td>Контактное лицо</td>
										<td>
											{$order.contact.name}
											{if $order.customer_id}
											<a name="open_customer" class="pull-right" customer_id="{$order.customer_id}">
												<i class="fa fa-address-card-o" style="margin-right:8px;"></i>
											</a>
											{/if}
										</td>
									</tr>
									{foreach $order.contact.number as $n}
									<tr>
										<td>{$order_contact_type[$n.order_contact_type].name}</td>
										<td>
											{$n.num} <i class="comment">{$n.comment}</i>
										</td>
									</tr>
									{/foreach}
									<tr>
										<td>Номер заявки</td>
										<td>
											{$order.id}
											<a name="open_order" class="pull-right" order_id="{$order.id}">
												<i class="fa fa-list-alt" style="margin-right:8px;"></i>
											</a>

										</td>
									</tr>
									<tr>
										<td>Тип заявки</td>
										<td>
											{$order.order_type.name}
										</td>
									</tr>
									{if $order.descr != ''}
									<tr>
										<td>Дополнительная информация к заявке</td>
										<td>
											{$order.descr|escape|nl2br}
										</td>
									</tr>
									{/if}
								</tbody>
							</table>
						</div>
						
						
					</div>

					<div class="col-lg-6 col-md-12 form-section">
						<div class="form-group">
							<table class="table table-bordered">
								<thead>
									<tr><td>Наименование работ</td><td>Выполнена</td><td>НЕ выполнена</td><td>Действий не требуется</td></tr>
								</thead>
								<tbody>
									{foreach $work_order_task as $wot}
									<tr work_order_task>
										<td>{$wot.task.name} <i class="comment">{$wot.task.comment}</i></td>
										<td><input type="radio" class="form-control" name="work_order[work_order_task][{$wot.id}]" value="1" style="height:20px" {if $wot.task_status_id == 1}checked{/if}></td>
										<td><input type="radio" class="form-control" name="work_order[work_order_task][{$wot.id}]" value="2" style="height:20px" {if $wot.task_status_id == 2}checked{/if}></td>
										<td><input type="radio" class="form-control" name="work_order[work_order_task][{$wot.id}]" value="3" style="height:20px" {if $wot.task_status_id == 3}checked{/if}></td>
									</tr>
									{/foreach}
								</tbody>
							</table>
						</div>

						{if $work_order_material}
						<div class="form-group">
							<table class="table table-bordered">
								<thead>
									<tr><td style="width: 50%">Расходный материал</td><td style="width:150px">Количество</td><td></td></tr>
								</thead>
								<tbody>
									{foreach $work_order_material as $wom}
									<tr>
										<td>{$wom.material.name} {if $wom.material.unit} [ {$wom.material.unit} ] {/if} <i class="comment">{$wom.material.comment}</i></td>
										<td style="padding: 3px 3px;">
											<input type="text" class="form-control" 
											name="work_order[work_order_material][{$wom.material.id}]" 
											value="{$wom.value}" placeholder="0"
											validator="integer non-negative">
										</td>
										<td></td>
									</tr>
									{/foreach}
								</tbody>
							</table>
						</div>
						{/if}
						
						<div class="form-group">
							<table class="table table-bordered">
								<thead>
									<tr><td>Отчет</td></tr>
								</thead>
								<tbody>
									<tr>
										<td><textarea type="text" name="work_order[report]" class="form-control" style="height: 100px;" >{$work_order.report|escape}</textarea></td>
									</tr>
								</tbody>
							</table>
						</div>
						
						<div class="form-group">
							<table class="table table-bordered">
								<thead>
									<tr>
										<td colspan="2">Документы
											<a name="edit_document" class="pull-right" style="font-style: normal">
												<i class="fa fa-plus fa-green" style="margin-right:8px;"></i> Добавить
											</a>
										</td>
									</tr>
								</thead>
							</table>
						</div>
						
					</div>
					
					
				</div>


												
			</div>


		</form>
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							{$WOS_CANCELLED= 4}  {* Отменен *}
							{if $work_order.work_order_status_id != $WOS_CANCELLED}
							<a style="padding-top:8px;display: inline-block;margin-left:10px" name="btn_cancel_work_order" 
							confirm="Вы действительно хотите отменить данный заказ-наряд ?" 
							class="btn-delete"><i class="fa fa-remove"></i>Отменить заказ-наряд</a>
							<input name="btn_print_form" type="button" class="btn btn-close" value="Печатная форма" style="margin-left: 30px" />
							{/if}
						</div>
						<div class="pull-right panel-std-btn">
							{if $work_order.work_order_status_id != $WOS_CANCELLED}
								{if $work_order.work_order_status_id == 11 || 
									$work_order.work_order_status_id == 12 || 
									$work_order.work_order_status_id == 13}
									<input name="btn_save" type="button" class="btn btn-primary btn-ok" value="Закрыть заказ-наряд" disabled />
								{else}
									<input name="btn_save" type="button" class="btn btn-primary btn-ok" value="Изменить" />
								{/if}
							{/if}
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>