<div class="window" ctl="card_set_edit_form">

	<div class="modal-dialog modal-md">
		<div class="modal-content">
		<form name="fm_card_set" enctype="multipart/form-data" >
			<input name="__trim_input" type="hidden" value="1" />

			<input name="scratch_card_set[id]" type="hidden" value="{$scratch_card_set.id}" >

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $scratch_card_set.id}
					Редактрование блока карт оплаты
				{else}
					Добавление нового блока карт оплаты
				{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal">				
				<div class="row form-inner">
					<div class="col-sm-12">
						<div class="form-group">
							<label class="col-xs-3 control-label">ID</label>
							<div class="col-xs-4">
								<input type="text" class="form-control" value="{if $scratch_card_set.id}{$scratch_card_set.id}{/if}" disabled>
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-3 control-label">Название</label>
							<div class="col-xs-9">
								<input name="scratch_card_set[name]" type="text" class="form-control" value="{$scratch_card_set.name}">
							</div>
						</div>
	
						<div class="form-group">
							<label class="col-xs-3 control-label">Комментарий</label>
							<div class="col-xs-9">
								<input name="scratch_card_set[comment]" type="text" class="form-control" value="{$scratch_card_set.comment}">
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-3 control-label">Номинал</label>
							<div class="col-xs-4">
								<input name="scratch_card_set[value]" type="text" 
								class="form-control" 
								value="{$scratch_card_set.value}"
								validate="non-empty,number,positive"
								{if $scratch_card_set.id}disabled{/if}
								>
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-3 control-label">Валюта</label>
							<div class="col-xs-9">
								<select name="scratch_card_set[currency]" class="form-control" {if $scratch_card_set.id}disabled{/if}>
									{foreach $currency as $id => $c}
										{$selected= $id == $c.default}
										{if $c.active || $selected}
										<option value="{$id}" {if $selected}selected{/if}>{$c.name}</option>
										{/if}
									{/foreach}
								</select>
							</div>
						</div>

						<div class="form-group">
							<label class="col-xs-3 control-label"></label>
							<div class="col-xs-9">
								<div class="input-group">
								<label class="input-group-btn" name="file_btn"  >
									<span class="btn {if $scratch_card_set.id}disabled btn-default{else}btn-primary{/if}">
										Файл карт оплаты &hellip;<input name="cards" {if $scratch_card_set.id}disabled{/if} style="display: none;" type="file" accept=".csv">
									</span>
								</label>
								<input class="form-control" readonly type="text" name="filename" {if $scratch_card_set.id}disabled{/if}>
								</div>
            				</div>
						</div>


					</div>
				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left">
							<a name="btn_delete" class="btn btn-link {if !$scratch_card_set.id}disabled{/if}"
							confirm="Вы действительно хотите удалить данный блок карт оплаты ?" >
							Удалить 
							</a>

						</div>

						<div class="pull-right">
							<button name="btn_ok" class="btn btn-primary btn-ok" type="button">
							<i class="fa fa-circle-o-notch" style="display:none"></i>
							{if $scratch_card_set.id}OK{else}Добавить{/if}
							</button>
							
							<input name="btn_close" type="button" class="btn btn-close" value="Отмена" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
