{include file='common/i18n/i18n.tpl'}

{*$billing_period= []}
{if $account}
	{foreach $account as $a}
		{$billing_period[]=$a.account_tariff.billing_period.id-0}
	{/foreach}
{/if*}

{$account_id_list= []}
{if $account}
	{foreach $account as $a}
		{$account_id_list[]=$a.id-0}
	{/foreach}
{/if}


<div id="{$win_id}" class="window" ctl="account_billing_period_form" >

	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $account}
				Изменение открытых расчетных периодов для выбранных абонентов
				{else}
				Редактирование расчетного периода
				{/if}
				</h4>
			</div>

			<div class="modal-body">
				<div class="row">
					<form name="fm_account_billing_period" class="form-horizontal form-inner" enctype="multipart/form-data">
						<input name="billing_period[json_encoded]" value="1" type="hidden">
						{if !$account}
						<input name="billing_period[ignore_const_flag]" value="1" type="hidden">
						{/if}
						{if $billing_period_id}
						<input type="hidden" name="billing_period[id]"
							value="[{$billing_period_id}]">
						{else}
						<input type="hidden" name="billing_period[account_id]"
							value="{if $account}{$account_id_list|json_encode}{else}[{$account_id}]{/if}">
						{/if}
						<div class="col-sm-12">


							<div class="form-group">
								
								<div class="col-xs-6" style="padding-right:0;">
								<select name="billing_period[action]" class="form-control" >								
									<option value="extend">Продлить расчетный период на</option>
									<option value="reduce">Сократить расчетный период на</option>
									<option value="close">Закрыть расчетный период</option>
								</select>
								</div>
								
								<div class="col-xs-2" style="padding-right:0;" billing_period_delta_info >
									<input name="billing_period[delta]" type="hidden" value="0">
									<input name="billing_period_delta"	type="text" class="form-control" validate="integer,non-negative,non-empty" >
								</div>

								<div class="col-xs-4" billing_period_delta_info >
									<select name="multiplier" class="form-control">
										<option value="86400">дней</option>
										<option value="3600">часов</option>
										<option value="60">минут</option>
										<option value="1">секунд</option>
									</select>
								</div>

							</div>

							<div class="form-group">
								<label class="col-xs-3 control-label">Комментарий</label>
								<div class="col-xs-9">
									<input name="billing_period[comment]" type="text" class="form-control" value="{$billing_period_comment}" >
								</div>
							</div>
							<!--div class="form-group">
								<div class="checkbox" style="padding-left: 15px;margin-top:30px">
								<label>
									<input name="billing_period[recalc]" type="checkbox" value="1">
									Пересчитать сумму платежей пропорционально изменению времени действия расчетного периода
								</label>
								</div>
							</div-->

						</div>
					</form>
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

		</div><!-- /.modal-content -->
	</div><!-- /.modal-dialog -->
</div>
