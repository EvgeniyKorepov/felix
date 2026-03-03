{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb(NULL)}
{/block}


{block name=page}
	{assign var=menu value=$session->get_menu()}

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>{$menu.name}</h1>
			</div>
			<div class="success_form">
				<div>
					{block name=success_form}{/block}
				</div>
			</div>
			<div class="success_form_panel">
				{block name=success_button}{/block}
				<button name="btn_main_menu" type="button" class="btn btn-secondary btn-wide">На Главную</button>
			</div>
		</div>
	</div>

<br>
{/block}

