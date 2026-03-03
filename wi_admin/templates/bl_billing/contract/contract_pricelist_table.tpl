{include file='common/i18n/i18n.tpl'}

{if $pricelist}
	<input name="pricelist[id]" type="hidden" value="{$pricelist.id}" />

	<div class="form-group" style="padding-top:15px">
		<div class="col-xs-12">
			<div class="catalog-section-header pull-left" style="padding-bottom:15px">Тарифы включенные в персональный прайс-лист
			</div>
					<a name="del_pricelist" 
							class="pull-right" style="padding-top:4px"
							tariff_id="0"
							confirm="Вы действительно хотите удалить персональный прайс-лист ?"
							>Удалить прайс-лист</a>
		</div>
	</div>

	{if $pricelist_tariff}
	<div class="form-group">
		<div class="col-xs-12">
			<table class="table table-frame">
				<thead>
				<tr>
					<td width="60%">Название</td>
					<td width="15%">Стоимость</td>
					<td>Период</td>
					<td width="1px"></td>
					<td width="1px">
					<a name="del_pricelist_tariff" 
							tariff_id="0" class="pull-right"
							confirm="Вы действительно хотите очистить весь список доступных тарифов ?"
							><i class="fa fa-remove"></i></a>
					</td>
				</tr>
				</thead>
				<tbody name="tariff_table_container">
					{foreach $pricelist_tariff as $pt}
						<tr>
							<td>{$pt.tariff.name} <i class="comment">{$pt.tariff.comment}</i></td>
							<td>{$pt.tariff.price_periodic} {$currency[$pt.tariff.currency].short_name}</td>
							<td>
							{$pt.tariff.billing_scheme.billing_period_duration}
							{call 	name=print_period_unit 
									unit=$pt.tariff.billing_scheme.billing_period_unit 
									duration=$pt.tariff.billing_scheme.billing_period_duration
							}
							</td>
							<td>
							{if $pt.tariff.contract_id}
							<a name="edit_personal_tariff" 
							tariff_id="{$pt.tariff.id}" class="pull-right"
							><i class="fa fa-pencil-square-o"></i></a>
							{/if}
							</td>
							<td><a name="del_pricelist_tariff" 
							tariff_id="{$pt.tariff.id}" class="pull-right"
							confirm="Вы действительно хотите удалить выбранный тариф из списка доступных тарифов ?"
							><i class="fa fa-remove"></i></a></td>
						</tr>
					{/foreach}
				</tbody>
			</table>
		</div>
	</div>
	{/if}


	<div class="form-group">
		<div class="col-xs-12">
			<a name="add_pricelist_tariff" class="btn-link">
				<i class="fa fa-plus fa-green"></i>Добавить тарифы
			</a>
			<a name="add_personal_tariff" class="btn-link" style="padding-left:30px;">
				<i class="fa fa-plus fa-green"></i>Добавить персональный тариф
			</a>
		</div>
	</div>

{else}
	<div class="form-group" style="padding-top:15px">
		<div class="col-xs-12">
			<a name="add_personal_pricelist" class="btn-link"
			personal_pricelist_name="Персональный" 
			confirm="Добавить персональный прайс-лист для договора ?" buttons="Добавить|Отмена">
				<i class="fa fa-plus fa-green"></i>Персональный прайс-лист
			</a>
		</div>
	</div>
{/if}


{$got_personal_not_included= 0}
{foreach $tariff as $t}
	{$included= 0}
	{foreach $pricelist_tariff as $pt}
		{if $pt.tariff.id == $t.id}
			{$included= 1}
			{break}
		{/if}
	{/foreach}
	{if !$included}
		{$got_personal_not_included= 1}
		{break}
	{/if}
{/foreach}


{if $tariff && $got_personal_not_included}

	<div class="form-group" style="padding-top:15px">
		<div class="col-xs-12">
			<div class="catalog-section-header pull-left" style="padding-bottom:15px">Персональные тарифы не включенные в персональный прайс-лист
			</div>
		</div>
	</div>

	<div class="form-group">
		<div class="col-xs-12">
			<table class="table table-frame">
				<thead>
				<tr>
					<td width="60%">Название</td>
					<td width="15%">Стоимость</td>
					<td>Период</td>
					<td width="1px"></td>
					<td width="1px"></td>
				</tr>
				</thead>
				<tbody name="personal_tariff_table_container">
					{foreach $tariff as $t}
						{$included= 0}
						{foreach $pricelist_tariff as $pt}
							{if $pt.tariff.id == $t.id}
								{$included= 1}
								{break}
							{/if}
						{/foreach}
						{if !$included}
						<tr>
							<td>{$t.name|escape} <i class="comment">{$t.comment}</i></td>
							<td>{$t.price_periodic} {$currency[$t.currency].short_name}</td>
							<td>
							{$t.billing_scheme.billing_period_duration}
							{call 	name=print_period_unit 
									unit=$t.billing_scheme.billing_period_unit 
									duration=$t.billing_scheme.billing_period_duration
							}
							</td>
							<td><a name="edit_personal_tariff" 
							tariff_id="{$t.id}" class="pull-right"
							><i class="fa fa-pencil-square-o"></i></a></td>
							<td>
							{if $pricelist}
							<a name="add_pricelist_personal_tariff" 
							confirm="Добавить данный тариф в персональный прайс-лист ?"
							tariff_id="{$t.id}" class="pull-right"
							><i class="fa fa-plus fa-green"></i></a>
							{else}
							<a class="btn-link disabled pull-right"
							><i class="fa fa-plus fa-green"></i></a>
							{/if}
							</td>
						</tr>
						{/if}
					{/foreach}
				</tbody>
			</table>
		</div>
	</div>

{/if}