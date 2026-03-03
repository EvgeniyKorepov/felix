
{$a=$account_service_info}

<div name="account_service_frame" ctl="service_promised_payment_account_service" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="service_id" value="{$service_id}" >
	
    <ul name="account_service_tablist" class="nav nav-tabs">
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_promised_payment_data]">Параметры обещанного платежа</a></li>
		<li name="refresh_service_info" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
    </ul>

    <div class="tab-content">
        <div class="tab-pane" name="tab_promised_payment_data">		
	        <div class="row form-inner">
				<div class="col-md-6 col-sm-12">
					<table class="table table-frame table-info">
						<tbody>
							<tr>
								<td style="width: 250px;">Сумма</td>
								<td>{$a.sum} {$currency[$a.currency].sign}</td>
							</tr>
							<tr>
								<td>Дата подключения</td>
								<td>{$a.date_start|date_format:$i18n.date_format.datetime}</td>
							</tr>
							<tr>
								<td>Оплатить до</td>
								<td>{$a.date_finish|date_format:$i18n.date_format.datetime}</td>
							</tr>
						</tbody>
					</table>
				</div>
			</div>
		</div>


	</div>

</div>