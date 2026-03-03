<div class="window" ctl="customer_contact_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
		<form name="fm_customer_contact">
			<input name="customer_contact[id]" type="hidden" value="{$customer_contact.id}" />
			<input name="customer_contact[customer_id]" type="hidden" value="{$customer_contact.customer_id}" />
			<input name="__trim_input" type="hidden" value="1"  />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $customer_contact.id}
				Редактирование контактной информации
				{else}
				Новая контактная информация
				{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row form-inner">
					<div class="col-sm-12">
						<div class="form-group">
							<label class="col-xs-5 control-label">Тип контактной информации</label>
							<div class="col-xs-7">
								<select name="customer_contact[customer_contact_type]" type="text" class="form-control">
									{foreach $customer_contact_type as $id => $ct}
										{if $ct.customer_type[$customer.customer_type] || $ct.customer_type[-1]}
											{$selected= $customer_contact.customer_contact_type == $id || ($customer_contact.id == 0 && $ct.default)}
											{if $ct.active || $selected}
												<option value="{$id}" format="{$ct.format}" 
												notify_default="{$ct.notify_default}" 
												notify_delivery="{$ct.notify_delivery}"
												type="{$ct.type}"
												{if $selected}selected{/if}>{$ct.name}</option>
											{/if}
										{/if}
									{/foreach}
								</select>
							</div>
						</div>
						<div customer_contact_type="" >
							<div class="form-group">
								<label class="col-xs-5 control-label">Номер</label>
								<div class="col-xs-7">
									<input name="customer_contact[num]" type="text" class="form-control" value="{$customer_contact.num}" >
								</div>
							</div>
						</div>
						<div customer_contact_type="worker" style="display: none" >
							<textarea name="customer_contact[num]" disabled style="display:none"></textarea>
							{$worker="\n"|explode:$customer_contact.num}
							<div class="form-group">
								<label class="col-xs-5 control-label">ФИО сотрудника</label>
								<div class="col-xs-7">
									<input customer_contact_type="worker" name="worker[0]" type="text" class="form-control" value="{$worker[0]}" >
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-5 control-label">Должность</label>
								<div class="col-xs-7">
									<input customer_contact_type="worker" name="worker[1]" type="text" class="form-control autocomplete" value="{$worker[1]}" autocomplete="Генеральный директор,Главный бухгалтер,Системный администратор,Технический специалист,Директор,Бухгалтер" >
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-5 control-label">Контактный телефон</label>
								<div class="col-xs-7">
									<input customer_contact_type="worker" name="worker[2]" type="text" class="form-control" value="{$worker[2]}" >
								</div>
							</div>							
						</div>
						<div class="form-group">
							<label class="col-xs-5 control-label">Комментарий</label>
							<div class="col-xs-7">
								<textarea name="customer_contact[comment]" type="text" class="form-control">{$customer_contact.comment}</textarea>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-5 control-label"></label>
							<div class="col-xs-7" class="checkbox">
								<input name="customer_contact[notify]" type="hidden" value="0" >
								<div class="checkbox">
									<label><input name="customer_contact[notify]" type="checkbox" value="1"
									{if $customer_contact.notify}checked{/if}
									>Использовать для уведомлений</label>
								</div>
							</div>
						</div>
					</div>
					<div customer_contact_type="worker" style="display: none">
						<div class="col-xs-12" name="component_customer_document_table">
							{include file="bl_billing/customer_document/customer_document_table_view.tpl"}
						</div>
						<div class="col-xs-12" style="margin-top: 10px;">
							<a {if $customer_contact.id}name="add_customer_document"{else}class="disabled"{/if}><i class="fa fa-plus fa-green"></i>Добавить документ</a>
						</div>
					</div>
				</div>
			</div>	<!-- /modal-body -->

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данную контактную информацию ?" class="btn btn-link btn-delete" value="Удалить" />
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
