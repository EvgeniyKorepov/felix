{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb(NULL, {$service.name}, 2, true)}
{/block}



{block name=page}

{assign var=service_menu value=$session->get_menu()}

<form name="fm_service_detach" action="" method="post">
	<input type="hidden" name="action_id" value="{$service_menu.id}" >
	<input type="hidden" name="service_id" value="{$service.id}" >
	<input type="hidden" name="account_service_id" value="{$account_service_id}" >
	<input type="hidden" name="method" value="" >

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>Услуга</h1>
			</div>
			<div class="form">
				<div class="row">
					<div class="cell col-lg-12">
						<h1>Отключить услугу &laquo;{$service.name}&raquo; ?</h1>
						<br>
						<table class="table">
							<tbody>

								{if $service.price_detach}
								<tr>
									<td>
										Стоимость отключения услуги
									</td>
									<td style="font-size:1.5rem; line-height:1.5rem">
										{$service.price_detach|round:2} {$currency[$service.currency].sign}
									</td>
								</tr>
								{/if}

								{if $service.info}
								<tr>
									<td style="width:50%;">
										Описание
									</td>
									<td>
										{assign var="br" value=$service.info|strpos:"\n"}
										{if $br}
											{$service.info|substr:0:$br}
											<span class="object-info-min">
												...
											</span>
											<span class="object-info-more">
												ещё
											</span>
											<span class="object-info-extra">
												{$service.info|substr:($br+1)|nl2br}
											</span>
											<span class="object-info-less">
												свернуть
											</span>
										{else}
											{$service.info}
										{/if}											
									</td>
								</tr>
                                {/if}
							</tbody>
							<tfoot>
								<tr></tr>
							</tfoot>
						</table>
						<br>
						<br>
					</div>
				</div>
				<div class="row">
					<div class="cell col-lg-12">
						<button name="btn_do_service_detach" type="button" class="btn btn-wide btn-primary" >Отключить</button>
						<button name="btn_cancel" type="button" class="btn btn-secondary btn-wide" >Отмена</button>
					</div>
				</div>
			</div>
		</div>
	</div>
</form>

{/block}



{block name=script}
		<script src="/templates/bl_customer_portal/service_detach.js"></script>
{/block}

