<div class="window" ctl="agent_radius_auth_on_block_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
						Условия авторизации при блокировке
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row">		
						<div class="col-sm-12">
			{$block=[
					'1' => ['default' => '1', 'name' => 'Финансовая блокировка'],
					'2' => ['default' => '1', 'name' => 'Добровольная блокировка'],
					'3' => ['default' => '1', 'name' => 'Административная блокировка'],
					'4' => ['default' => '1', 'name' => 'Не активирована'],
					'9' => ['default' => '1', 'name' => 'Отключена']
				]}
						<table class="table table-frame table-hover table-auth_on_block">
							<thead>
								<tr>
									<td colspan="2" style="border-bottom: 1px solid #ddd;">Авторизация</td>
									<td rowspan="2" style="border-left: 1px solid #ddd;">Тип блокировки</td>
								</tr>
								<tr>
									<td>Разрешена</td>
									<td>Запрещена</td>
								</tr>
							</thead>
							<tbody>
								{foreach $block as $id => $d}
									{if $auth_on_block[$id]==''}{$auth_on_block[$id]=$d.default}{/if}
								<tr>
									<td><input name="auth_on_block[{$id}]" type="radio" value="1" {if $auth_on_block[$id] == 1}checked{/if} ></td>
									<td><input name="auth_on_block[{$id}]" type="radio" value="0" {if $auth_on_block[$id] == 0}checked{/if} ></td>
									<td>{$d.name}</td>
								</tr>
								{/foreach}
							</tbody>
						</table>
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
