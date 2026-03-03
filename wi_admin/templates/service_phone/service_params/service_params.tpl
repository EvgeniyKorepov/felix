{include file="service_phone/service_params/i18n.tpl"}
<div name="service_phone_service_params" ctl="service_phone_service_params">

	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">

			<div class="catalog-section-header2">Параметры услуги</div>	

			<div class="form-group">
				<label class="col-xs-4 control-label">Округление (сек)</label>
				<div class="col-xs-3">
					<input name="service[service_params][rounding]" type="text" class="form-control" value="{$service_params.rounding}">
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label" style="padding-left:0">Задержка тарификации (сек)</label>
				<div class="col-xs-3">
					<input name="service[service_params][delay]" type="text" class="form-control" value="{$service_params.delay}">
				</div>
			</div>
	
		</div>


		<div class="col-lg-6 col-md-8 col-sm-12">

			<div class="catalog-section-header2">Таблицы тарификации телефонных вызовов</div>

			{if $service_pricelist}

			<table class="table table-frame">
				<thead>
				<tr>
					<td>Тип вызовов</td><td>Таблица тарификации</td><td></td>
				</tr>
				</thead>
				<tbody name="service_phone_service_pricelist_table">
				{foreach $service_pricelist as $sp}
				<tr>
					<td>{$call_direction[$sp.call_direction]}</td>
					<td>
					{if $sp.pricelist_id}
					{$sp.pricelist.name}{if $sp.pricelist.comment}<i class="comment">{$sp.pricelist.comment}</i>{/if}
					{else}
					Не тарифицировать
					{/if}
					</td>
					<td>
					<a name="edit_service_pricelist" service_pricelist_id="{$sp.id}" class="pull-right"><i class="fa fa-pencil"></i></a>
					</td>
				</tr>
				{/foreach}
				</tbody>
			</table>
			{/if}
			<a name="add_service_pricelist" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить таблицу тарификации</a>

		</div>
	</div>



</div>