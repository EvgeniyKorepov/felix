<div class="window" id="{$win_id}" ctl="agent_radius_conditions_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
						Условия отправки CoA/PoD запросов
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
					<div class="row">		
						<div class="col-sm-12">
							<ul class="nav nav-tabs" name="coa_tabs">
								<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_conditions]">Условия отправки</a></li>
								<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_resend]">Параметры повторной отправки</a></li>
							</ul>
						</div>
					</div>
					<div class="tab-content tab-content-frame">
						<div class="tab-pane" name="tab_conditions">								
							<div class="row">		
								<div class="col-sm-12">
					{$cond=[
							'cond_service_params_changed' => ['default' => ($coa_allowed+1), 'name' => 'Изменились параметры предоствления услуги "Интернет"'],
							'cond_block_changed' => ['default' => '1', 'name' => 'Статус блокировки учетной записи изменился'],
							'cond_no_service' => ['default' => '1', 'name' => 'Отсутствует подключенная услуга "Интернет"'],
							'cond_no_account_params' => ['default' => '1', 'name' => 'Отсутствуют параметры авторизации / подключения к услуге "Интернет"'],
							'cond_account_params_changed' => ['default' => '1', 'name' => 'Изменились параметры авторизации / подключения к услуге "Интернет"'],
							'cond_session_timeout' => ['default' => '1', 'name' => 'Превышен таймаут сессии (нет пакетов)'],
							'cond_nas_changed' => ['default' => '1', 'name' => 'Изменился IP-адрес NAS (абонент переключился на другой NAS)'],
							'cond_user_missing' => ['default' => '1', 'name' => 'Получен аккаунтинговый пакет для неавторизованного абонента'],
							'cond_no_start_accouning' => ['default' => '1', 'name' => 'Пропущен стартовый аккаунтинговый пакет (START)'],
							'cond_session_existed' => ['default' => '1', 'name' => 'Наличие незакрытых сессий при старте новой сессии']
						]}
								<table class="table table-frame table-hover table-coa_pod">
									<thead>
										<tr>
											<td>-</td>
											<td>PoD</td>
											<td>CoA</td>
											<td>Условие</td>
										</tr>
									</thead>
									<tbody>
										{foreach $cond as $id => $d}
											{if $conditions[$id]==''}{$conditions[$id]=$d.default}{/if}
										<tr>
											<td><input name="conditions[{$id}]" type="radio" value="0" {if $conditions[$id] == 0}checked{/if} ></td>
											<td><input name="conditions[{$id}]" type="radio" value="1" {if $conditions[$id] == 1}checked{/if} ></td>
											<td><input name="conditions[{$id}]" type="radio" value="2" {if $conditions[$id] == 2}checked{/if} ></td>
											<td>{$d.name}</td>
										</tr>
										{/foreach}
									</tbody>
								</table>
								</div>
							</div>
						</div>
						<div class="tab-pane" name="tab_resend">								
							<div class="row">		
								<div class="col-sm-12">
									<div class="form-group">
										<input name="coa_resend[coa_wait_for_reply]" type="hidden" value="0">
										<label class="col-xs-1 control-label"></label>
										<div class="checkbox col-xs-10">
										<label>                    	
											<input name="coa_resend[coa_wait_for_reply]" type="checkbox" value="1"
											{if $coa_resend.coa_wait_for_reply}checked{/if}
											>Выполнять повторную отправку CoA/PoD запроса при отсутствии ответа от NAS
										</label>
										</div>
									</div>

								</div>
							</div>
							
							<div coa_wait_for_reply="1" {if !$coa_resend.coa_wait_for_reply}style="display:none"{/if}>
								<div class="row">		
									<div class="col-sm-12">
										<div class="form-group">
											<label class="col-xs-9 control-label">Время ожидания ответа от NAS (сек)</label>
											<div class="col-xs-2">
												<input name="coa_resend[coa_reply_timeout]" type="text" class="form-control"
													   value="{$coa_resend.coa_reply_timeout}"
													   placeholder="5"
												>
											</div>
										</div>
										<div class="form-group">
											<label class="col-xs-9 control-label">Максимальное число повторов Coa/PoD запроса</label>
											<div class="col-xs-2">
												<input name="coa_resend[coa_attempt_count]" type="text" class="form-control"
													   value="{$coa_resend.coa_attempt_count}"
													   placeholder="5"
												>
											</div>
										</div>
										<div class="form-group">
											<label class="col-xs-9 control-label">Максимальное число CoA/PoD запросов отправляемых на NAS в секунду</label>
											<div class="col-xs-2">
												<input name="coa_resend[coa_ratelimit]" type="text" class="form-control"
													   value="{$coa_resend.coa_ratelimit}"
													   placeholder="100"
												>
											</div>
										</div>
									</div>
								</div>
									
							</div>
						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
							<div class="pull-right panel-std-btn">
								<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
								<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
							</div>
						</div>
					</div>
				</div>	<!-- /modal-footer -->
	
			</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
