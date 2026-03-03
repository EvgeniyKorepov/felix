<div id="{$win_id}" class="window transparent" ctl="about_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Информация о системе
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row">
					<div class="col-sm-12" >
						
					
						<table class="table table-frame">
							<tbody>
								<tr>
									<td width="30%">Наименование:</td><td style="font-weight:bold;">OSS/BSS Felix 3</td>
								</tr>
								<tr>
									{$v=$product_info.version}
									<td>Версия:</td><td style="font-weight:bold;">{$v.major}.{$v.minor}.{$v.maintenance}-{$v.revision}
									{if $product_info.status}({$product_info.status}){/if}
									<a class="btn-link pull-right" href="https://www.felix-billing.ru/download" target="_blank">Проверить обновления</a>
									</td>
								</tr>
							</tbody>
						</table>

						<table class="table table-frame">
							<thead>
								<tr>
									<td colspan="2">Лицензия:</td>
								</tr>
							</thead>
							<tbody>
								<tr>
									<td width="30%">Идентификатор:</td><td style="font-weight:bold;">{$license.id}</td>
								</tr>
								<tr>
									<td>Заводской номер:</td><td style="font-weight:bold;">{$license.serial_number}</td>
								</tr>
								{foreach $license.owner as $owner}
								<tr>
									<td>Лицензиат:</td><td style="font-weight:bold;">{$owner.name}</td>
								</tr>
								{/foreach}
							</tbody>
						</table>

						<table class="table table-frame">
							<thead>
								<tr>
									<td colspan="2">Оборудование и ОС</td>
								</tr>
							</thead>
							<tbody>
								<tr>
									<td width="30%">Процессор:</td><td style="font-weight:bold;">{$hardware_info.cpu}</td>
								</tr>
								<tr>
									<td>Память:</td><td style="font-weight:bold;">{$hardware_info.mem_total_gb} ГБ</td>
								</tr>
								<tr>
									<td>ОС:</td><td style="font-weight:bold;">{$os_info.release_description}</td>
								</tr>
								<tr>
									<td>Версия ядра:</td><td style="font-weight:bold;">{$os_info.kernel_version}</td>
								</tr>
							</tbody>
						</table>
						
						<div>Copyright &copy; 2011-2025 - ООО &laquo;Надежные Сетевые Решения&raquo;. Все права защищены.</div>

					</div>
				</div>
			</div>	<!-- /modal-body -->
		
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
