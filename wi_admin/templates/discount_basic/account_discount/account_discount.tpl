
{$ad=$account_discount}
{$d=$discount}

<div name="account_discount_frame" ctl="discount_basic_account_discount" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="discount_id" value="{$discount_id}" >
	<input type="hidden" name="account_discount_id" value="{$account_discount_id}" >
	
    <ul name="account_discount_tablist" class="nav nav-tabs">
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_discount_data]">Данные подключенной скидки</a></li>
		<li name="refresh_discount_info" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
    </ul>

    <div class="tab-content">
        <div class="tab-pane" name="tab_discount_data">		
	        <div class="row form-inner">
				<div class="col-sm-12">
					<table class="table table-frame table-info-gray">
						<tbody>
							<tr>
								<td width="200px">Название скидки</td>
								<td>{$ad.discount.name|escape} <i class="comment">{$ad.discount.comment|escape}</i>
								</td>
							</tr>
							<tr>
								<td>Тип скидки</td>
								<td>{$ad.discount.discount_class.name|escape}
								</td>
							</tr>
							<tr>
								<td>Значение скидки</td>
								<td>{$d.params.value|escape} {if $d.discount_class_id == 101}%{else if $d.discount_class_id == 102}{$currency[$personal_account.currency].sign}{/if}
								</td>
							</tr>
							<tr>
								<td>Период действия скидки</td>
								<td>
									{if $ad.date_detach}
										{$ad.date_attach|date_format:$i18n.date_format.date}
											<sup>{$ad.date_attach|date_format:$i18n.date_format.time}</sup>
										&nbsp;&ndash;&nbsp;
										{$ad.date_detach|date_format:$i18n.date_format.date}
											<sup>{$ad.date_detach|date_format:$i18n.date_format.time}</sup>
									{else}
										с&nbsp;{$ad.date_attach|date_format:$i18n.date_format.date}
											<sup>{$ad.date_attach|date_format:$i18n.date_format.time}</sup>
									{/if}
								</td>
							</tr>
							<tr>
								<td>Описание скидки</td>
								<td style="font-weight:normal">
									{$d.info|escape|nl2br}
								</td>
							</tr>

						</tbody>
					</table>
				</div>
			</div>
		</div>


	</div>

</div>