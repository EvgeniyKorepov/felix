{include file="common/i18n/i18n.tpl"}
{if !$bank_statement}{$bank_statement=[]}{/if}
<div class="window" ctl="bank_statement_form">
	<div class="modal-dialog modal-lg" style="width:95vw">
		<div class="modal-content">

<form name="fm_bank_statement" class="form-horizontal" method="post">
	{literal}
	<input type="hidden" name="state_name" value='{"1":"OK","0":"Пропуск","-1":"Выбор ЛС","-2":"Нет соответствия","-3":"Дубликат"}'>
	{/literal}
	<input type="hidden" name="payment_type_id" value="{if $format.payment_type_id == ''}2{else}{$format.payment_type_id}{/if}">
	<div class="modal-header">
		<button name="btn_close" type="button" class="close"><span>&times;</span></button>
		<h4 class="modal-title">
		Добавление платежей из банковской выписки{if $format.name != ''} &laquo;{$format.name}&raquo;{/if}
		</h4>
	</div>

      <div class="modal-body">
			<div class="row">
				
				<div class="col-sm-12">
					{*<pre>{$bank_statement|@print_r}</pre>*}
					{if $format.match_type == 'inn'}
						{include 'pm_bank_statement/bank_statement_tab_inn.tpl'}
					{else if $format.match_type == 'acc'}
						{include 'pm_bank_statement/bank_statement_tab_acc.tpl'}
					{/if}					
				</div>
				
			</div>
      </div>
      <div class="modal-footer">
			<div class="row">
				<div class="col-xs-12">
					<div class="pull-right panel-std-btn">
						<input name="error_personal_account" type="hidden" value="Не выбран лицевой счет для строки банковской выписки № ">
						<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="Добавить платежи" >
						<input name="btn_close" type="button" class="btn btn-close" value="Отмена" />
					</div>
				</div>
			</div>
      </div>

</form>

    </div><!-- /.modal-content -->
  </div><!-- /.modal-dialog -->
</div>

