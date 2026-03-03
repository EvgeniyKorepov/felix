<div class="row">
<div class="col-md-6 col-sm-12">
	
	<div class="form-group">
		<label class="col-xs-4 control-label">Серия<i class="required">*</i> / Номер<i class="required">*</i></label>
		<div class="col-xs-4">
			<input name="customer_document[data][seriya]" type="text" class="form-control" value="{$customer_document.data.seriya}" {if !$customer_document.id}autofocus{/if}
			validate="non-empty">
		</div>
		<div class="col-xs-4">
			<input name="customer_document[data][nomer]" type="text" class="form-control" value="{$customer_document.data.nomer}"
			validate="non-empty">
		</div>
	</div>


	<div class="form-group">
		<label class="col-xs-4 control-label">Фамилия<i class="required">*</i></label>
		<div class="col-xs-8">
			<input name="customer_document[data][familiya]" type="text" class="form-control" value=
			"{if $customer_document.id}{$customer_document.data.familiya}{else}{$customer.data.last_name}{/if}"
			validate="non-empty">
		</div>
	</div>
	
	<div class="form-group">
		<label class="col-xs-4 control-label">Имя<i class="required">*</i></label>
		<div class="col-xs-8">
			<input name="customer_document[data][imya]" type="text" class="form-control" value=
			"{if $customer_document.id}{$customer_document.data.imya}{else}{$customer.data.first_name}{/if}"
			validate="non-empty">
		</div>
	</div>
	
	<div class="form-group">
		<label class="col-xs-4 control-label">Отчество</label>
		<div class="col-xs-8">
			<input name="customer_document[data][otchestvo]" type="text" class="form-control" value=
			"{if $customer_document.id}{$customer_document.data.otchestvo}{else}{$customer.data.patronymic}{/if}"
			>
		</div>
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">Гражданство</label>
		<div class="col-xs-8">
			<input name="customer_document[data][grazhdanstvo]" type="text" class="form-control" value="{$customer_document.data.grazhdanstvo|escape}">
		</div>
	</div>
	
	
		<div class="form-group">
			<label class="col-xs-4 control-label">Пол</label>
			<div class="col-lg-2 col-xs-4">
				<select name="customer_document[data][pol]" class="form-control" style="padding:0; text-align:center;">
					<option></option>
					<option value="М" style="padding:0; text-align:center;" {if $customer_document.data.pol == 'М'}selected{/if}>М</option>
					<option value="Ж" style="padding:0; text-align:center;" {if $customer_document.data.pol == 'Ж'}selected{/if}>Ж</option>
				</select>
			</div>
			<div style="font-size:10px;width:100px;" class="visible-xs visible-sm visible-md">&nbsp;</div>
			<label class="col-lg-3 col-xs-4 control-label" style="padding-left:0">Дата&nbsp;рождения</label>
			<div class="col-lg-3 col-xs-4">
				<input name="customer_document[data][data_rogdeniya]" type="text" class="form-control" value=
				"{$customer_document.data.data_rogdeniya}"
				mask="99.99.9999"
				>
			</div>
		</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">Место рождения</label>
		<div class="col-xs-8">
			<input name="customer_document[data][mesto_rogdeniya]" type="text" class="form-control" value="{$customer_document.data.mesto_rogdeniya|escape}">
		</div>
	</div>

	

</div>

<div class="col-md-6 col-sm-12">

	
	<div class="form-group">
		<label class="col-xs-4 control-label">Кем выдан</label>
		<div class="col-xs-8">
			<input name="customer_document[data][kem_vidan]" type="text" class="form-control" value="{$customer_document.data.kem_vidan|escape}"
			>
		</div>
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label" style="padding-left: 0;">Номер, дата принятия решения</label>
		<div class="col-lg-5 col-xs-4">
			<input name="customer_document[data][nomer_resheniya]" type="text" class="form-control" value="{$customer_document.data.nomer_resheniya|escape}"
			>
		</div>
		<div class="col-lg-3 col-xs-4">
			<input name="customer_document[data][data_resheniya]" type="text" class="form-control" value="{$customer_document.data.data_resheniya}"
			mask="99.99.9999"
			>
		</div>
	</div>
	
	
	<div class="form-group">
		<label class="col-xs-4 control-label">Дата выдачи документа</label>
		<div class="col-lg-3 col-xs-4">
			<input name="customer_document[data][data_vidachi]" type="text" class="form-control" value="{$customer_document.data.data_vidachi}"
			mask="99.99.9999"
			>
		</div>
	</div>
	
	<div class="form-group">
		<label class="col-xs-4 control-label">Действителен по</label>
		<div class="col-lg-3 col-xs-4">
			<input name="customer_document[data][deistvitelen_po]" type="text" class="form-control" value="{$customer_document.data.data_vidachi}"
			mask="99.99.9999"
			>
		</div>
	</div>
	

	<div class="form-group">
		<label class="col-xs-4 control-label">&nbsp;</label>
		<div class="col-xs-8">
		</div>
	</div>

	<div class="form-group">
		<label class="col-xs-4 control-label">Доп. информация</label>
		<div class="col-xs-8">
			<textarea name="customer_document[comment]" type="text" class="form-control">{$customer_document.comment|escape}</textarea>
		</div>
	</div>



</div>



<div class="col-xs-12">

	{include file="bl_billing/customer_document/passport_propiska_part.tpl"}

</div>

<div class="col-xs-12">
	<div class="form-group">
		<div class="col-xs-offset-2 col-xs-10" name="customer_document_file_table" >
			{include file="bl_billing/customer_document/customer_document_file_table.tpl"}
		</div>
	</div>
</div>





</div>