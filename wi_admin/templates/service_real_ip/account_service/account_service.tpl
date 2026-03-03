
{$a=$account_service_info}

<div name="account_service_frame" ctl="service_real_ip_account_service" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="service_id" value="{$service_id}" >
	<input type="hidden" name="account_service_id" value="{$account_service_id}" >
	
    <ul name="account_service_tablist" class="nav nav-tabs">
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_real_ip_data]">Данные подключенной услуги</a></li>
		<li name="refresh_service_info" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
    </ul>

    <div class="tab-content">
        <div class="tab-pane" name="tab_real_ip_data">		
	        <div class="row form-inner" style="padding-bottom: 0;">
				<div class="col-md-6 col-sm-12">
					<table class="table table-frame table-info">
						<tbody>
							<tr>
								<td style="width: 250px;">Внешний IP-адрес</td>
								<td>{$a.real_ip}</td>
							</tr>
						</tbody>
					</table>
				</div>
			</div>
		</div>


	</div>

</div>