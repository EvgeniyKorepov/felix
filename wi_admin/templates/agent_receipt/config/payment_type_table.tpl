	<table class="table table-frame table-striped table-hover">
		<thead>
		<tr>
			<td width="65%">Тип платежа</td>
			<td width="30%">Тип лицевого счета</td>
			<td width="5%"></td>
		</tr>
		</thead>

		<tbody name="payment_type_container">
			{$payment_type_=[]}
			{foreach $payment_type as $pt}
				{$payment_type_[$pt.id]=$pt}
			{/foreach}
			{foreach $gateway.payment_type as $pt_id_str}
			{if $pt_id_str == ''}{continue}{/if}
			{$pt_arr= ':'|explode:$pt_id_str}
			{$pt_id=$pt_arr[0]}
			{if $pt_arr|@count > 1}{$pat_id=$pt_arr[1]}{else}{$pat_id=0}{/if}
			<tr>
				<td>{$payment_type_[$pt_id].name}</td>
				<td>{if $pat_id == 0}любой{else}{$personal_account_type[$pat_id].name|escape}{/if}</td>
				<td><a name="edit_payment_type"
					   payment_type_id="{$pt_id}" 
					   personal_account_type_id="{$pat_id}"
					   class="pull-right"><i class="fa fa-pencil-square-o"></i></a></td>
			</tr>
			{/foreach}
		</tbody>
	</table>
	<a name="add_payment_type" class="btn-link">
		<i class="fa fa-plus fa-green"></i>Добавить
	</a>
