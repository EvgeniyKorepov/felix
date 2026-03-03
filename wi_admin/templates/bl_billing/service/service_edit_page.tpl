{capture name=service_fields}

	<input name="service[id]" type="hidden" value="{$service.id}" />
	<input name="service[tariff_id]" type="hidden" value="{$tariff_id}" />
	<input name="__trim_input" type="hidden" value="1" />

	{* меняем статус услуги для новой базовой услуги *}
	{if $service.id == 0 && $tariff_id != 0}
		{$service.auto_attach= 1}
		{$service.permissions= 0}
	{/if}

	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">
			<div class="form-group">
				<label class="col-xs-4 control-label"><a name="module_info_link" style="margin-right:8px;" target="_blank"  {if $service.id == 0}href_="https://wiki.felix-billing.ru/#/docs/module/" class="disabled"{else}href="https://wiki.felix-billing.ru/#/docs/module/{$service.service_class.module_name}"{/if}><i class="fa fa-question-circle"></i></a>Тип услуги</label>
				<div class="col-xs-8">
					<select name="service[service_class_id]" class="form-control" {if $service.id}disabled{/if}>
						<option></option>
						{foreach $service_class as $sc}
						<option value="{$sc.id}" module_name="{$sc.module_name}" {if $service.service_class_id == $sc.id}selected{/if}>{$sc.name}</option>
						{/foreach}
					</select>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Название</label>
				<div class="col-xs-8">
					<input name="service[name]" type="text" class="form-control" value="{$service.name|escape}">
				</div>
			</div>
			
			<div class="form-group">
				<label class="col-xs-4 control-label">Комментарий</label>
				<div class="col-xs-8">
					<input name="service[comment]" type="text" class="form-control" value="{$service.comment|escape}">
				</div>
			</div>

			{if $service_group}
			<div class="form-group">
				<label class="col-xs-4 control-label">Группа услуг</label>
				<div class="col-xs-8">
					<select name="service[service_group_id]" class="form-control" {if $tariff_id != 0}disabled{/if}>
						<option></option>
						{foreach $service_group as $g}
						<option value="{$g.id}" {if $service.service_group_id == $g.id}selected{/if}>{$g.name|escape}</option>
						{/foreach}
					</select>
				</div>
			</div>
			{/if}
			
			<div class="form-group">
				<label class="col-xs-4 control-label">{if $service.id}<a name="unlock_billing_scheme" warning="Изменение схемы тарификации подключенной услуги может привести к некорректной работе данной услуги. Разрешить изменение схемы тарификации ?"><i class="fa fa-lock" style="margin-right: 8px;"></i></a>{/if}Схема тарификации</label>
				<div class="col-xs-8">
					<input name="service[billing_scheme_id]" type="hidden" value="{$service.billing_scheme_id-0}" />
					<select name="service[billing_scheme_id]" class="form-control" {if $service.id}disabled{/if}>
						<option value="0" {if $service.billing_scheme_id == 0}selected{/if}>Определяется тарифным планом</option>
						{foreach $billing_scheme as $bs}
							{if $bs.scheme_type==0 || $service.billing_scheme_id == $bs.id}
								<option value="{$bs.id}" {if $service.billing_scheme_id == $bs.id}selected{/if}>{if $bs.scheme_type!=0}&#9888; {/if}{$bs.name}</option>
							{/if}
						{/foreach}
					</select>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-7 control-label">Ограничение на число периодов действия услуги</label>
				<div class="col-xs-5">
					<input name="service[period_limit]" type="text" class="form-control" 
					value="{if $service.period_limit}{$service.period_limit}{/if}" validate="number,non-negative" placeholder="Без ограничений" >
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Описание услуги</label>
				<div class="col-xs-8">
					<a name="service_info_expand" class="form-control btn-link info">
					<span>
					{if $service.info}
						{$service.info|escape|truncate:40:"...":true}
					{else}
						Добавить
					{/if}
					</span>
					<i class="fa fa-pencil"></i></a>
					<textarea name="service[info]" rows="10" type="text" class="form-control" style="display:none" >{$service.info}</textarea>
					<a name="service_info_collapse" style="display:none"><i class="fa fa-chevron-circle-up"></i></a>
				</div>
			</div>
			
		</div>

		<div class="col-lg-6 col-md-8 col-sm-12">

			<div class="form-group">
				<label class="col-xs-4 control-label">Статус услуги</label>
				<div class="col-xs-8">
					<select name="service[auto_attach]" type="text" class="form-control">
						{foreach $service_auto_attach as $id => $name}
						<option value="{$id}" {if $service.auto_attach == $id}selected{/if}>{$name}</option>
						{/foreach}
					</select>
				</div>
			</div>
		
			<div class="form-group">
				<label class="col-xs-4 control-label">Валюта списаний</label>
				<div class="col-xs-8">
					<input name="service[currency]" type="hidden" value="0" />
					<select name="service[currency]" class="form-control" {if $service.id || $tariff_id}disabled{/if}>
						{foreach $currency as $id => $c}
							{$selected= $service.currency == $id || ($settings.id == 0 && $c.default)}
							{if $c.active || $selected}
							<option value="{$id}" {if $selected}selected{/if}>{$c.name}</option>
							{/if}
						{/foreach}
					</select>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-9 control-label">Сумма периодического списания</label>
				<div class="col-xs-3">
					<input name="service[price_periodic]" type="text" class="form-control service_price" 
					value="{$service.price_periodic}" validate="non-empty,number,non-negative" >
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-9 control-label">Сумма списываемая при подключении услуги</label>
				<div class="col-xs-3">
					<input name="service[price_attach]" type="hidden" value="0" />
					<input name="service[price_attach]" type="text" class="form-control" 
					value="{$service.price_attach}" validate="non-empty,number,non-negative" >
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-9 control-label">Сумма списываемая при отключении услуги</label>
				<div class="col-xs-3">
					<input name="service[price_detach]" type="hidden" value="0" />
					<input name="service[price_detach]" type="text" class="form-control" 
					value="{$service.price_detach}" validate="non-empty,number,non-negative" >
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Видимость услуги</label>
				<div class="col-xs-8">
					<select name="service[visibility]" type="text" class="form-control">
						{foreach $service_visibility as $id => $name}
						<option value="{$id}" {if $service.visibility == $id}selected{/if}>{$name}</option>
						{/foreach}
					</select>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Доступные абоненту операции</label>
				<div class="col-xs-8">
					<select name="service[permissions]" type="text" class="form-control">
						{foreach $service_permissions as $id => $name}
						<option value="{$id}" {if $service.permissions == $id}selected{/if}>{$name}</option>
						{/foreach}
					</select>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Позиция в списке услуг</label>
				<div class="col-xs-3">
					<input name="service[position]" type="text" class="form-control" 
					value="{$service.position}" validate="integer" >
				</div>
			</div>

		</div>
	</div>

	<div name="service_params">

		{if $service.service_class.module_name}
			{include file="`$service.service_class.module_name`/service_params/service_params.tpl"}
		{/if}

	</div>


