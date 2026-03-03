{include file="common/i18n/i18n.tpl"}

{function name=service_table}
	<table class="table table-frame table-hover">
		<thead>
			<tr>
				<td width="400px">Название</td><td>Стоимость услуги</td><td>Статус</td><td>Доступные операции</td><td>Видимость</td>
			</tr>
		</thead>
		<tbody name="service_table_container">
			{foreach $service as $s}
			{if $service_group_id}
				{if $s.service_group_id != $service_group_id}{continue}{/if}
			{else}
				{if $s.service_group.tariff_service_group != 0 && $s.service_group.tariff_service_group != ''}{continue}{/if}
			{/if}
			<tr>
				<td>{$s.name} <i class="comment">{$s.comment}</i></td>
				<td>
					{$s.price_periodic} {$currency[$s.currency].short_name}
					{if $s.price_attach}
						<br>подключение: {$s.price_attach} {$currency[$s.currency].short_name}
					{/if}
					{if $s.price_detach}
						<br>отключение: {$s.price_detach} {$currency[$s.currency].short_name}
					{/if}
				</td>
				<td>{if $s.auto_attach}Подключена{else}Не подключена{/if}</td>
				<td>{$service_permissions[$s.permissions]}</td>
				<td>{$service_visibility[$s.visibility]}</td>
			</tr>
			{/foreach}
		</tbody>
	</table>
{/function}


<div id="{$win_id}" class="window" ctl="tariff_info_form">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Информация о тарифном плане
				</h4>
			</div>

			<div class="modal-body form-horizontal">

				<div class="row">
					<div class="col-sm-12">
						
							<ul class="nav nav-tabs" style="margin-bottom: 30px">
								<li class="active"><a data-toggle="tab" style="margin:0 30px" ><span>Общая информация</span></a></li>
							</ul>						
					</div>
				</div>
				
				
				<div class="row">
					<div class="col-sm-12">
				
						<table class="table table-striped table-frame table-info" style="margin-bottom: 60px">
							<tbody>
								<tr>
									<td width="20%">Название:</td><td>{$tariff.name|escape}<i class="comment" style="margin-left:20px">{$tariff.comment|escape}</i></td>
								</tr>
								<tr>
									{if $tariff.billing_scheme.charge_tariff}
									<td>Сумма списания:</td><td>{$tariff.price_periodic} {$currency[$tariff.currency].short_name}<i class="comment" style="margin-left:20px">( периодическое списание )</i></td>
									{else}
									<td>Стоимость тарифа:</td><td>{$tariff.price_periodic} {$currency[$tariff.currency].short_name}</td>
									{/if}
								</tr>
								<tr>
									<td>Схема тарификации:</td><td>{$tariff.billing_scheme.name|escape}</td>
								</tr>
								{if $tariff.next_tariff_id}
								<tr>
									<td>Переключать на тариф:</td><td>{$next_tariff.name|escape}<span style="margin-left:30px">через <b>{$tariff.next_in_period}</b> расчетных периодов после подключения</span></td>
								</tr>
								{/if}
								<tr>
									<td>Группа тарифных планов:</td><td>{$tariff_group.name|escape}<i class="comment">{$tariff_group.comment|escape}</i></td>
								</tr>
								<tr>
									<td>Описание тарифа:</td><td>
										<div class="tariff-info hidden-sm-up">
										{assign var="br" value=$tariff.info|strpos:"\n"}
										{if $br}
											{$tariff.info|substr:0:$br}
											<span class="object-info-min">
												...
											</span>
											<span class="object-info-more">
												ещё
											</span>
											<span class="object-info-extra">
												{$tariff.info|substr:($br+1)|nl2br}
											</span>
											<span class="object-info-less">
												свернуть
											</span>
										{else}
											{$tariff.info}
										{/if}		
										</div>									
									</td>
								</tr>
							</tbody>
						</table>

					</div>
				</div>

				
				<div class="row">
					<div class="col-sm-12">
						
							<ul class="nav nav-tabs" style="margin-bottom: 30px">
								<li class="active"><a data-toggle="tab" style="margin:0 30px" ><span>Услуги</span></a></li>
							</ul>						
					</div>
				</div>

				
				
				<div class="row">
					<div class="col-xs-12">
						{call name=service_table }
						{foreach $service_group	as $sg}
							{$in_group=0}
							{foreach $service as $s}
								{if $s.service_group_id == $sg.id}{$in_group= 1}{/if}
							{/foreach}
							{if $in_group}
							<div style="font-size: 16px;padding-bottom: 15px;margin-top: 30px;">{if $sg.tariff_service_name != ''}{$sg.tariff_service_name}{else}{$sg.name}{/if}</div>
							{call name=service_table service_group_id=$sg.id}
							{/if}
						{/foreach}

					</div>
				</div>
				
				
				
				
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
