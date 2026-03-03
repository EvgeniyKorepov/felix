<div class="window" ctl="service_softline_shipping_data_form" id="{$win_id}">
	<div class="modal-dialog modal-md2">
		<div class="modal-content">

				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Список ключей и ссылок на дистрибутивы продукта
					</h4>
				</div>
	
				<div class="modal-body">
	
					<ul name="shipping_data_tablist" class="nav nav-tabs">
						<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_instructions]">Инструкции</a></li>
						<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_distrs]">Дистрибутивы</a></li>
						<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_keys]">Ключи</a></li>
					</ul>

					<div class="tab-content">
						
						<div class="tab-pane" name="tab_instructions">		
							<div class="row form-inner">
								<div class="col-md-12 col-xs-12">
									<table class="table table-frame">
										<thead>
											<tr>
												<td>Наименование инструкции</td><td>Ссылка на инструкцию</td>
											</tr>
										</thead>
										<tbody>
											{foreach $shipping_data.guideList as $name => $link}
											<tr>
												<td>{$name}</td>
												<td><a href="{$link}" target="_blank">{$link}</a></td>
											</tr>
											{/foreach}
										</tbody>
									</table>
									{if $shipping_data.embeddedKey == '1'}Ключ встроен в дистрибутив продукта{/if}
								</div>
							</div>
						</div>
						
						<div class="tab-pane" name="tab_distrs">		
							<div class="row form-inner">
								<div class="col-md-12 col-xs-12">
									<table class="table table-frame">
										<thead>
											<tr>
												<td>Код дистрибутива</td><td>Название</td><td>Ссылка на дистрибутив</td>
											</tr>
										</thead>
										<tbody>
											{foreach $shipping_data.distrList as $d}
											<tr>
												<td>{$d.key}</td>
												<td>{$d.name}</td>
												<td><a href="{$d.value}" target="_blank">{$d.value}</a></td>
											</tr>
											{/foreach}
										</tbody>
									</table>
								</div>
							</div>
						</div>

						<div class="tab-pane" name="tab_keys">		
							<div class="row form-inner">
								<div class="col-md-12 col-xs-12">
									<table class="table table-frame">
										<thead>
											<tr>
												<td>Наименование ключа</td><td>Значение ключа</td>
											</tr>
										</thead>
										<tbody>
											{foreach $shipping_data.keyList as $k}
											<tr>
												<td>{$k.name}</td>
												<td>{$k.value}</td>
											</tr>
											{/foreach}
										</tbody>
									</table>
								</div>
							</div>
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
