{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb(NULL, 'Ошибка')}
{/block}


{block name=page}
	{assign var=payment_service value=$session->get_menu()}

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>Ошибка</h1>
			</div>
			<div class="error_form">
				<h2>Произошла ошибка при выполнении операции</h2>
				<p>{$errstr}</p>
				{block name=error_form}{/block}
			</div>
			<div class="error_form_panel">
				<button name="btn_main_menu" type="button" class="btn btn-secondary btn-wide">На Главную</button>
			</div>
		</div>
	</div>
<br>
{/block}

