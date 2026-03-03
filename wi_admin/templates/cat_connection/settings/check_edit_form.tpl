<div class="window" ctl="cat_connection_check_edit_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
		<form name="fm_edit_check">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $position != ''}
				Редактирование проверки параметров подключения
				{else}
				Новая проверка параметров подключения
				{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal">				
				<div class="row form-inner">
					<div class="col-xs-12">
						<div class="form-group">
							<label class="col-xs-4 control-label">Тип проверки</label>
							<div class="col-xs-7">
								<select class="form-control" name="type">
									<option value="unique">Проверка на уникальность</option>
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-4 control-label">Список ID параметров</label>
							<div class="col-xs-7">
								<input class="form-control" name="fields" value="{foreach $check.fields as $f name=fields}{if $smarty.foreach.fields.index != 0} + {/if}{$f}{/foreach}" >
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-4 control-label">Сообщение об ошибке</label>
							<div class="col-xs-7">
								<input class="form-control" name="errstr" value="{$check.errstr|escape}" >
							</div>
						</div>

					</div>

				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данную проверку параметров подключения к оборудованию ?" class="btn btn-link btn-delete" value="Удалить">
						</div>
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="OK" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
