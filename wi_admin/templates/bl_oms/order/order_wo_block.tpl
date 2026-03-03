<div class="form-group">
	<div name="" class="col-xs-12" >
		{foreach $work_order as $wo}
			<table class="table table-bordered">
				<thead>
					<tr>
						<td colspan="2">
							Заказ-наряд №{$wo.id}
							<a name="edit_work_order" class="pull-right" work_order_id="{$wo.id}">
								<i class="fa fa-pencil-square-o"></i>
							</a>
						</td>
					</tr>
				</thead>
				<tbody>
					<tr>
						<td width="30%">Статус</td>
						<td><i class="fa fa-circle work_order-status-{$wo.work_order_status_id}"></i>{$wo.work_order_status.name}</td>
					</tr>
					<tr>
						<td>Тип работ</td>
						<td>{$wo.task_list|replace:"\n":', '}</td>
					</tr>
					<tr>
						{$h=($wo.duration/3600)|string_format:"%d"}
						{$m=($wo.duration%3600)/60}

						<td>Дата начала работ</td>
						<td>{$wo.date_start|date_format:$i18n.date_format.date} <sup>{$wo.date_start|date_format:$i18n.date_format.time}</sup>
							<span class="pull-right">Плановая длительность работ: {if $h}{$h} ч {/if}{if $m}{$m} мин{/if}</span>
						</td>
					</tr>

					<tr>
						<td>Постановщик</td>
						<td>{if !empty($wo.admin.name)}{$wo.admin.name}{else}{$wo.admin.login}{/if}
							<span class="pull-right">Дата создания: {$wo.date_add|date_format:$i18n.date_format.date} <sup>{$wo.date_add|date_format:$i18n.date_format.time}</sup></span>
						</td>
					</tr>
					<tr>
						<td>Ответственный</td>
						<td>{$wo.worker.name}{if $wo.worker.comment}<i class="comment">{$wo.worker.comment}</i>{/if}</td>
					</tr>
					{if $wo.report != ''}
					<tr>
						<td>Отчет</td>
						<td>{$wo.report|escape}</td>
					</tr>
					{/if}
					{if $wo.material_list != ''}
					<tr>
						<td>Расходные материалы</td>
						<td>{$wo.material_list|replace:"\n":', '}</td>
					</tr>
					{/if}
				</tbody>
			</table>
		{/foreach}
	</div>
</div>