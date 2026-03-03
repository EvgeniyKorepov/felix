
<div name="account_service_frame" ctl="service_access_code_account_service" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="service_id" value="{$service_id}" >

    <ul name="account_service_tablist" class="nav nav-tabs">
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_lifestream_data]">Выданные коды доступа</a></li>
		<li name="refresh_service_info" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
    </ul>

    <div class="tab-content">
        <div class="tab-pane" name="tab_lifestream_data">		
	        <div class="row form-inner">
				<div class="col-xs-12">
					<table class="table table-frame">
						<thead>
							<tr>
								<td>Код доступа</td><td>Дата выдачи</td><td>Группа кодов доступа</td>
							</tr>
						</thead>
						<tbody>
							{foreach $access_code_entry as $e}
							<tr>
								<td>
									{$n= $e.code|count_characters-4}
									{$e.code|substr:0:2}{"*"|str_repeat:$n}{$e.code|substr:-2:2}
								</td>
								<td>
									{date("d.m.Y",$e.date_of_issue)} <sup>	{date("H:i",$e.date_of_issue)}</sup>
								</td>
								<td>
									{$e.group_name}
								</td>
							</tr>
							{/foreach}
						</tbody>
					</table>
				</div>
			</div>
		</div>


	</div>

</div>