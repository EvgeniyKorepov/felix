<div class="row">

<div class="col-md-6 col-sm-12">
	<div class="form-group">
		<label class="col-xs-4 control-label">Номер<i class="required">*</i></label>
		<div class="col-xs-8">
			<input name="customer_document[data][num]" type="text" class="form-control" value="{$customer_document.data.num}"
			validate="non-empty">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<input name="customer_document[comment]" type="text" class="form-control" value="{$customer_document.comment|escape}"
			>
		</div>
	</div>

</div>
	
<div class="col-md-6 col-sm-12">
	<div class="form-group">
		<label class="col-xs-4 control-label">Дата</label>
		<div class="col-lg-3 col-xs-4">
			<input name="customer_document[data][date]" type="text" class="form-control" value="{$customer_document.data.date}{$customer_document.data.contract_date}"
			mask="99.99.9999"
			{if $req}validate="non-empty"{/if}>
		</div>
	</div>
</div>

<div class="col-xs-12">

	<div class="form-group">
		<label class="col-xs-2 control-label">Доп. информация</label>
		<div class="col-xs-10">
			<textarea name="customer_document[data][info]" style="height:100px" type="text" class="form-control">{$customer_document.data.info|escape}</textarea>
		</div>
	</div>
</div>
	
<div class="col-xs-12">
	<div class="form-group">
		<div class="col-xs-offset-2 col-xs-10" name="customer_document_file_table" >
			{include file="bl_billing/customer_document/customer_document_file_table.tpl"}
		</div>
	</div>
</div>





</div>