<!DOCTYPE html>
<html lang="ru">
	{if $block_id == -1} {* Гостевой доступ *}
		{capture assign='title'}Настройка подключения{/capture}
		{capture assign='text'}
			<p>Эта страница может появляться в случае, если используется новое устройство для доступа в Интернет.</p>
			<p>Перейдите в Личный кабинент абонента для регистрации нового устройства и настройки подключения.</p>
			{if $tech_support_phone}
			<p>
				Если возникли сложности с настройкой подключения, обратитесь в службу поддержки: 
				<a href="tel:{$tech_support_phone}" class="tech-support-phone">{$tech_support_phone}</a>.
			</p>
			{/if}
		{/capture}
	{else if $block_id == 1} {* Финансовая блокировка *}
		{capture assign='title'}Финансовая блокировка{/capture}
		{capture assign='text'}
			<p>Доступ в Интернет заблокирован из-за неоплаты.</p>
			<p>Пополните ваш лицевой счет для восстановления доступа.</p>
			{if $tech_support_phone}
			<p>
				Если возникли сложности с пополнением лицевого счета, обратитесь в службу поддержки: 
				<a href="tel:{$tech_support_phone}" class="tech-support-phone">{$tech_support_phone}</a>.
			</p>
			{/if}
		{/capture}
	{else if $block_id == 2} {* Добровольная блокировка *}
		{capture assign='title'}Добровольная блокировка{/capture}
		{capture assign='text'}
			<p>Доступ в Интернет временно заблокирован (заморожен) по требованию абонента.</p>
			<p>Чтобы восстановить доступ, отключите услугу "Заморозка" в личном кабинете.</p>
			{if $tech_support_phone}
			<p>
				Если возникли сложности с разблокировкой доступа, обратитесь в службу поддержки: 
				<a href="tel:{$tech_support_phone}" class="tech-support-phone">{$tech_support_phone}</a>.
			</p>
			{/if}
		{/capture}
	{else if $block_id == 3} {* Административная блокировка *}
		{capture assign='title'}Административная блокировка{/capture}
		{capture assign='text'}
			<p>Доступ в Интернет заблокирован администратором.</p>
			{if $tech_support_phone}
			<p>
				Обратитесь в службу поддержки для восстановления доступа: 
				<a href="tel:{$tech_support_phone}" class="tech-support-phone">{$tech_support_phone}</a>.
			</p>
			{/if}
		{/capture}
	{else if $block_id == 4} {* Учетная запись не активирована *}
		{capture assign='title'}Учетная запись не активирована{/capture}
		{capture assign='text'}
			<p>Учетная запись не активирована.</p>
			<p>Активируйте учетную запись в личном кабинете.</p>
			{if $tech_support_phone}
			<p>
				Обратитесь в службу поддержки при возникновении сложностей с активацией учетной записи: 
				<a href="tel:{$tech_support_phone}" class="tech-support-phone">{$tech_support_phone}</a>.
			</p>
			{/if}
		{/capture}
	{else if $block_id == 9} {* Учетная запись отключена *}
		{capture assign='title'}Учетная запись отключена{/capture}
		{capture assign='text'}
			<p>Учетная запись отключена.</p>
			{if $tech_support_phone}
			<p>
				Обратитесь в службу поддержки для восстановления доступа: 
				<a href="tel:{$tech_support_phone}" class="tech-support-phone">{$tech_support_phone}</a>.
			</p>
			{/if}
		{/capture}
	{/if}
	
	<head>
		<title>{$title}</title>

		<meta charset="utf-8">
		<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
		<meta http-equiv="x-ua-compatible" content="ie=edge">
		
		<style>
			html, input {
				font-family: Verdana, Arial, Helvetica, sans-serif;
			}
			.stub-frame {
				margin: auto;
				width: 50%;
				margin-top: 7%;
				padding: 10px;
			}
			@media (max-width: 800px) {
				.stub-frame {
					width: 70%;
				}
			}
			@media (max-width: 480px) {
				.stub-frame {
					margin-top: 15%;
					width: 90%;
				}
			}

			.stub-title {
				font-size: 2rem;
				text-align: center;
				margin-bottom: 4rem;
			}
			@media (max-width: 800px) {
				.stub-title {
					font-size: 1.7rem;
				}
			}
			@media (max-width: 480px) {
				.stub-title {
					font-size: 1.5rem;
				}
			}			
			.stub-text {
				font-size: 1.0rem;
			}
			.stub-logo{
				background-image: url('data:image/svg+xml,<svg viewBox="0 0 152 37" xmlns="http://www.w3.org/2000/svg"><g fill="none" fill-rule="evenodd"><path d="M143.89 18.36c1.26 0 2.34-.13 3.23-.39a7.23 7.23 0 002.31-1.13 4.74 4.74 0 001.5-1.83c.32-.7.48-1.47.48-2.3 0-.72-.11-1.3-.34-1.74a3.8 3.8 0 00-2.13-1.86 6.06 6.06 0 00-1.27-.33V8.6a4.08 4.08 0 003.28-4.05 3.8 3.8 0 00-.47-1.92 3.9 3.9 0 00-1.43-1.4A7.2 7.2 0 00147 .47a15.8 15.8 0 00-6.25.07c-1.1.24-1.96.5-2.6.75v3.78h.43a11 11 0 012.5-1.1 8.48 8.48 0 013.45-.3c.42.04.77.14 1.08.28.27.12.5.3.68.5.18.22.27.5.27.86 0 .48-.09.84-.26 1.08-.17.25-.43.45-.77.6-.33.13-.73.22-1.2.26-.47.04-1 .06-1.62.06h-1v3.12h.97c.46 0 .96 0 1.5.02.54 0 1 .08 1.38.2.39.12.7.32.93.6.23.27.35.66.35 1.17 0 .53-.09.93-.26 1.2-.17.28-.4.52-.69.71-.37.25-.82.41-1.35.49a8.51 8.51 0 01-4.04-.33c-.93-.3-1.73-.65-2.4-1.06h-.46v3.83c.65.28 1.5.54 2.53.76 1.03.23 2.27.34 3.72.34z" fill="%230073F4" fill-rule="nonzero"/><path fill="%234B4B4B" fill-rule="nonzero" d="M107 37l7.5-8 7.5 8h10l-12-12 12-12h-9.5l-8 8-8-8H97l11.5 12L97 37z"/><path fill="%234B4B4B" d="M86 13h8v24h-8zM58 37V13h8v18h17v6zM55 31v6H29v-6h26zm0-9v6H29v-6h26zm0-9v6H29v-6h26zM26 22v6H8v9H0V22h26zm0-9v6H0v-6h26z"/></g></svg>');
				height: 50px;
    			background-repeat: no-repeat;
				margin-left: 20px;
				margin-top: 20px;
			}
			.customer-portal-button {
				text-align: center;
				margin-top: 8rem;
			}
			.customer-portal-button input {
			    padding: 20px;
			    font-size: 1.0rem;
				background-color: #3679de;
  				border: 1px solid #2859a4;
  				color: #fff;
  				border-bottom: 3px solid #2859a4;		
			}
			.customer-portal-button input:hover {
				background-color: #4689fe;
				border: 1px solid #3869e4;
				border-bottom: 3px solid #3869e4;
				cursor: pointer;
			}
			.tech-support-phone {
			}
		</style>
	</head>

	<body>
		<div class="stub-logo"></div>
		<div class="stub-frame">
			<div class="stub-title">{$title}</div>
			<div class="stub-text">{$text}</div>
			<div class="customer-portal-button">
				<form action="{$customer_portal_link}" method="post">
					<input type="submit" value="перейти в Личный кабинет">
				</form>
			</div>
		</div>
	</body>
</html>