{include file="common/i18n/i18n.tpl"}

<div class="form-horizontal form-inner">
	<div class="row">
		<form name="fm_account_tariff" method="post">

			<input name="account_id" type="hidden" value="{$account.id}" />
			<input name="tariff_id" type="hidden" value="{$account.account_tariff.tariff.id}" />


			<div class="col-md-6 col-sm-12">
				<div class="form-group">
					<label class="col-xs-4 control-label">Текущий тарифный план</label>
					<div class="col-xs-8">
						<div class="input-group">
							<input readonly type="text" class="form-control" style="background-color:transparent" 
								value="{if $account.account_tariff.tariff.id}{$account.account_tariff.tariff.name}{/if}"
							>
							<span class="input-group-addon" name="tariff_change">
								<a><i class="fa fa-pencil"></i></a>
							</span>
						</div>
					</div>
				</div>
				{if $account.account_tariff.next_tariff.id}
				<div class="form-group">
					<label class="col-xs-4 control-label">Следующий тарифный план</label>
					<div class="col-xs-8">
						<div class="input-group">
							<input readonly type="text" class="form-control" style="background-color:transparent" 
								value="{$account.account_tariff.next_tariff.name}"
							>
							<span class="input-group-addon" name="next_tariff_change">
								<a><i class="fa fa-pencil"></i></a>
							</span>
						</div>
					</div>
				</div>
				{/if}
			</div>

			<div class="col-md-6 col-sm-12">
				<div class="form-group">
					<label class="col-xs-4 control-label">Расчетный период</label>
					<div class="col-xs-8">
						<div class="input-group">
{$bp=[]}
{if $account.account_tariff.billing_period.id}
	{$bp= $account.account_tariff.billing_period}

	{$date_open= $bp.date_open|date_format:$i18n.date_format.date}
	{$time_open= $bp.date_open|date_format:$i18n.date_format.time}

	{if $bp.status != 0}
		{$date_close= $bp.date_finish|date_format:$i18n.date_format.date}
		{$time_close= $bp.date_finish|date_format:$i18n.date_format.time}
	{else}
		{$date_close= $bp.date_close|date_format:$i18n.date_format.date}
		{$time_close= $bp.date_close|date_format:$i18n.date_format.time}
	{/if}
{/if}
							<input readonly type="text" class="form-control" style="background-color:transparent" 
								value="{$date_open}   {$time_open}">
							<span class="input-group-addon" style="padding:2px">-</span>
							<input readonly type="text" class="form-control" style="background-color:transparent" 
								value="{$date_close}   {$time_close}" >
							<span class="input-group-addon" name="billing_period_change">
								<a name="edit_billing_period" 
									{if $bp.status == 0} class="disabled"{/if}
									billing_period_id="{$bp.id}" 
									billing_period_comment="{$bp.comment}" 
									>
									<i class="fa fa-pencil"></i>
								</a>
							</span>
						</div>
						<label class="control-label">
						{if $bp.comment}
							<i class="comment">{$bp.comment}</i>
						{/if}
						</label>
					</div>

				</div>
			</div>
		</form>
	</div><!-- /.row -->
</div><!-- /.form-horizontal -->


{include file="bl_billing/account/account_service_view.tpl"}

