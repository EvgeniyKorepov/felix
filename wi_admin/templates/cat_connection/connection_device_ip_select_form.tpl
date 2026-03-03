<div class="window" ctl="connection_device_ip_select_form">
	<div class="modal-dialog modal-md2">
		<div class="modal-content">
		<form name="fm_ip_select">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Выбор оборудования
				</h4>
			</div>

			<div class="modal-body form-horizontal">				
				<div class="row form-inner">
					<div class="col-xs-12">
						<table class="table table-frame table-narrow" style="margin-bottom:0;">
							<thead>
								<tr>
									<td>IP-адрес</td>
									<td>Модель оборудования</td>
									<td>Адрес установки</td>
								</tr>
							</thead>
							<tbody>
							{foreach $device as $d}
							<tr>
								<td><a device_ip="{$d.ip}">{$d.ip}</a>{if $d.comment != ''}<i class="comment">{$d.comment}</i>{/if}</td>
								<td>
									{assign var="br" value=$d.sys_descr|strpos:"\n"}
									{if $br}
										{$d.sys_descr|substr:0:$br|escape}
										<span class="object-info-min">
											...
										</span>
										<span class="object-info-more">
											ещё
										</span>
										<span class="object-info-extra">
											{$d.sys_descr|substr:($br)|escape|nl2br}
										</span>
										<span class="object-info-less">
											свернуть
										</span>
									{else}
										{$d.sys_descr}
									{/if}	
								</td>
								<td>{$d.address.name}</td>
							</tr>
							{/foreach}
							</tbody>
						</table>
					</div>

				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
