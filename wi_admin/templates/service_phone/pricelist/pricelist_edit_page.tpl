{include file="service_phone/service_params/i18n.tpl"}
<form name="fm_pricelist" class="form-horizontal" style="max-width:1300px;">
	<input name="pricelist[id]" type="hidden" value="{$pricelist.id}" />
	<input name="__trim_input" type="hidden" value="1" />

	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-page-header">
				{if $pricelist.id}
					Таблица тарификации &laquo;<span name="label_pricelist_name">{$pricelist.name|escape}</span>&raquo;
				{else}
					Добавление новой таблицы тарификации
				{/if}
			</div>
		</div>
	</div>

	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">

			<div class="form-group">
				<label class="col-xs-4 control-label">Группа</label>
				<div class="col-xs-8">
					<select name="pricelist[pricelist_group_id]" class="form-control">
						<option></option>
						{foreach $pricelist_group as $g}
						<option value="{$g.id}" {if $pricelist.pricelist_group_id == $g.id}selected{/if}>{$g.name|escape}</option>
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
	
		</div>

		<div class="col-lg-6 col-md-8 col-sm-12">

			<div class="form-group">
				<label class="col-xs-4 control-label">Валюта списаний</label>
				<div class="col-xs-8">
					<select name="pricelist[currency]" class="form-control" {if $pricelist.id}disabled{/if}>
						{foreach $currency as $id => $c}
						<option value="{$id}" {if $pricelist.currency == $id}selected{/if}>{$c.name}</option>
						{/foreach}
					</select>
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Комментарий</label>
				<div class="col-xs-8">
					<input name="pricelist[comment]" type="text" class="form-control" value="{$pricelist.comment|escape}">
				</div>
			</div>

		</div>
	</div>


	<div name="direction_table">

		{include file="service_phone/direction/direction_table.tpl"}

	</div>

	<div class="row">
		<div class="col-sm-12">

			<a name="{if $pricelist.id}add_direction{/if}" class="btn-link {if !$pricelist.id}disabled{/if}">
				<i class="fa fa-plus fa-green"></i>Добавить направление
			</a>
			<a name="{if $pricelist.id}add_direction_from_file{/if}" class="btn-link {if !$pricelist.id}disabled{/if}" style="padding-left:30px;">
				<i class="fa fa-plus fa-green"></i>Добавить направления из файла
			</a>

		</div>
	</div>

	<hr />

	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">
			
			<div class="form-group">
				<div class="col-xs-offset-4 col-xs-8">
					<nobr>
					{if $pricelist.id}
					<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
					{else}
					<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
					{/if}
		
		
					<a name="btn_delete" class="btn-delete {if !$pricelist.id}disabled{/if}"
						confirm="Вы действительно хотите удалить данную таблицу тарификации ?" >
					<i class="fa fa-remove"></i>Удалить 
					</a>
					</nobr>
				</div>
			</div>
		
		</div>
	</div>
</form>