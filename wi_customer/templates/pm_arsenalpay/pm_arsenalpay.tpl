{extends file='bl_customer_portal/payment.tpl'}

{block name=form}

{assign var=payment_service value=$session->get_menu()}

<form name="fm_pm_arsenalpay" action="https://arsenalpay.ru/widget.html" target="_blank">
	<input type="hidden" name="widget" value="{$form.widget}" >
	<input type="hidden" name="destination" value="" >

	<div class="row" >
		<div class="cell col-lg-12" >
			<div class="form form-payment-params">
				<h1>{$payment_service.name}</h1>
					<div class="form-group form-group-lg row">
						<label class="col-md-3 col-sm-4 form-control-label">Сумма платежа</label>
						<div class="col-md-3 col-sm-4">
							<div class="input-group">
								<input name="amount" type="number" step="0.01" class="form-control" value="{$sum}" placeholder="" >
								<span class="input-group-addon" style="border:none; background-color:transparent;"> {$currency[$session->personal_account.currency].sign}</span>
							</div>
						</div>
					</div>
					<div class="form-group form-group-lg row" style="margin-top:60px;">
						<div class="col-sm-3 col-md-offset-3 col-sm-offset-4">
							<button name="btn_submit" type="button" class="btn btn-wide">Далее</button>
						</div>
					</div>
			</div>
			
			
			<div class="form form-payment-params" style="background-color:#ffffff">
				<img src="/templates/pm_arsenalpay/css/logo-mps@2x.png">
			</div>


			<div class="form form-payment-params" style="background-color:#ffffff">
				<b>Оплата банковской картой онлайн</b><br>
				На нашем сайте Вы можете оплатить услугу интернета банковской картой Visa, MasterCard или Мир. После подтверждения откроется защищенное окно со страницей платёжного сервис провайдера ArsenalPay, где Вам необходимо ввести данные Вашей банковской карты. Для дополнительной аутентификации держателя карты используется протокол 3D Secure. Если Ваш банк поддерживает данную технологию, Вы будете перенаправлены на его сервер для дополнительной идентификации. Информацию о правилах и методах дополнительной идентификации уточняйте, пожалуйста, в банке, выдавшем Вам банковскую карту.
			</div>

			<div class="form form-payment-params" style="background-color:#ffffff">
				<b>Гарантии безопасности онлайн платежей</b><br>
				Процессинговый центр ArsenalPay защищает и обрабатывает данные Вашей банковской карты по максимальному международному стандарту безопасности — Payment Card Industry Data Security Standard 3.2 level 1 (сокращенно PCI DSS). Этот стандарт разработан платёжными системами Visa и MasterCard. Каждый год сертифицированные аудиторы проверяют, соответствует ли процессинговый центр всем требованиям и после этого выдают сертификат. Передача информации в платёжный шлюз происходит с применением технологии шифрования TLS. Дальнейшая передача информации происходит по закрытым банковским сетям, имеющим наивысший уровень надежности. ArsenalPay не передает данные Вашей карты нам и иным третьим лицам. Для дополнительной аутентификации держателя карты используется протокол 3D Secure. Предоставляемая Вами персональная информация (имя, адрес, телефон, email, номер кредитной карты) является конфиденциальной и не подлежит разглашению. Данные Вашей кредитной карты передаются только в зашифрованном виде и не сохраняются на нашем сервере. В случае, если у Вас есть вопросы по совершенному платежу, Вы можете обратиться в службу поддержки клиентов по электронной почте pay@arsenalpay.ru
			</div>

			<div class="form form-payment-params" style="background-color:#ffffff">
				<b>Политика обработки персональных данных</b><br>
				Под «персональными данными» подразумеваются любые сведения, относящиеся к определенному физическому лицу. Примерами персональных данных являются имя и фамилия, адрес электронной почты, IP-адрес и номер телефона. Платежная система ArsenalPay  собирает следующие персональные данные:

				<br>- сведения о приобретении услуг, включая регистрационные и платежные данные<br>

				- сведения об использовании сайта, устройств и мобильных приложений, а также аналогичные данные, собираемые автоматически, например файлами cookie или подобными технологиями.<br>

				Мы можем использовать Ваши персональные данные для: обработки ваших платежных операций предотвращения и защиты от мошенничества и прочих рисков правовой и информационной безопасности предоставления Вам индивидуальных услуг и рекомендаций.

				Мы применяем соответствующие меры для защиты Ваших персональных данных и храним их только ограниченный период времени.
			</div>

			<div class="form form-payment-params" style="background-color:#ffffff">
				<b>Разрешение споров</b><br>

				Согласно постановления правительства РФ от 19 января 1998 г. в  Абонент вправе отказаться от услуги и потребовать возврата уплаченной за услугу денежной суммы. Возврат денежных средств осуществляется строго на ту карту, с которой была выполнена оплата.

				Все спорные вопросы решаются путем переговоров и в рамках законодательства РФ
			</div>

			{if $form.contact_info}
			<div class="form form-payment-params" style="background-color:#ffffff">
				<b>Контактная информация:</b><br>
				{$form.contact_info|escape|nl2br}
			</div>
			{/if}
			
			
		</div>
	</div>

</form>

{/block}

{block name=script}
		<script src="/templates/pm_arsenalpay/pm_arsenalpay.js"></script>
{/block}
