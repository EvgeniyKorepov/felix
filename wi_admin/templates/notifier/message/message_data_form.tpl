{include file="common/i18n/i18n.tpl"}

{$m=$message}


<div id="{$win_id}" class="window" ctl="message_data_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Информация об уведомлении
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<table class="table table-frame">
					<thead>
						<tr>
							<td colspan="2">Общая информация</td>
						</tr>
					</thead>
					<tbody>
						<tr>
							<td width="30%">Внутренний ID:</td><td>{$m.id}</td>
						</tr>
						<tr>
							<td>Дата создания:</td><td>{$m.date_add|date_format:$i18n.date_format.date}&nbsp;<sup>{$m.date_add|date_format:$i18n.date_format.time}</sup></td>
						</tr>
						<tr>
							<td>Дата отправки:</td><td>{$m.date_send|date_format:$i18n.date_format.date}&nbsp;<sup>{$m.date_send|date_format:$i18n.date_format.time}</sup></td>
						</tr>
						<tr>
							<td>Дата удаления:</td><td>{$m.date_del|date_format:$i18n.date_format.date}&nbsp;<sup>{$m.date_del|date_format:$i18n.date_format.time}</sup></td>
						</tr>
						<tr>
							<td>Тип доставки:</td><td>{$notify_delivery[$m.delivery].name}</td>
						</tr>
						<tr>
							<td>Номер:</td><td>{$m.num|escape}</td>
						</tr>
						{if $m.token}
						<tr>
							<td>Токен:</td><td>
								{if $m.token|escape|mb_strlen > 40}
									{$m.token|mb_substr:0:40|escape}<span class="object-info-min">
									...
									</span><span class="object-info-more">
										ещё
									</span><span class="object-info-extra">{$m.token|mb_substr:40|escape}</span>
									<span class="object-info-less">
										свернуть
									</span>
								{else}
									{$m.token|escape}
								{/if}
							</td>
						</tr>
						{/if}
						<tr>
							<td>Статус:</td><td><nobr><i class="fa fa-circle message-status" status="{$m.send_status}"></i>{$send_status[$m.send_status]}</nobr></td>
						</tr>
						<tr>
							<td>Инициатор:</td><td>{$initiator_type[$m.initiator_type]}
								{if $m.initiator_type == 1}
									 ( {if $m.admin.name}{$m.admin.name}{else}{$m.admin.login}{/if} )
								{/if}
							</td>
						</tr>						
						<tr>
							<td>Тип уведомления:</td><td>{if $m.message_type}{$message_type[$m.message_type].name}{else}-{/if}</td>
						</tr>
						{if $m.caption}
						<tr>
							<td>Заголовок уведомления:</td><td>{$m.caption|escape|nl2br}</td>
						</tr>
						{/if}
						<tr>
							<td>Текст уведомления:</td><td>{$m.message|escape|nl2br}</td>
						</tr>

					</tbody>
				</table>

				{if $m.data}
				<table class="table table-frame">
					<thead>
						<tr>
							<td colspan="2">Дополнительная информация</td>
						</tr>
					</thead>
					<tbody>
						{foreach $m.data as $k => $v}
						{if $message_data[$k]}
						<tr>
							<td width="30%">{$message_data[$k].name|escape}:</td>
							<td style="word-break: break-all">{$v|escape|nl2br}</td>
						</tr>
						{/if}
						{/foreach}
					</tbody>
				</table>
				{/if}
			</div>	<!-- /modal-body -->
		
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
