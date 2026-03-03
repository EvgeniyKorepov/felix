
{if $customer_document.id == 0}
	{$active_id= 0}
	{foreach $customer_document_type as $id => $cdt}
		{if $cdt.default}
			{$customer_document.customer_document_type= $id}
			{break}
		{/if}
		{if $cdt.active && !$active_id}
			{$active_id= $id}
		{/if}
	{/foreach}

	{if $customer_document.customer_document_type == 0}{$customer_document.customer_document_type= $active_id}{/if}
{/if}


<div class="window" ctl="customer_document_edit_form">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">

		<form name="fm_customer_document_file" style="display:none" enctype="multipart/form-data" method="post"
			upload_max_filesize="{$upload_max_filesize}"
			upload_overlimit_message="Ошибка загрузки. Максимальный размер файла: {$upload_max_filesize}"
		>
			<input name="customer_document_id" type="hidden" value="{$customer_document.id}" />
			<input name="customer_document_file" style="display: none;" type="file"/>
		</form>

		<form name="fm_customer_document">
			<input name="customer_document[id]" type="hidden" value="{$customer_document.id}" />
			<input name="customer_document[customer_id]" type="hidden" value="{$customer_document.customer_id}" />
			<input name="customer_document[rebuild_num]" type="hidden" value="1" />
			<input name="__trim_input" type="hidden" value="1"  />	

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $customer_document.id}
				Редактирование данных документа
				{else}
				Новый документ
				{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal">
			<div class="form-inner-lrt">
				<div class="row">
					<div class="col-md-6 col-sm-12 clearfix ">
						<div class="form-group">
							<label class="col-xs-4 control-label">Тип документа</label>
							<div class="col-xs-8">
								<input name="customer_document[customer_document_type]" type="hidden" 
									value="{$customer_document.customer_document_type}">
								<select name="customer_document[customer_document_type]" type="text" class="form-control"
								{*if $customer_document.id}disabled{/if*}
								>
									{$first= 1}
									{foreach $customer_document_type as $id => $cdt}
										{$selected= 0}
										{if $customer_document.id}
											{$selected= $customer_document.customer_document_type == $id}
										{else if $first && $cdt.customer_type[$customer.customer_type]}
											{$customer_document.customer_document_type= $id}
											{$selected= 1}
											{$first= 0}
										{/if}
										{if ($cdt.active && $cdt.customer_type[$customer.customer_type]) || $selected}
											<option value="{$id}" {if $selected}selected{/if}>{$cdt.name|escape}</option>
										{/if}
									{/foreach}
								</select>
							</div>
						</div>
					</div>
					
					<div class="col-md-6 col-sm-12 clearfix ">
						<div class="form-group">
							<label class="col-xs-4 control-label">Статус</label>
							<div class="col-xs-8">
								<select name="customer_document[customer_document_status]" class="form-control" class_="form-control customer_document-status-">
									{foreach $customer_document_status as $id => $s}
										<option value="{$id}" {if $customer_document.customer_document_status == $id}selected{/if}>{$s|escape}</option>
									{/foreach}
								</select>
							</div>
						</div>
					</div>
					
				</div>

				<div name="customer_document_type_template">
				{if $customer_document.customer_document_type}
					{$document_form= $customer_document_type[$customer_document.customer_document_type].document_form}
					{$template= $customer_document_form[$document_form].template}
					{include file="bl_billing/customer_document/`$template`.tpl"}
				{/if}
				</div>

			</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный документ ?" class="btn btn-link btn-delete pull-left" value="Удалить" />
							
							{* 1 - Паспорт гражданина РФ || 3 - Паспорт сотрудника (РФ) *}
							{if $autocheck[1] && $autocheck[1].active == '1'}
							
							<div class="dropdown pull-left" style="margin-left:30px;display:none"
								 	autocheck
								 	customer_document_type_1
								 	customer_document_type_3
								 >
								<a class="btn btn-link dropdown-toggle" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
								<span class="caret" style="margin-right: 8px;"></span>Автоматическая проверка
								</a>

								<ul class="dropdown-menu" >
									<li><a class="dropdown-item" autocheck_do>Выполнить проверку</a></li>
									<li><a class="dropdown-item" autocheck_reset>Сбросить результат проверки</a></li>
								</ul>
								
								<span class="btn" autocheck_result {if $customer_document.id == 0}style="display:none"{/if}>
									<i class="fa fa-long-arrow-right" style="margin-left: -15px; margin-right: 8px;  color: #aaa;"></i>
									<i name="autocheck_status_icon" class="fa fa-circle" 
									   customer_document-autocheck-status="{$customer_document.autocheck_status}"></i>
									<span name="autocheck_status_name">{$autocheck_status[$customer_document.autocheck_status].name}</span>		
								</span>
								
								<span class="btn" autocheck_spinner style="display:none">
									<i class="fa fa-spin fa-spinner"></i>
								</span>


							</div>
							
							{/if}
							
						</div>
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
							<input name="btn_save" type="button" class="btn btn-save2" value="Записать" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
