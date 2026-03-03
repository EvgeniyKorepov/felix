{include file="common/i18n/i18n.tpl"}
<div id={$win_id} class="window" ctl="account_discount_info_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
                Детальная информация по скидке &laquo;{$discount.name}&raquo;
				</h4>
			</div>

			<div class="modal-body" name="account_discount_container">
            {include file="`$discount.discount_class.module_name`/account_discount/account_discount.tpl"}
            </div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input type="hidden" name="account_discount_id" value="{$account_discount_id}" >
							<input name="btn_detach" type="button" confirm="Вы действительно хотите отключить данную скидку ?" 
							class="btn btn-link btn-delete" 
							account_id="{$account_id}"
							account_discount_id="{$account_discount_id}"
							value="Отключить"  />
						</div>
						<div class="pull-right panel-std-btn">
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>

		</div>
	</div>
</div>