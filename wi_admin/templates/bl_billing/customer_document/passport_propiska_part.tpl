	<div class="form-group">		
		{$propiska_type= 2}
		{if $customer_document.data.propiska}{$propiska_type= 1}{/if}
		<div class="dropdown col-md-2 col-xs-4">
			<a class="btn btn-link dropdown-toggle" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" style="float: right;padding-right: 0;margin-right: -15px;">
			<span class="caret" style="margin-right: 8px;"></span>Адрес регистрации
			</a>

			<ul class="dropdown-menu" >
				<li><a class="dropdown-item" propiska_type="1">Одной строкой</a></li>
				<li><a class="dropdown-item" propiska_type="2">Структурированный адрес</a></li>
			</ul>
		</div>

		<div class="col-md-10 col-xs-8" propiska_type="1" {if $propiska_type != 1}style="display:none"{/if}>
			<input name="customer_document[data][propiska]" type="text" class="form-control" value="{$customer_document.data.propiska|escape}"
			{if $propiska_type != 1}disabled{/if}
			>
		</div>
		<div class="col-md-10 col-xs-8" propiska_type="2" {if $propiska_type != 2}style="display:none"{/if}>
			<div class="row">
				<div class="col-lg-3 col-md-4">
					<label class="control-label">Страна<i class="required">*</i></label>
					<input name="customer_document[data][propiska_strana]" type="text" class="form-control" value="{if $customer_document.id==0 && ($customer_document.customer_document_type==1 || $customer_document.customer_document_type==3)}Россия{else}{$customer_document.data.propiska_strana|escape}{/if}"
					{if $propiska_type != 2}disabled{/if}
					validate="non-empty">
				</div>
				<div class="col-lg-3 col-md-4">
					<label class="control-label">Область</label>
					<input name="customer_document[data][propiska_oblast]" type="text" class="form-control" value="{$customer_document.data.propiska_oblast|escape}"
					{if $propiska_type != 2}disabled{/if}>
				</div>
				<div class="col-lg-5 col-md-4">
					<label class="control-label">Район, Муниципальный округ</label>
					<input name="customer_document[data][propiska_okrug]" type="text" class="form-control" value="{$customer_document.data.propiska_okrug|escape}"
					{if $propiska_type != 2}disabled{/if}>
				</div>
			</div>
			<div class="row">
				<div class="col-lg-3 col-md-3">
					<label class="control-label"><nobr>Город, поселок, деревня<i class="required">*</i></nobr></label>
					<input name="customer_document[data][propiska_gorod]" type="text" class="form-control" value="{$customer_document.data.propiska_gorod|escape}"
					{if $propiska_type != 2}disabled{/if}
					validate="non-empty">
				</div>
				<div class="col-lg-3 col-md-3">
					<label class="control-label">Улица<i class="required">*</i></label>
					<input name="customer_document[data][propiska_ulitsa]" type="text" class="form-control" value="{$customer_document.data.propiska_ulitsa|escape}"
					{if $propiska_type != 2}disabled{/if}
					validate="non-empty">
				</div>
				<div class="col-lg-2 col-md-2">
					<label class="control-label"><nobr>Дом, строение<i class="required">*</i></nobr></label>
					<input name="customer_document[data][propiska_dom]" type="text" class="form-control" value="{$customer_document.data.propiska_dom|escape}"
					{if $propiska_type != 2}disabled{/if}
					validate="non-empty">
				</div>
				<div class="col-lg-1 col-md-2">
					<label class="control-label">Корпус</label>
					<input name="customer_document[data][propiska_korpus]" type="text" class="form-control" value="{$customer_document.data.propiska_korpus|escape}"
					{if $propiska_type != 2}disabled{/if}>
				</div>
				<div class="col-lg-2 col-md-2">
					<label class="control-label">Квартира</label>
					<input name="customer_document[data][propiska_kvartira]" type="text" class="form-control" value="{$customer_document.data.propiska_kvartira|escape}"
					{if $propiska_type != 2}disabled{/if}>
				</div>
			</div>
			<div class="row">
				<div class="col-lg-3 col-md-4">
					<label class="control-label">Почтовый индекс</label>
					<input name="customer_document[data][propiska_indeks]" type="text" class="form-control" value="{$customer_document.data.propiska_indeks|escape}"
					{if $propiska_type != 2}disabled{/if}>
				</div>
			</div>
		</div>
	</div>
