<form name="fm_contract" class="form-horizontal" style="max-width:1200px; min-height:500px;">
	<input name="contract[id]" type="hidden" value="{$contract.id}" />
	<input name="contract[customer_id]" type="hidden" value="0" />
	<input name="contract[invoice_method]" type="hidden" value="1" />
	<input name="__trim_input" type="hidden" value="1"  />

	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-page-header">
				{if $contract.id}
					Базовый договор &laquo;<span name="label_contract_num">{$contract.num|escape}</span>&raquo;
				{else}
					Добавление нового базового договора
				{/if}
			</div>
		</div>
	</div>


	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">
			<div class="form-group">
				<label class="col-xs-4 control-label">Название</label>
				<div class="col-xs-8">
					<input name="contract[num]" type="text" class="form-control" value="{$contract.num|escape}">
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-4 control-label">Комментарий</label>
				<div class="col-xs-8">
					<input name="contract[comment]" type="text" class="form-control" value="{$contract.comment|escape}">
				</div>
			</div>
			<!--div class="form-group">
				<label class="col-xs-4 control-label">Формат номера</label>
				<div class="col-xs-8">
					<div class="input-group">
						<input name="contract[data][num_format]" type="text" 
						class="form-control" value="{$contract.data.num_format|escape}">
						<div class="input-group-btn dropdown">
							<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown">
							<i class="fa fa-code"></i> <span class="caret"></span>
							</button>	
							<ul class="dropdown-menu dropdown-menu-right">
								{literal}
								<li name="num_format" value="{index:5}"><a><b>{index:5}</b> - порядковый номер (5 цифр)</a></li>
								<li name="num_format" value="{rnd:8:n}"><a><b>{rnd:8:n}</b> - случайное число (8 цифр)</a></li>
								<li name="num_format" value="{rnd:8:ncC}"><a><b>{rnd:8:ncC}</b> - случайная строка, (8 символов)</a></li>
								<li name="num_format" value="{date:%Y}"><a><b>{date:%Y}</b> - текущий год (4 цифры)</a></li>
								<li name="num_format" value="{date:%y}"><a><b>{date:%y}</b> - текущий год (2 цифры)</a></li>
								<li name="num_format" value="{date:%d.%m.%Y}"><a><b>{date:%d.%m.%Y}</b> - текущая дата</a></li>
								{/literal}
							</ul>
						</div>
					</div>
				</div>
			</div-->
			
			<div class="form-group">
				<label class="col-xs-4 control-label"></label>
				<div class="col-xs-6">
					<div class="checkbox">
						<label>
							<input type="hidden" name="contract[data][default]" value="0">
							<input name="contract[data][default]" 
							type="checkbox" value="1" {if $contract.data.default }checked="checked"{/if}>Использовать &quot;по умолчанию&quot;
						</label>
					</div>
				</div>
			</div>

		</div>

		<div class="col-lg-6 col-md-8 col-sm-12">
			<div class="form-group">
				<label class="col-xs-4 control-label">Типы абонентов</label>
				<div class="col-xs-8">
					<select name="contract[data][customer_type]" multiple="multiple" class="form-control multiselect">
					<!--option value="-1" {if $contract.data.customer_type[-1]}selected{/if}>любые</option-->
					{foreach $customer_type as $id => $ct}
						<option value="{$id}" {if $contract.data.customer_type[$id]}selected{/if}>{$ct.name}</option>
					{/foreach}
					</select>
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Типы учетных записей</label>
				<div class="col-xs-8">
					<select name="contract[data][account_type]" multiple="multiple" class="form-control multiselect">
					<!--option value="-1" {if $contract.data.account_type[-1]}selected{/if}>любые</option-->
					{foreach $account_type as $id => $at}
						{if $at.active || $contract.data.account_type[$id]}
						<option value="{$id}" {if $contract.data.account_type[$id]}selected{/if}>{$at.name}</option>
						{/if}
					{/foreach}
					</select>
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label" style="padding-left: 0">Шаблоны договоров</label>
				<div class="col-xs-8">
					<select name="contract[data][contract_template]" multiple="multiple" class="form-control multiselect">
					{foreach $contract_template as $id => $ct}
						{if $ct.active || $contract.data.contract_template == $id}
						<option value="{$id}" {if $contract.data.contract_template == $id || $contract.data.contract_template[$id]}selected{/if}>{$ct.name}</option>
						{/if}
					{/foreach}
					</select>
				</div>
			</div>
		</div>

	</div>
	
	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">
			<div class="catalog-section-header2" style="padding-bottom:15px">
				Нумерация номеров договоров
			</div>
			
			<table class="table table-frame table-striped table-hover">
				<thead>
				<tr>
					<td>Название</td><td>Формат номера договора</td><td></td>
				</tr>
				</thead>

				<tbody name="num_format_container">
					{if $contract.data.num_format_list}
						{$num_format_list=$contract.data.num_format_list}
					{else}
						{$num_format_list=[['name'=>'-', 'num_format'=>$contract.data.num_format]]}
					{/if}
					{foreach $num_format_list as $nf}
					<tr {if $nf.default}default="1"{/if}>
						<td name="name">{$nf.name|escape}</td>
						<td name="num_format">{$nf.num_format|escape}</td>
						<td><a name="edit_num_format" class="pull-right"><i class="fa fa-pencil-square-o"></i></a></td>
					</tr>
					{/foreach}
				</tbody>
			</table>
			<a name="add_num_format" class="btn-link">
				<i class="fa fa-plus fa-green"></i>Добавить
			</a>
			
		</div>
		
		
		<div class="col-lg-6 col-md-8 col-sm-12">
			<div class="catalog-section-header2" style="padding-bottom:15px">
				Формируемые платежные документы
			</div>
			<table class="table table-frame table-striped table-hover">
				<thead>
				<tr>
					<td>Название</td><td></td>
				</tr>
				</thead>
					
				<tbody name="invoice_type_container">
					{foreach $contract.invoice_type as $tid}
					{foreach $invoice_type as $t}
					{if $t.id == $tid}
					<tr>
						<td name="name" invoice_type_id="{$t.id}">{$t.name|escape}</td>
						<td><a name="edit_invoice_type" class="pull-right"><i class="fa fa-pencil-square-o"></i></a></td>
					</tr>
					{/if}
					{/foreach}
					{/foreach}
				</tbody>
			</table>
			<a name="add_invoice_type" class="btn-link">
				<i class="fa fa-plus fa-green"></i>Добавить
			</a>
			
		</div>

	</div>


	<hr style="margin-top:15px" />

	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">

			<div class="form-group">
				<div class="col-xs-offset-4 col-xs-8">
					<nobr>
					{if $contract.id}
					<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
					{else}
					<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
					{/if}
		
		
					<a name="btn_delete" class="btn-delete {if !$contract.id}disabled{/if}"
						confirm="Вы действительно хотите удалить данный базовый договор ?" >
					<i class="fa fa-remove"></i>Удалить 
					</a>
					</nobr>
				</div>
			</div>

		</div>
	</div>

</form>
	