{capture name=tariff_fields}

{$next_tariff_id= $tariff.next_tariff_id}
{function name=tariff_tree}
	{foreach $tariff as $t}
	<option value="{$t.id}" {if $t.id == $next_tariff_id}selected{/if}>{$t.name|escape}</option>
	{/foreach}
	{foreach $group|@sortby:"name" as $g}
	<optgroup label="{$g.name|escape}">
		{call name=tariff_tree group=$g.tariff_group tariff=$g.tariff}
	</optgroup>
	{/foreach}
{/function}
		

	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">

			{if $tariff.contract_id}
			<div class="form-group">
				<label class="col-xs-4 control-label">Договор</label>
				<div class="col-xs-8">
					<input type="text" class="form-control" value="{$contract.num|escape}" disabled>
				</div>
			</div>
			{/if}

			<div class="form-group">
				<label class="col-xs-4 control-label">Название</label>
				<div class="col-xs-8">
					<input name="tariff[name]" type="text" class="form-control" value="{$tariff.name|escape}">
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Комментарий</label>
				<div class="col-xs-8">
					<input name="tariff[comment]" type="text" class="form-control" value="{$tariff.comment|escape}">
				</div>
			</div>

			{if $tariff.contract_id}
			{else}
			<div class="form-group">
				<label class="col-xs-4 control-label">Группа тарифных планов</label>
				<div class="col-xs-8">
					<select name="tariff[tariff_group_id]" class="form-control">
						<option></option>
						{foreach $tariff_group as $g}
						<option value="{$g.id}" {if $tariff.tariff_group_id == $g.id}selected{/if}>{$g.name|escape}</option>
						{/foreach}
					</select>
				</div>
			</div>
			{/if}

			
			
			{$charge_tariff= $tariff.billing_scheme.charge_tariff}
			<div class="form-group" {if $charge_tariff == 0}style="display:none"{/if}>
				<label class="col-xs-4 control-label">Сумма списания</label>
				<div class="col-xs-3">
					<input charge_tariff="1" name="tariff[price_periodic]" type="text" class="form-control" 
					{if $charge_tariff == 0}disabled{/if}
					value="{$tariff.price_periodic}" validate="non-empty,number,non-negative" >
				</div>
				<div class="col-xs-5">
					<i class="comment" style="margin-left:-20px">( периодическое списание )</i>
				</div>
			</div>

			<div class="form-group" {if $charge_tariff != 0 || $charge_tariff == ''}style="display:none"{/if}>
				<label class="col-xs-4 control-label">Стоимость тарифа</label>
				<div class="col-xs-3">
					<input charge_tariff="0" name="tariff[price_periodic]" type="text" class="form-control" 
					{if $charge_tariff != 0 || $charge_tariff == ''}disabled{/if}
					value="{$tariff.price_periodic}" validate="non-empty,number,non-negative"
					readonly>
				</div>
				<div class="col-xs-5">
					<i class="comment" style="margin-left:-20px">( стоимость подключенных услуг )</i>
				</div>
			</div>
			

			<div class="form-group">
				<label class="col-xs-4 control-label">Описание тарифа</label>
				<div class="col-xs-8">
					<a name="tariff_info_expand" class="form-control btn-link info">
					<span>
					{if $tariff.info}
						{if $tariff.info|escape|mb_strlen > 40}
							{$tariff.info|escape|mb_substr:0:40} ...
						{else}
							{$tariff.info|escape}
						{/if}
					{else}
						Добавить
					{/if}
					</span>
					<i class="fa fa-pencil"></i></a>
					<textarea name="tariff[info]" rows="10" type="text" class="form-control" style="display:none" >{$tariff.info}</textarea>
					<a name="tariff_info_collapse" style="display:none"><i class="fa fa-chevron-circle-up"></i></a>
				</div>
			</div>

		</div>

		<div class="col-lg-6 col-md-8 col-sm-12">

			<div class="form-group">
				<label class="col-xs-4 control-label">Валюта списаний</label>
				<div class="col-xs-8">
					<input name="tariff[currency]" type="hidden" value="{$tariff.currency}" />
					<select name="tariff[currency]" class="form-control" {if $tariff.id}disabled{/if}>
						{foreach $currency as $id => $c}
							{$selected= $tariff.currency == $id || ($settings.id == 0 && $c.default)}
							{if $c.active || $selected}
							<option value="{$id}" {if $selected}selected{/if}>{$c.name}</option>
							{/if}
						{/foreach}
					</select>
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">{if $tariff.id}<a name="unlock_billing_scheme" warning="Изменение схемы тарификации действующего тарифного плана может привести к некорректной работе тарифного плана. Разрешить изменение схемы тарификации ?"><i class="fa fa-lock" style="margin-right: 8px;"></i></a>{/if}Схема тарификации</label>
				<div class="col-xs-8">
					<input type="hidden" name="tariff[billing_scheme_id]" value="{$tariff.billing_scheme_id}">
					<select name="tariff[billing_scheme_id]" class="form-control" {if $tariff.id}disabled{/if}>
						<option value="0"></option>
						{foreach $billing_scheme as $bs}
						<option value="{$bs.id}" charge_tariff="{$bs.charge_tariff}"
							{if $tariff.billing_scheme_id == $bs.id}selected{/if}
						>{$bs.name}</option>
						{/foreach}
					</select>
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Стоимость смены тарифа</label>
				<div class="col-xs-8" name="tariff_transition_table_container">
					{include file="bl_billing/tariff_transition/tariff_transition_table.tpl"}
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label" style="padding-left:0">Автоматическое переключение</label>
				<div class="col-xs-8" name="tariff_next_table_container">
					{include file="bl_billing/tariff_next/tariff_next_table.tpl"}
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Позиция в списке тарифов</label>
				<div class="col-xs-2">
					<input name="tariff[position]" type="text" class="form-control" 
					value="{$tariff.position}" validate="integer" >
				</div>
			</div>
			
			<!--div class="form-group">
				<label class="col-xs-4 control-label">Переключать на тариф</label>
				<div class="col-xs-8">
					<select name="tariff[next_tariff_id]" class="form-control">
						<option value="0"></option>
						{call name=tariff_tree group=$tariff_tree.tariff_group tariff=$tariff_tree.tariff}
					</select>
				</div>
			</div>

			<div name="next_in_period" class="form-group" {if !$tariff.next_tariff_id}style="display: none;"{/if}>
				<label class="col-xs-4 control-label">Через</label>
				<div class="col-xs-2">
					<input name="tariff[next_in_period]" type="text" class="form-control" {if !$tariff.next_tariff_id}disabled{/if} 
					value="{$tariff.next_in_period}" validate="integer,positive" >
				</div>
				<label class="col-xs-6 control-label" style=" text-align: left">
					расчетных периодов после подключения
				</label>
			</div-->
				


		</div>
	</div>


	<div name="tariff_service">

		{include file="bl_billing/tariff_service/tariff_service_table.tpl"}

	</div>

	<div class="row">
		<div class="col-sm-12">

			<a name="add_basic_service" class="btn-link">
				<i class="fa fa-plus fa-green"></i>Добавить базовую услугу
			</a>
			<a name="add_service" class="btn-link" style="padding-left:30px;">
				<i class="fa fa-plus fa-green"></i>Добавить дополнительные услуги
			</a>

		</div>
	</div>
{/capture}


