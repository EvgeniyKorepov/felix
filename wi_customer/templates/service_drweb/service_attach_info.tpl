{extends file='bl_customer_portal/service_info.tpl'}


{block name=service_info}
	<h1>Инструкция по настройке</h1>
	<br>
	<table class="table">
		<tbody>
			<tr>
				<td>
				Скачайте и установите &laquo;Антивирус Dr.Web&raquo; по ссылке: 
				<a class="link" href="{$account_params[0].download_link}" >{$account_params[0].download_link}</a>
				</td>
			</tr>
		</tbody>
		<tfoot>
			<tr></tr>
		</tfoot>
	</table>
	<br>
	<br>
{/block}
