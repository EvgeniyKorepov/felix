{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb()}
{/block}



{block name=page}

{assign var=menu value=$session->get_menu()}

<form name="fm_tariff_info" action="" method="post">
	<input type="hidden" name="action_id" value="{$session->action_id}" >

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>{$menu.name}</h1>
			</div>
			<div class="form">
			
				<table class="table table-condensed table-border-bottom">
					<thead>
						<tr>
							<th>Тип услуги</th>
							<th>Параметры подключения</th>
							<th>Схема подключения</th>
						</tr>
					</thead>
					<tbody>
						{foreach $service_class as $sc}
						{foreach $sc.account_params as $ap}
						<tr>
							<td>{$sc.name}</td>
							<td>{$ap.string}</td>
							<td>{$ap.scheme.name}</td>
						</tr>
						{/foreach}
						{/foreach}
					</tbody>
				</table>
			</div>
		</div>
	</div>
</form>

{/block}


{block name=script}
		<script src="/templates/bl_customer_portal/account_info.js"></script>
{/block}