{if $view_mode=='page'}
<form name="fm_tariff" class="form-horizontal" style="max-width:1300px;">
	<input name="tariff[id]" type="hidden" value="{$tariff.id}" />
	<input name="__trim_input" type="hidden" value="1" />

	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-page-header">
				{if $tariff.id}
					Тарифный план &laquo;<span name="label_tariff_name">{$tariff.name|escape}</span>&raquo;
				{else}
					Добавление нового тарифного плана
				{/if}
			</div>
		</div>
	</div>

	{$smarty.capture.tariff_fields}

	<hr />

	<div class="row">
		<div class="col-lg-6 col-md-6 col-sm-12">
			
			<div class="form-group">
				<div class="col-xs-offset-4 col-xs-8">
					<nobr>
					{if $tariff.id}
					<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
					{else}
					<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
					{/if}
		
		
					<a name="btn_delete" class="btn-delete {if !$tariff.id}disabled{/if}"
						confirm="Вы действительно хотите удалить данный тарифный план ?" >
					<i class="fa fa-remove"></i>Удалить 
					</a>
					</nobr>
				</div>
			</div>
		
		</div>
		<div class="col-lg-6 col-md-6 col-sm-12">
			<div class="form-group">
				<div class="pull-right">
					<a name="btn_copy" type="button" 
					copy_suffix=" (Копия)"
					confirm="Вы действительно хотите добавить копию данного тарифного плана ?"
					class="btn btn-link {if !$tariff.id}disabled{/if}"><i class="fa fa-copy" style="margin-right: 8px"></i>Добавить копию тарифного плана</a>
				</div>
			</div>			
		</div>
	</div>
</form>



{else if $view_mode=='form'}
<div id="{$win_id}" class="window" ctl="tariff_edit_form">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $tariff.id}
					{if $tariff.contract_id}
					Персональный тарифный план &laquo;<span name="label_tariff_name">{$tariff.name|escape}</span>&raquo;
					{else}
					Тарифный план &laquo;<span name="label_tariff_name">{$tariff.name|escape}</span>&raquo;
					{/if}
				{else}
					{if $tariff.contract_id}
					Новый персональный тарифный план
					{else}
					Новый тарифный план
					{/if}
				{/if}
				</h4>
			</div>

			<div class="modal-body">
				<form name="fm_tariff" class="form-horizontal form-inner-lrt">
					<input name="tariff[id]" type="hidden" value="{$tariff.id}" />
					<input name="tariff[contract_id]" type="hidden" value="{$tariff.contract_id}" />
					<input name="__trim_input" type="hidden" value="1" />

					{$smarty.capture.tariff_fields}

				</form>
				
			</div>	<!-- /modal-body -->

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный тарифный план ?" class="btn btn-link btn-delete" value="Удалить" />
						</div>
						<div class="pull-right">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
							<input name="btn_save" type="button" class="btn" value="Записать" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>{/if}

