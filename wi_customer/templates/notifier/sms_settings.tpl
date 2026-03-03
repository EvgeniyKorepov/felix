{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb()}
{/block}



{block name=page}

{$menu=$session->get_menu()}

<form name="fm_settings" action="" method="post">
	<input type="hidden" name="action_id" value="{$menu.id}" >
	<input type="hidden" name="method" value="" >

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>{$menu.name}</h1>
			</div>

			{if $method == 'apply' && $status}
				<div class="success_message">
				<h2>Операция успешно завершена</h2>				
					<p>{if $status == 1}SMS-уведомления включены.
					{else if $status == 2}Номер для SMS-уведомлений успешно изменен.
					{else if $status == 3}SMS-уведомления отключены.
					{/if}</p>
				</div>
			{/if}
						
			<div class="form">
				<div class="form-group form-group-lg row">
					<div class="col-sm-12">
						<h1>Настройка SMS-уведомлений</h1>
						<br>
						<p>При пополнении лицевого счета, на указанный номер мобильного телефона будет автоматически приходить SMS-сообщение, информирующее о поступлении средств.</p>
					</div>
				</div>

				<div class="form-group form-group-lg row">					
					<label class="col-md-3 col-sm-4 form-control-label">Номер для SMS-уведомлений</label>
					<div class="col-md-3 col-sm-5">
						<div class="input-group">
						{$sms_phone_number=''}
						{$customer_contact_id=0}
						{*foreach $customer_contact as $cc}
							{$sms_phone_number=$cc.num}
							{$customer_contact_id=$cc.id}
							{break}
						{/foreach*}
							<input name="customer_contact_id" type="hidden" value="{$customer_contact.id}">
							<input name="sms_phone_number" type="text" class="form-control" 
								value="{$customer_contact.num}" format="{$customer_contact_type.format}"
							>
						</div>
					</div>
				</div>
				<div class="form-group form-group-lg row" style="margin-top:60px;">
					<div class="col-sm-3 col-md-offset-3 col-sm-offset-4">
						<button name="btn_submit" type="button" class="btn">Сохранить</button>
					</div>
				</div>


			</div>
		</div>
	</div>



</form>

{/block}



{block name=script}
		<script src="/templates/common/lib/jquery.maskedinput/jquery.maskedinput.js"></script>
		<script src="/templates/notifier/sms_settings.js"></script>
{/block}

