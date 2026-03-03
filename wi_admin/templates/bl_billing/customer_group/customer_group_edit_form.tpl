{include file='common/i18n/i18n.tpl'}

<div id="{$win_id}" class="window" ctl="customer_group_edit_form" >

	<div class="modal-dialog modal-md">
		<div class="modal-content">

			<form name="fm_customer_group_edit" enctype="multipart/form-data">
				<input name="customer[id]" type="hidden" value="{$customer.id}" />
			
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Редактирование группы абонентов
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row form-inner">
					
					<div class="col-sm-12">
						<div class="form-group">
							<label class="col-xs-4 control-label">Основная группа</label>
							<div class="col-xs-8">
                            	<select name="customer[customer_group_id]" class="form-control" >
									{if !$disable_no_group}
									<option value="0">&nbsp;</option>
									{/if}
									{foreach $customer_group as $cg}
										{$selected= $customer.customer_group_id == $cg.id}
										<option value="{$cg.id}" {if $selected}selected{/if}>{$cg.name}</option>
									{/foreach}									
                                </select>
							</div>
						</div>
					</div>

					<div class="col-sm-12">
						<div class="form-group">
							<label class="col-xs-4 control-label">Дополнительные группы</label>
							<div class="col-xs-8">	
								{if $customer.extra_group}
									{$extra_group='|'|explode:$customer.extra_group}
								{else}
									{$extra_group=[]}
								{/if}
                            	<select name="customer_extra_group" multiple="multiple" class="form-control multiselect">
									{foreach $customer_extra_group as $cg}
										{$selected= $cg.id|in_array:$extra_group}
										<option value="{$cg.id}" {if $selected}selected{/if}>{$cg.name}</option>
									{/foreach}
                                </select>
							</div>
						</div>
					</div>
												
				</div>

			</div><!-- /.modal-body -->
		
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
							<input name="btn_close" type="button" class="btn btn-close" value="Отмена" />
						</div>
					</div>
				</div>
			</div><!-- /.modal-footer -->

			</form>				
				
		</div><!-- /.modal-content -->
	</div><!-- /.modal-dialog -->
</div>
