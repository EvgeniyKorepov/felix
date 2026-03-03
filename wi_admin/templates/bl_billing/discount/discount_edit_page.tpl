{capture name=discount_fields}

	<input name="discount[id]" type="hidden" value="{$discount.id}" />
	<input name="__trim_input" type="hidden" value="1" />

	
	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">
			<div class="form-group">
				<label class="col-xs-4 control-label">Тип скидки</label>
				<div class="col-xs-8">
					<select name="discount[discount_class_id]" class="form-control" {if $discount.id}disabled{/if}>
						<option></option>
						{foreach $discount_class as $dc}
						<option value="{$dc.id}" {if $discount.discount_class_id == $dc.id}selected{/if}>{$dc.name}</option>
						{/foreach}
					</select>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Название</label>
				<div class="col-xs-8">
					<input name="discount[name]" type="text" class="form-control" value="{$discount.name|escape}">
				</div>
			</div>
			
			<div class="form-group">
				<label class="col-xs-4 control-label">Комментарий</label>
				<div class="col-xs-8">
					<input name="discount[comment]" type="text" class="form-control" value="{$discount.comment|escape}">
				</div>
			</div>

			{if $discount_group}
			<div class="form-group">
				<label class="col-xs-4 control-label">Группа скидок</label>
				<div class="col-xs-8">
					<select name="discount[discount_group_id]" class="form-control" {if $tariff_id != 0}disabled{/if}>
						<option></option>
						{foreach $discount_group as $g}
						<option value="{$g.id}" {if $discount.discount_group_id == $g.id}selected{/if}>{$g.name|escape}</option>
						{/foreach}
					</select>
				</div>
			</div>
			{/if}
			
		</div>

		<div class="col-lg-6 col-md-8 col-sm-12">
			<div class="form-group">
				<label class="col-xs-4 control-label">Описание скидки</label>
				<div class="col-xs-8">
					<textarea name="discount[info]" rows="7" type="text" class="form-control" >{$discount.info}</textarea>
				</div>
			</div>

		</div>
	</div>

	<div name="discount_params">
		{if $discount.discount_class.module_name}
			{include file="`$discount.discount_class.module_name`/discount_params/discount_params.tpl"}
		{/if}

	</div>


{/capture}


<form name="fm_discount" style="max-width:1300px;">

	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-page-header">
				{if $discount.id}
					Скидка &laquo;<span name="label_discount_name">{$discount.name|escape}</span>&raquo;
				{else}
					Добавление новой скидки
				{/if}
			</div>
		</div>
	</div>
	
	{$smarty.capture.discount_fields}

	<hr />


	<div class="row">
		<div class="col-lg-6 col-md-6 col-sm-12">
			
			<div class="form-group">
				<div class="col-xs-offset-4 col-xs-8">
					<nobr>
					{if $discount.id}
					<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
					{else}
					<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
					{/if}
		
		
					<a name="btn_delete" class="btn-delete {if !$discount.id}disabled{/if}"
						confirm="Вы действительно хотите удалить данную скидку ?" >
					<i class="fa fa-remove"></i>Удалить 
					</a>
					<!--a name="btn_detach" class="btn-delete {if !$discount.id}disabled{/if}"
						confirm="Вы действительно хотите отключить данную скидку для всех учетных записей ?" >
					<i class="fa fa-ban"></i>Отключить у всех 
					</a-->
					</nobr>
				</div>
			</div>
		
		</div>
		<div class="col-lg-6 col-md-6 col-sm-12">
			<div class="form-group">
				<div class="pull-right">
					<a name="btn_copy" type="button" 
					copy_suffix=" (Копия)"
					confirm="Вы действительно хотите добавить копию данной скидки ?"
					class="btn btn-link {if !$discount.id}disabled{/if}"><i class="fa fa-copy" style="margin-right: 8px"></i>Добавить копию скидки</a>
				</div>
			</div>			
		</div>

	</div>


</form>
