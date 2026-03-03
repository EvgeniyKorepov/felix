{include file="common/i18n/i18n.tpl"}
<div id="{$win_id}" class="window window-bg-dark modal-fullscreen" ctl="card_set_select_form">

	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Блоки карт оплаты со стираемым слоем</h4>
			</div>

			<div class="modal-body">

				<ul name="card_set_tablist" class="nav nav-tabs">
					<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_card_set_list]">Блоки карт оплаты со стираемым слоем</a></li>
					
					<li name="refresh_card_set_list" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
				</ul>
		
				<div class="tab-content tab-content-frame">
					
					<div class="tab-pane" name="tab_card_set_list">		
						<form name="fm_card_set_select" class="form-horizontal form-inner-lr">
							<div class="row">
								<div class="col-sm-12">
									<div class="form-group">
										{if $scratch_card_set}
										<div class="col-sm-12">
										
											<table class="table table-bordered">
												<thead>
													<tr>
														<td>ID</td>
														<td>Дата добавления</td>
														<td>Название</td>
														<td>Номинал</td>
														<td>MIN номер</td>
														<td>MAX номер</td>
														<td>Общее количество</td>
														<td>Активировано</td>
														<td width="1%"></td>
													</tr>
												</thead>
												<tbody>
												{foreach $scratch_card_set as $s}
													<tr>
														<td>{$s.id}</td>
														<td>{$s.date_add|date_format:$i18n.date_format.date}&nbsp;<sup>{$s.date_add|date_format:$i18n.date_format.time}</sup></td>
														<td>{$s.name}{if $s.comment}<i class="comment">{$s.comment}</i>{/if}</td>
														<td>{$s.value|round:2}&nbsp;{$currency[$s.currency].short_name}</td>
														<td>{$s.stat.min_num}</td>
														<td>{$s.stat.max_num}</td>
														<td>{$s.stat.total_count}</td>
														<td>{$s.stat.activated_count}</td>
														<td>
															<a name="edit_card_set" card_set_id="{$s.id}" class="pull-right">
																<i class="fa fa-pencil-square-o"></i>
															</a>
														</td>
													</tr>
												{/foreach}
												</tbody>
									
											</table>
										</div>
										{/if}
										<div class="col-sm-12">
											<a name="add_card_set"><i class="fa fa-plus fa-green"></i>Добавить блок карт оплаты</a>
										</div>
									</div>
								</div>
							</div>			
						</form>
					</div>	<!-- /tab-pane -->
	
				</div>	<!-- /tab-content -->
			</div>	<!-- /modal-body -->

		</div>  <!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