{/capture}

{if $view_mode=='page'}
<form name="fm_service" style="max-width:1300px;">

	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-page-header">
				{if $service.id}
					Услуга &laquo;<span name="label_service_name">{$service.name|escape}</span>&raquo;
				{else}
					Добавление новой услуги
				{/if}
				<span name="service_tariff_count">{include file="bl_billing/service/service_tariff_count.tpl"}</span>
			</div>
		</div>
	</div>
	
	{$smarty.capture.service_fields}

	<hr />


	<div class="row">
		<div class="col-lg-6 col-md-6 col-sm-12">
			
			<div class="form-group">
				<div class="col-xs-offset-4 col-xs-8">
					<nobr>
					{if $service.id}
					<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
					{else}
					<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
					{/if}
		
		
					<a name="btn_delete" class="btn-delete {if !$service.id}disabled{/if}"
						confirm="Вы действительно хотите удалить данную услугу ?" >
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
					confirm="Вы действительно хотите добавить копию данной услуги ?"
					class="btn btn-link {if !$service.id}disabled{/if}"><i class="fa fa-copy" style="margin-right: 8px"></i>Добавить копию услуги</a>
				</div>
			</div>			
		</div>

	</div>


</form>

{else if $view_mode=='form'}
<div id="{$win_id}" class="window" ctl="service_edit_form">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $service.id}
					Редактирование услуги &laquo;<span name="label_tariff_name">{$service.name|escape}</span>&raquo;
				{else}
					Добавление новой услуги
				{/if}
				{*$smarty.capture.service_tariff*}{* не используется в базовой услуге *}
				</h4>
			</div>

			<div class="modal-body">

				<form name="fm_service" class="form-horizontal form-inner-lrt">

					{$smarty.capture.service_fields}

				</form>
				
			</div>	<!-- /modal-body -->

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данную услугу ?" class="btn btn-link btn-delete" value="Удалить" />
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


	