{extends file='bl_admin/settings/settings_edit_template.tpl'}

{block name=settings_edit_title}
	{if $settings.id === 0}
	Добавление шаблона уведомления
	{else}
	Редактирование шаблона уведомления
	{/if}
{/block}

{block name=settings_list}
<form name="fm_settings" class="form-horizontal" >
	<input name="id" type="hidden" value="{$id}" />
	<input name="settings[name]" type="hidden" value="{$settings.name}" />

	<div class="form-group">
		<div class="catalog-page-header" style="padding-bottom:15px;">
			{$caption|escape}
		</div>
	</div>


	<div class="form-group">
		<table class="table table-frame" >
			<thead>
			<tr>
				<td>Название</td>
				<td width="1px"></td>
			</tr>
			</thead>
			<tbody name="settings_table_container">
				{foreach $settings.data as $id => $s}
				{if $settings.name == 'message_type'}
					{if !($id|is_numeric)}{continue}{/if}
				{/if}
				<tr>
					<td {if $s.active != 1}class="status-inactive"{/if} {if $s.default == 1}style="font-weight:bold"{/if}>{$s.name}<i class="comment">{$s.comment}</it></td>
					<td><a name="edit_settings" settings_id="{$id}" class="btn-link"><i class="fa fa-pencil"></i></a></td>
				</tr>
				{/foreach}
			</tbody>
		</table>
		{if $priv_2.options.add}
		<a name="add_settings" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить</a>
		{/if}

	</div>

</form>
{/block}


{block name=settings_edit_ctl}settings_edit,notifier_settings_edit{/block}

{block name=settings_edit_fields}
	
{if $settings.name != 'message_type'}
		<div class="row">
			<div class="col-xs-12">
				<div class="form-group">
					<label class="col-xs-12">Название</label>
					<div class="col-xs-12">
						<input class="form-control" name="settings[data][name]" value="{$settings.data.name}" >
					</div>
				</div>
				{if $settings.id == 'email' || $settings.id == 'push'}
				<div class="form-group">
					<label class="col-xs-12">Шаблон заголовка сообщения</label>
					<div class="col-xs-12">
						<input class="form-control" name="settings[data][caption]" value="{$settings.data.caption|escape}" >
					</div>
				</div>
				{/if}
				<div class="form-group">
					<label class="col-xs-12">Шаблон текста сообщения</label>
					<div class="col-xs-12">
						<textarea rows="10" class="form-control" name="settings[data][message]" >{$settings.data.message|escape}</textarea>
					</div>
				</div>
				{if $settings.id != 'customer_portal' && $settings.id != 'customer_portal_app' && $settings.id != 'customer_portal_web'}
				<div class="form-group">
					<label class="col-xs-4 control-label">Шлюз для рассылки уведомлений</label>
					<div class="col-xs-7">
						<select class="form-control" name="settings[data][gateway]">
							<option value="">шлюз &quot;по умолчанию&quot;</option>
							{foreach $gateway as $id => $g}
								<option value="{$id}" {if $settings.data.gateway == $id}selected{/if}>{$g}</option>
							{/foreach}
							<option value="" disabled></option>
							<option value="expression" {if $settings.data.gateway == 'expression'}selected{/if}>Выражение для ID шлюза</option>
						</select>
					</div>
				</div>
				<div class="form-group" name="gateway_expression" {if $settings.data.gateway != 'expression'}style="display:none"{/if}>
					<label class="col-xs-4 control-label">Выражение для ID шлюза</label>
					<div class="col-xs-7">
						<textarea class="form-control" name="settings[data][expression]">{$settings.data.expression|escape}</textarea>
					</div>
				</div>
				
				{/if}
				<div class="form-group">
					<label class="col-xs-4 control-label"></label>
					<div class="col-xs-8">
						<div class="checkbox">
							<label>
								<input name="settings[data][service_notify]" 
								type="checkbox" value="1" {if $settings.data.service_notify}checked="checked"{/if}>Отправлять только если подключена услуга &quot;Уведомления&quot;
							</label>
						</div>
					</div>
				</div>
			</div>
		</div>
{else}
		<div class="row">
			<div class="col-xs-12">
				<div class="form-group">
					<label class="col-xs-4 control-label">Название</label>
					<div class="col-xs-8">
						<input class="form-control" name="settings[data][name]" value="{$settings.data.name}" >
					</div>
				</div>

				<div class="form-group">
					<label class="col-xs-4 control-label">Способ оповещения</label>
					<div class="col-xs-8">
						<select name="settings[data][delivery]" class="form-control">
						{foreach $notify_delivery as $id => $nd}
							<option
								caption="{$nd.caption}"
								value="{$id}"
								{if $settings.data.delivery == $id}selected{/if}
									>{$nd.name}</option>
						{/foreach}
						</select>
					</div>
				</div>

				{foreach $notify_delivery as $id => $nd}
				{if $nd.gateway}
					<div class="form-group" gateway="{$id}" style="display:none">
						<label class="col-xs-4 control-label">Шлюз для рассылки</label>
						<div class="col-xs-8">
							<select name="settings[data][gateway]" class="form-control">
								<option value="">шлюз &quot;по умолчанию&quot;</option>
							{foreach $gateway[$id] as $id_ => $gw}
								<option value="{$id_}" {if $settings.data.gateway == $id_}selected{/if}>{$gw}</option>
							{/foreach}
							</select>
						</div>
					</div>
				{/if}
				{/foreach}
				<div class="form-group" name="caption" style="display:none">
					<label class="col-xs-4 control-label">Заголовок</label>
					<div class="col-xs-8">
						<input name="settings[data][caption]" class="form-control" value="{$settings.data.caption|escape}">
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-12">Шаблон текста сообщения</label>
					<div class="col-xs-12">
						<textarea rows="10" class="form-control" name="settings[data][message]" >{$settings.data.message|escape}</textarea>
					</div>
				</div>
			</div>
		</div>



{/if}
		
{/block}


