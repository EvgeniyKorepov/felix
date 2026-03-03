
{$a=$account_service_info}

<div name="account_service_frame" ctl="service_freeze_account_service" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="service_id" value="{$service_id}" >
	<input type="hidden" name="account_service_id" value="{$account_service_id}" >
	
    <ul name="account_service_tablist" class="nav nav-tabs">
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_freeze_data]">Данные подключенной услуги</a></li>
		<li name="refresh_service_info" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
    </ul>

    <div class="tab-content">
        <div class="tab-pane" name="tab_freeze_data">		
	        <div class="row form-inner">
				<div class="col-md-6 col-sm-12">
					<table class="table table-frame table-info">
						<tbody>
							<tr>
								<td style="width: 250px;">Статус заморозки</td>
								<td>
									{if $a.status == 0}Запланирована
									{else if $a.status == 1}Действует
									{else if $a.status == -1}Закрыта
									{/if}
								</td>
							</tr>
							<tr>
								<td>Дата начала заморозки</td>
								<td>{$a.date_start|date_format:$i18n.date_format.datetime}</td>
							</tr>
							<tr>
								<td>Дата окончания заморозки</td>
								<td>{$a.date_finish|date_format:$i18n.date_format.datetime}</td>
							</tr>
							<tr>
								<td>Длительность заморозки</td>
								{assign var=duration value=((($a.date_finish-$a.date_start)/86400)|round:0)}
								<td>{$duration} {$tools->get_number_ending({$duration},array('день','дня','дней'))}</td>
							</tr>
						</tbody>
					</table>
				</div>
			</div>
		</div>


	</div>

</div>