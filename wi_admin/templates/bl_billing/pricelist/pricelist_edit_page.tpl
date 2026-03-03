<form name="fm_pricelist" class="form-horizontal" >
	<input name="pricelist[id]" type="hidden" value="{$pricelist.id}" />
	<input name="__trim_input" type="hidden" value="1"  />

	<div class="catalog-page-header">
		{if $pricelist.id}
			Прайс-лист &laquo;<span name="label_pricelist_name">{$pricelist.name|escape}</span>&raquo;
		{else}
			Добавление нового прайс-листа
		{/if}
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">Базовый договор</label>
		<div class="col-xs-8">
			<select name="pricelist[contract_id]" class="form-control">
				{foreach $contract as $c}
				<option value="{$c.id}"{if $pricelist.contract_id == $c.id} selected{/if}>{$c.num}</option>
				{/foreach}
			</select>
		</div>
	</div>


	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="pricelist[name]" type="text" class="form-control" value="{$pricelist.name|escape}">
		</div>
	</div>


	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<input name="pricelist[comment]" type="text" class="form-control" value="{$pricelist.comment|escape}">
		</div>
	</div>


	<div name="pricelist_tariff" style="padding-top:30px;">

		{include file="bl_billing/pricelist/pricelist_tariff_table.tpl"}

	</div>

	<div class="row">
		<div class="col-sm-12">

			<a name="add_pricelist_tariff" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить тарифы</a>

		</div>
	</div>

	<hr />




	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $pricelist.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$pricelist.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данный прайс-лист ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
