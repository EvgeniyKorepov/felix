{include file="common/i18n/i18n.tpl"}

<div id="{$win_id}" class="window" ctl="inv_item_form" >
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
		<form name="fm_inv_item" class="form-horizontal">
			<input name="inv_item[id]" type="hidden" value="{$inv_item.id}" />
			<input name="__trim_input" type="hidden" value="1" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Карточка ТМЦ
				</h4>
			</div>

			<div class="modal-body" >
				<div class="row form-inner-lrb">
					<div class="col-xs-12">
						<table class="table table-bordered table-striped" style="margin-top:15px;">
							<tr>
								<td colspan="2" style="border-bottom: 2px solid #ddd;font-style: italic;">Параметры ТМЦ</td>
								<td rowspan="0" style="width:400px;background-color:#fff;">
									<div style="display: table-cell;width:400px;height: 280px;vertical-align: middle;text-align:center;padding: 5px;">
										{if $filemtime}
										<img name="inv_item_type_image" src="/php/api.php?method=bl_inventory.inv_item_type.inv_item_type_image.get&id={$inv_item.inv_item_type_id}#{$filemtime}" style="max-width: 100%;max-height: 100%;">
										{else}
										<i class="fa fa-4x fa-picture-o" style="color: #e9e9e9;align-self: center;"></i>
										{/if}
									</div>
								</td>					
							</tr>
							<tr>
								<td style="width:300px">ID</td><td>{$inv_item.id}</td>
							</tr>
							<tr>
								<td>Тип ТМЦ</td><td>{$inv_item.inv_item_type.name}<i class="comment">{$inv_item.inv_item_type.comment}</i></td>
							</tr>
							{if $inv_item.serial_item}
								{foreach $sn_type as $id => $st}
									{if $inv_item.sn[$id] != ''}
										<tr>
											<td>{$st.name}</td><td>{$inv_item.sn[$id]}</td>
										</tr>
									{/if}
								{/foreach}
							{else}
								<tr>
									<td>Количество</td><td>{$inv_item.quantity} {$inv_item.inv_item_type.unit}</td>
								</tr>
							{/if}
							<tr>
								<td>Тип размещения</td>
								<td class="location_type_{$inv_item.location_type}">{$location_type[$inv_item.location_type].name}</td>
							</tr>
							<tr>
								<td>Данные размещения</td><td>{$inv_item.location.name}{*<i class="comment">{$inv_item.location.comment}*}</td>
							</tr>
							{if $inv_item.payment.id}
							<tr>
								<td>Платеж</td>
								<td>{$inv_item.payment.sum} {$currency[$inv_item.payment.currency].sign}</td>
							</tr>
							{/if}
							<tr>
								<td>Дата поступления / размещения</td>
								<td>{$inv_item.date_incoming|date_format:$i18n.date_format.date} / {$inv_item.date_last_movement|date_format:$i18n.date_format.date}</td>
							</tr>
							<tr>
								<td>Доп. информация</td>
								<td>{$inv_item.info|escape|nl2br}<a name="edit_info" info="{$inv_item.info|escape}"><span>{if $inv_item.info == ''}Добавить{/if}</span><i class="fa fa-pencil" style="margin-left: 8px"></i></a></td>
							</tr>

						</table>
					</div>
					
					<div class="col-xs-12">
						<div class="form-section-name2">История перемещений ТМЦ</div>
						
						<table class="table table-bordered table-hover table-striped" style="margin-top:15px;" name="inv_movement_table">
							<thead>
								<tr>
									<td>ID</td>
									<td>Дата</td>
									<td>Откуда</td>
									<td>Куда</td>
									<td>Инициатор</td>
									{*<td>Документ</td>
									<td>Доп. информация</td>*}
								</tr>
							</thead>
							<tbody>
								{foreach $inv_movement as $m}
									<tr>	
										<td class="td-link" style="min-width: 80px">
											<a inv_movement_id="{$m.id}">{$m.id}</a>
										</td>
										<td style="min-width: 100px">
											{$m.date_add|date_format:$i18n.date_format.date}
										</td>
										<td style="min-width: 200px" class="location_type_{$m.src_location_type}">
											{if $m.src_location_type == 0}
												Новое поступление ТМЦ
											{else}
												{$location_type[$m.src_location_type].name}{if $m.src_location_id}: {/if}
												{$m.src_location.name}{*<i class="comment">{$m.src_location.comment}</i>*}
											{/if}
										</td>
										<td style="min-width: 200px" class="location_type_{$m.dst_location_type}">
											{$location_type[$m.dst_location_type].name}{if $m.dst_location_id}: {/if}
											{$m.dst_location.name}{*<i class="comment">{$m.dst_location.comment}</i>*}
										</td>
										<td>
											{$m.worker.name|escape}
										</td>
										{*<td>
											{$m.inv_document_list|replace:"|":" №"|replace:"\n":", "}
										</td>
										<td>
											{$m.info}
										</td>*}
									</tr>
								{/foreach}
							</tbody>
						</table>
					</div>
					<div class="col-xs-12">
						<a name="add_movement"><i class="fa fa-plus fa-green" style="margin-right:8px;"></i>Новое перемещение ТМЦ
						</a>
					</div>
				</div>
		
			</div>

		</form>
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>