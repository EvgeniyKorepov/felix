<div class="window" ctl="connection_device_ip_port_select_form">
	<div class="modal-dialog modal-md2">
		<div class="modal-content">
		<form name="fm_ip_select">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Выбор порта подключения
				</h4>
			</div>

			<div class="modal-body form-horizontal">				
				<div class="row form-inner-lrb">
					<div class="col-xs-12">
						<div class="checkbox" style="margin-bottom:15px">
							<label><input name="available_only" type="checkbox" value="1" checked>Отображать только доступные для подключения порты</label>
						</div>
					</div>
					<div class="col-xs-12">
						{foreach $device as $d}
						<table class="table table-frame table-narrow" style="margin-bottom:15px;">
								<thead>
									<tr>
										<td><b>{$d.name|escape}</b> ( {$d.ip} ) {if $d.comment != ''}<i class="comment">{$d.comment}</i>{/if}{if $d.address.name} - {$d.address.name}{/if}</td>
									</tr>
								</thead>
								<tbody>
								{foreach $d.port_config as $c}
								{$current=0}
								{$current= ($d.ip == $sw_ip && $c.number == $sw_port)}
								{$disabled= ($c.usage != 1 || $c.connection) && !$current && !($c.connection && $c.connection.id == $connection_id)}
								<tr style="{if $current}background-color:#e3f6ff;{/if}{if $disabled}display:none{/if}" port_disabled="{$disabled}">
									<td><a {if !$disabled}name="device_port"{/if} {if $disabled}class="disabled" style="color:#999;"{/if}
										   device_ip="{$d.ip}"
										   device_name="{$d.name|escape}"
										   device_port="{$c.number|escape}"
										   
										   >{$c.number} - {$port_usage[$c.usage].name}{if $c.connection}<i class="fa fa-plug" style="margin:0 10px"></i>{$c.connection.address.name|escape}{else if !$disabled}<i class="fa fa-plug" style="margin:0 10px;color:#a2ea08"></i>{/if}</a></td>
								</tr>
								{/foreach}
								</tbody>
						</table>						
						{/foreach}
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
