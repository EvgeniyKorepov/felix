{include file="common/i18n/i18n.tpl"}
<div class="window" ctl="message_send_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">

<form name="fm_message_send" class="form-horizontal" method="post">
	<input name="message_send[customer_id]" type="hidden" value="{$customer_id}" />
	<input name="admin_settings[delivery]" type="hidden" value="{$admin_settings.delivery}" />
	<input name="admin_settings[gateway]" type="hidden" value="{$admin_settings.gateway}" />
	<input name="admin_settings[message_type]" type="hidden" value="{$admin_settings.message_type}" />

	<div class="modal-header">
		<button name="btn_close" type="button" class="close"><span>&times;</span></button>
		<h4 class="modal-title">
		Новое уведомление
		</h4>
	</div>

      <div class="modal-body">
			<div class="row form-inner">
					<div class="col-sm-12" >
						<div class="form-group">
							<label class="col-xs-4 control-label">Способ оповещения</label>
							<div class="col-xs-8">
								<select name="message_send[delivery]" class="form-control">
									{foreach $notify_delivery as $id => $nd}
										<option
											caption="{$nd.caption}"
											live_time="{$nd.live_time}"
											remove_previous="{$nd.remove_previous}"
											value="{$id}"
											{if $admin_settings.delivery == $id}selected{/if}
												>{$nd.name}</option>
									{/foreach}
								</select>
							</div>
						</div>
					</div>
				
					{foreach $notify_delivery as $id => $nd}
					{if $nd.gateway || $id == 'push'}
					<div class="col-sm-12" gateway="{$id}" style="display:none">
						{if $id != 'push'}
						<div class="form-group">
							<label class="col-xs-4 control-label">Шлюз для рассылки</label>
							<div class="col-xs-8">
								<select name="message_send[gateway]" class="form-control">
									<option value="">шлюз &quot;по умолчанию&quot;</option>
								{foreach $gateway[$id] as $id_ => $gw}
									<option value="{$id_}"
											{if $admin_settings.gateway == $id_}selected{/if}
											>{$gw}</option>
								{/foreach}
								</select>
							</div>
						</div>
						{/if}
						<div class="form-group">
							<label class="col-xs-4 control-label">Номер</label>
							<div class="col-xs-8">
								<input name="message_send[token]" type="hidden">
								<select name="message_send[number]" class="form-control">
									{foreach $customer_contact as $cc}
										{if $id == 'sms'}
											{if $cc.customer_contact_type != 11 && $cc.customer_contact_type != 91}
											{continue}{/if}
										{else if $id == 'email'}
											{if $cc.customer_contact_type != 21}{continue}{/if}
										{else if $id == 'push'}
											{if $cc.customer_contact_type != 31}{continue}{/if}
										{else}
											{continue}
										{/if}									
										<option value="{if $cc.num_index != ''}{$cc.num_index}{else}{$cc.num}{/if}"
											{if $cc.notify}selected{/if}
											token="{$cc.token|escape}"
										>{$cc.num}{if $cc.comment} {literal}{{/literal} {$cc.comment} {literal}}{/literal}{/if}</option>
									{/foreach}
								</select>
							</div>
						</div>
					</div>
					{else}
						<input name="message_send[number]" type="hidden" value="{$customer_id}">
					{/if}
					{/foreach}
				
				
					{foreach $notify_delivery as $id => $nd}
					<div class="col-sm-12" gateway="{$id}" style="display:none">
						<div class="form-group">
							<label class="col-xs-4 control-label">Шаблон уведомления</label>
							<div class="col-xs-8">
								<select name="message_send[message_type]" class="form-control">
									<option value="">Без шаблона</option>
									{foreach $message_type as $_id => $t}
										{if !($_id|is_numeric) || !$t.active || $t.delivery != $id}{continue}{/if}
										<option value="{$_id}"
											{if $admin_settings.message_type == $_id}selected{/if}
												>{$t.name}</option>
									{/foreach}
								</select>								
							</div>
						</div>
					</div>
					{/foreach}

					<div class="col-sm-12" name="live_time" style="display:none">
						<div class="form-group">
							<label class="col-xs-4 control-label">Отображать до</label>
							<input name="message_send[live_time]" type="hidden">
							<div class="col-xs-8">
								<div class="input-group" name="notification_live_time">
									<input name="live_time" type="text" class="form-control" value="">
									<span class="input-group-addon">
										<a><i class="fa fa-calendar"></i></a>
									</span>
								</div>
							</div>
						</div>
					</div>
					<div class="col-sm-12" name="remove_previous" style="display:none">
						<div class="form-group">
							<label class="col-xs-4 control-label"></label>
							<div class="col-xs-8">
								<label class="checkbox" style="margin-left:20px;margin-top:0">
									<input name="message_send[remove_previous]" type="checkbox" value="1">Удалить предыдущие оповещения
								</label>
							</div>
						</div>
					</div>

					<div class="col-sm-12" name="caption" style="display:none">
						<div class="form-group">
							<label class="col-xs-4 control-label">Заголовок</label>
							<div class="col-xs-8">
								<input name="message_send[caption]" class="form-control" value="">
							</div>
						</div>
					</div>
				
				
					<div class="col-sm-12">
						<div class="form-group">
							<label class="col-xs-4 control-label">Текст уведомления</label>
							<div class="col-xs-8">
								<textarea name="message_send[message]" rows="8" class="form-control" placeholder="введите текст уведомления"></textarea>
							</div>
						</div>
					</div>
				
				
			</div>
      </div>
      <div class="modal-footer">
			<div class="row">
				<div class="col-xs-12">
					<div class="pull-right panel-std-btn">
						<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="Отправить" >
						<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
					</div>
				</div>
			</div>
      </div>

</form>

    </div><!-- /.modal-content -->
  </div><!-- /.modal-dialog -->
</div>

