{include file="common/i18n/i18n.tpl"}
<div id="{$win_id}" class="window {if $win_id}transparent{/if}" ctl="manual_upload_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">

<form name="fm_manual_upload" class="form-horizontal">
	<input type="hidden" name="manual_upload[manual]" value="1">

	<div class="modal-header">
		<button name="btn_close" type="button" class="close"><span>&times;</span></button>
		<h4 class="modal-title">
		Ручная выгрузка
		</h4>
	</div>

      <div class="modal-body">
			<div class="row form-inner">

				{if $sorm_system|@count > 1}
				<div class="form-group">
					<label class="col-xs-4 control-label">Подключение к ИС СОРМ-3</label>
					<div class="col-xs-7">
						<select name="manual_upload[sorm_system_id]" class="form-control">
							<option value="" ></option>
							{foreach $sorm_system as $id => $ss}
							<option value="{$id}">{if $ss.name}{$ss.name|escape}{else}ИС СОРМ-3{/if}</option>
							{/foreach}
						</select>
					</div>
				</div>
				{else}
					{foreach $sorm_system as $id => $ss}
					<input name="manual_upload[sorm_system_id]" type="hidden" value="{$id}">
					{/foreach}
				{/if}
				
				<div class="form-group">
					<label class="col-xs-4 control-label">Режим выгрузки</label>
					<div class="col-xs-7">
						<select name="manual_upload[upload_mode]" class="form-control" confirm="Вы действительно хотите выполнить первичную выгрузку справочников ?">
							<option value="regular">Выгрузка изменений в справочниках</option>
							<option value="initial">Первичная выгрузка справочников</option>
						</select>
					</div>
				</div>
				
				<div class="form-group" upload_mode="regular" >
					<label class="col-xs-4 control-label"></label>
					<div class="col-xs-7" style="padding-left: 42px;margin-top: 15px;">
						<i class="fa fa-info-circle" style="font-size:18px;color: #449ECF;left: 16px;position: absolute;"></i>
						<span>Выгружаются только справочники содержащие измененные (или новые) данные.</span>
					</div>
				</div>
				
				<div class="form-group" upload_mode="initial" style="display: none">
					<label class="col-xs-4 control-label"></label>
					<div class="col-xs-7" style="padding-left: 42px;margin-top: 15px;">
						<i class="fa fa-warning" style="font-size:18px;color: #F58E34;left: 16px;position: absolute;"></i>
						<span>Выгружаются ВСЕ справочники. Данный режим следует использовать только при необходимости.</span>
					</div>
				</div>
				
			</div>
      </div>
      <div class="modal-footer">
			<div class="row">
				<div class="col-xs-12">
					<div class="pull-right panel-std-btn">
						<button name="btn_ok" class="btn btn-primary btn-ok" type="button"><i class="fa fa-circle-o-notch" style="display:none;margin-right:8px;"></i><span name="name1">Запустить выгрузку</span><span name="name2" style="display:none">Выгрузка ...</span></button>
						
						<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
					</div>
				</div>
			</div>
      </div>

</form>

    </div><!-- /.modal-content -->
  </div><!-- /.modal-dialog -->
</div>

