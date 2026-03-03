<form name="fm_order_type" class="form-horizontal">
	<input name="order_type[id]" type="hidden" value="{$order_type.id}" />

	<div class="catalog-page-header">
		{if $order_type.id}
			Тип заявок &laquo;<span name="label_order_type_name">{$order_type.name|escape}</span>&raquo;
		{else}
			Добавление нового типа заявок
		{/if}
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Группа</label>
		<div class="col-xs-8">
			<select name="order_type[order_type_group_id]" class="form-control">
				<option>&nbsp;</option>
				{foreach $order_type_group as $g}
				<option value="{$g.id}" {if $order_type.order_type_group_id == $g.id}selected{/if}>{$g.name|escape}</option>
				{/foreach}
			</select>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="order_type[name]" type="text" class="form-control" value="{$order_type.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<textarea name="order_type[comment]" type="text" class="form-control">{$order_type.comment|escape}</textarea>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Ответственный &laquo;по умолчанию&raquo;</label>
		<div class="col-xs-8">
			<select name="order_type[params][worker_id]" class="form-control">
				<option value="0">Не назначать</option>
				<option value="-1">Создатель заявки</option>
				{foreach $worker as $w}
					<option value="{$w.id}" {if $order_type.params.worker_id == $w.id}selected{/if}>{$w.name}{if $w.comment} ({$w.comment}){/if}</option>
				{/foreach}

				{foreach $worker_group as $wg}
					<optgroup label="{$wg.name}">
					{foreach $wg.worker as $w}
						<option value="{$w.id}" {if $order_type.params.worker_id == $w.id}selected{/if}>{$w.name}{if $w.comment} ({$w.comment}){/if}</option>
					{/foreach}
					</optgroup>
				{/foreach}
			</select>
		</div>
	</div>
	{if $module['bl_billing']}
	<div class="form-group">
		<label class="col-xs-4 control-label"></label>
		<div class="col-xs-8">
			<div class="checkbox">
				<label>
					<input name="order_type[params][customer_card]" type="hidden" value="0" >
					<input name="order_type[params][customer_card]" 
					type="checkbox" value="1" {if $order_type.params.customer_card}checked="checked"{/if}>Заявка создается из карточки абонента
				</label>
			</div>
		</div>
	</div>
	{/if}
	{if $module['cat_address']}
	<div class="form-group">
		<label class="col-xs-4 control-label"></label>
		<div class="col-xs-8">
			<div class="checkbox">
				<nobr><label>
					<input name="order_type[params][update_building_connection]" type="hidden" value="0" >
					<input name="order_type[params][update_building_connection]" 
					type="checkbox" value="1" {if $order_type.params.update_building_connection}checked="checked"{/if}>Обновлять статус подключения дома при закрытии заявки
				</label></nobr>
			</div>
		</div>
	</div>
	{/if}
	{if $module['bl_billing'] && $module['cat_connection'] && $module['cat_address']}
	<div class="form-group">
		<label class="col-xs-4 control-label"></label>
		<div class="col-xs-8">
			<div class="checkbox">
				<nobr><label>
					<input name="order_type[params][update_customer_connection]" type="hidden" value="0" >
					<input name="order_type[params][update_customer_connection]" 
					type="checkbox" value="1" {if $order_type.params.update_customer_connection}checked="checked"{/if}>Обновлять статус подключения абонента при закрытии заявки
				</label></nobr>
			</div>
		</div>
	</div>
	{/if}
	<div class="form-group">
		<label class="col-xs-4 control-label"></label>
		<div class="col-xs-8">
			<div class="checkbox">
				<nobr><label>
					<input name="order_type[params][check_duplicates]" type="hidden" value="0" >
					<input name="order_type[params][check_duplicates]" 
					type="checkbox" value="1" {if $order_type.params.check_duplicates}checked="checked"{/if}>Проверять на повторные заявки по адресу проведения работ
				</label></nobr>
			</div>
		</div>
	</div>


	<div name="order_type_task" style="padding-top:30px;">

		{include file="bl_oms/order_type/order_type_task_table.tpl"}

	</div>

	<div class="row">
		<div class="col-sm-12">

			<a name="add_task" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить работы</a>

		</div>
	</div>


	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $order_type.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$order_type.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данный тип заявок ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
