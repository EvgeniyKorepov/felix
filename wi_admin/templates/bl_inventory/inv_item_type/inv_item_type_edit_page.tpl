<form name="fm_inv_item_type_image" style="display:none" enctype="multipart/form-data" method="post"
	upload_max_filesize="{$upload_max_filesize}"
	upload_overlimit_message="Ошибка загрузки. Максимальный размер файла: {$upload_max_filesize}"
>
	<input name="inv_item_type_id" type="hidden" value="{$inv_item_type.id}" />
	<input name="inv_item_type_image" style="display: none;" type="file"/>
</form>

<form name="fm_inv_item_type" class="form-horizontal" style="max-width:1400px" >
	<input name="inv_item_type[id]" type="hidden" value="{$inv_item_type.id}" />
	<input name="__trim_input" type="hidden" value="1"  />

	<div class="catalog-page-header">
		{if $inv_item_type.id}
			Тип ТМЦ &laquo;<span name="label_inv_item_type_name">{$inv_item_type.name|escape}</span>&raquo;
		{else}
			Добавление нового типа ТМЦ
		{/if}
	</div>

	<div class="row">
		<div class="col-md-12 col-lg-6">

			<div class="form-group">
				<label class="col-xs-4 control-label">Группа</label>
				<div class="col-xs-8">
					<select name="inv_item_type[inv_item_type_group_id]" class="form-control">
						<option></option>
						{foreach $inv_item_type_group as $g}
						<option value="{$g.id}" {if $inv_item_type.inv_item_type_group_id == $g.id}selected{/if}>{$g.name|escape}</option>
						{/foreach}
					</select>
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Название</label>
				<div class="col-xs-8">
					<input name="inv_item_type[name]" type="text" class="form-control" value="{$inv_item_type.name|escape}">
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Комментарий</label>
				<div class="col-xs-8">
					<input name="inv_item_type[comment]" type="text" class="form-control" value="{$inv_item_type.comment|escape}">
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Описание типа ТМЦ</label>
				<div class="col-xs-8">
					<textarea name="inv_item_type[info]" class="form-control">{$inv_item_type.info|escape}</textarea>
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label"></label>
				<div class="col-xs-8">
					<input name="inv_item_type[serial_item]" type="hidden" value="0" >
					<div class="checkbox">
						<label><input name="inv_item_type[serial_item]" type="checkbox" value="1"
						{if $inv_item_type.serial_item == 1}checked{/if}
						>При добавлении ТМЦ на склад требуется указать идентификационные номера</label>
					</div>
				</div>							
			</div>

			<div sn_type_list class="form-group" style="border: 1px solid #ccc;padding: 10px;margin-right: 0;{if !$inv_item_type.serial_item}display: none;{/if}">
				<label class="col-xs-4 control-label">Типы идентификационных номеров для ТМЦ</label>
				<div class="col-xs-8">
					<input name="inv_item_type[data][sn_type]" type="hidden" value="" >
					{foreach $sn_type as $id => $st}
					<div class="checkbox">
						<label><input name="inv_item_type[data][sn_type][]" type="checkbox" value="{$id}"
						{if $id|in_array:$inv_item_type.data.sn_type}checked{/if}
						>{$st.name}{*if $st.short_name} ( {$st.short_name} ){/if*}</label>
					</div>
					{/foreach}
				</div>							
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Единица измерения</label>
				<div class="col-xs-4">
					<input name="inv_item_type[unit]" type="text" class="form-control" value="{$inv_item_type.unit|escape}">
				</div>
			</div>

			{if $module.bl_billing}
			<div class="form-group">
				<label class="col-xs-4 control-label"></label>
				<div class="col-xs-8">
					<div class="checkbox">
						<label><input name="customer_payment" type="checkbox" value="1"
						{if $inv_item_type.data.customer_payment_sum}checked{/if}
						>При установке абоненту, выполнять списание ДС с лицевого счета абонента</label>
					</div>
				</div>							
			</div>

			<div class="form-group" {if !$inv_item_type.data.customer_payment_sum}style="display:none"{/if} customer_payment_sum>
				<label class="col-xs-4 control-label">Тип списания</label>
				<div class="col-xs-4">
					<select name="inv_item_type[data][customer_payment_type_id]" class="form-control" {if !$inv_item_type.data.customer_payment_sum}disabled{/if}>

					{foreach $payment_type as $pt}
						{if $pt.flags || ($pt.id == $inv_item_type.data.customer_payment_type_id)}
						{$selected=$pt.id == $inv_item_type.data.customer_payment_type_id}
						<option value="{$pt.id}" {if $selected}selected{/if}>{$pt.name}</option>
						{/if}
					{/foreach}

					</select>
				</div>
			</div>

			<div class="form-group" {if !$inv_item_type.data.customer_payment_sum}style="display:none"{/if} customer_payment_sum>
				<label class="col-xs-4 control-label">Валюта списания</label>
				<div class="col-xs-4">
					<select name="inv_item_type[data][customer_payment_currency]" class="form-control">
						{foreach $currency as $id => $c}
							{$selected= $inv_item_type.data.customer_payment_currency == $id || ($inv_item_type.id == 0 && $c.default)}
							{if $c.active || $selected}
							<option value="{$id}" {if $selected}selected{/if}>{$c.name}</option>
							{/if}
						{/foreach}
					</select>
				</div>
			</div>

			<div class="form-group" {if !$inv_item_type.data.customer_payment_sum}style="display:none"{/if} customer_payment_sum>
				<label class="col-xs-4 control-label">Сумма списания</label>
				<div class="col-xs-4">
					<input name="inv_item_type[data][customer_payment_sum]" type="text" class="form-control" value="{$inv_item_type.data.customer_payment_sum}" {if !$inv_item_type.data.customer_payment_sum}disabled{/if}
					validate="integer">
				</div>
			</div>


			{/if}



		</div>
		<div class="col-md-12 col-lg-6">
			<div class="form-group">
				<div class="col-md-8 col-md-offset-4 col-lg-offset-1">
				<table class="table table-striped">
					<tr>
						<td style="width:1px;background-color:#fff;border-top: 0;padding: 0;">
							<div style="border:1px solid #ddd;margin-bottom:8px;display: table-cell;width:400px;height: 280px;vertical-align: middle;text-align:center;padding: 5px;">
								
								<img name="inv_item_type_image" src="/php/api.php?method=bl_inventory.inv_item_type.inv_item_type_image.get&id={$inv_item_type.id}#{$filemtime}" style="{if !$filemtime}display:none;{/if}max-width: 100%;max-height: 100%;">
								
								<i name="inv_item_type_image_stub" class="fa fa-4x fa-picture-o" style="color: #e9e9e9;align-self: center;{if $filemtime}display:none{/if}"></i>
							</div>
							<div style="width:400px">
								<a {if $inv_item_type.id}name="upload_image"{else}class="disabled"{/if}><span>Загрузить изображение</span><i class="fa fa-pencil" style="margin-left: 8px"></i></a>
								<a style="float:right" name="remove_image" class="btn-delete {if !($inv_item_type.id && $filemtime)}disabled{/if}"
								confirm="Вы действительно хотите удалить изображение ТМЦ ?"
								><span>Удалить</span><i class="fa fa-remove" style="margin-left: 8px"></i></a>
							</div>

							<div name="file_progress" class="progress" style="margin-bottom:0;display:none">
							  <div class="progress-bar progress-bar-striped active" style="width:0"></div>
							</div>

						</td>					
					</tr>
				</table>
				</div>
			</div>
		</div>
	</div>
	<div class="row">
		<div class="col-md-12 col-lg-6">
			<hr />

			<div class="form-group">
				<div class="col-xs-offset-4 col-xs-8">
					{if $inv_item_type.id}
					<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
					{else}
					<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
					{/if}


					<a name="btn_delete" class="btn-delete {if !$inv_item_type.id}disabled{/if}"
						confirm="Вы действительно хотите удалить данный тип ТМЦ ?" >
					<i class="fa fa-remove"></i>Удалить 
					</a>
				</div>
			</div>

		</div>
	</div>

</form>
	