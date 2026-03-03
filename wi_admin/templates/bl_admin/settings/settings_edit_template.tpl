
{if $settings.id == ''}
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
{else}

<div id="{$win_id}" class="window" ctl="{block name=settings_edit_ctl}settings_edit{/block}">
	<div class="{block name=settings_modal_dialog}modal-dialog modal-md{/block}">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
					{block name=settings_edit_title}{/block}
				</h4>
			</div>

			<div class="modal-body">				
				<form name="fm_settings" class="form-horizontal" enctype="multipart/form-data" method="post">
					<input name="__trim_input" type="hidden" value="1"  />
					{if $priv_2.options.delete}
					<input name="settings[delete]" type="hidden" value="" />
					{/if}
					
					<input type="hidden" name="settings[name]" value="{$settings.name}" />
					{if $settings.id == '' || $settings.id == '0'}
						{* создаем новый элемент с новым id начиная с 1000 *}
					<input type="hidden" name="settings[id]" value="1000" />
					<input type="hidden" name="settings[new_id]" value="1" />
					{else}
					<input type="hidden" name="settings[id]" value="{$settings.id}" />
					{/if}
					<input type="hidden" name="settings[handler]" value="{$settings.handler}" />
		
					{block name=settings_edit_fields}{/block}	
					
					{block name=settings_edit_cb}
					<div class="row">
						<div class="col-xs-12">
							{if $priv_2.options.active}
							<div class="form-group">
								<label class="col-xs-4 control-label"></label>
								<div class="col-xs-6">
									<div class="checkbox">
										<label>
											<input name="settings[data][active]" 
											type="checkbox" value="1" {if $settings.data.active || !$settings.id}checked="checked"{/if}>Используется
										</label>
									</div>
								</div>
							</div>
							{else}
							<input name="settings[data][active]" type="hidden" value="{$settings.data.active}" >
							{/if}
							{if $priv_2.options.default}
							<div class="form-group">
								<label class="col-xs-4 control-label"></label>
								<div class="col-xs-6">
									<div class="checkbox">
										<label>
											<input name="settings[data][default]" 
											type="checkbox" value="1" {if $settings.data.default}checked="checked"{/if}>Значение &quot;по умолчанию&quot;
										</label>
									</div>
								</div>
							</div>
							{else}
							<input name="settings[data][default]" type="hidden" value="{$settings.data.default}" >
							{/if}
						</div>
					</div>
					{/block}

				</form>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						{block name=ext_buttons}
						{/block}
						{block name=std_buttons}
							{if $priv_2.options.delete}
								<a name="btn_delete" class="btn-delete pull-left" confirm="Вы действительно хотите удалить данную настройку ?" style="padding-top: 6px;">
									<i class="fa fa-remove"></i>Удалить 
								</a>
							{/if}
							<div class="pull-right panel-std-btn">
								{if $settings.id == '0' || $settings.id == '' }
								<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="Добавить" />
								{else}
								<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="OK" />
								{/if}
								<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
							</div>
						{/block}
					</div>
				</div>
			</div>	<!-- /modal-footer -->
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>{/if}

