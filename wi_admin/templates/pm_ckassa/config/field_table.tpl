<table class="table table-frame table-hover">
	<thead>
		<tr>
			<td width="150px">Имя поля</td><td>Значение</td><td width="1px"></td>
		</tr>
	</thead>
	<tbody>
		{foreach $payment_service.fields as $f}
		{if $f}
		<tr>
			<td>{$f.name|escape}</td>
			<td>{$f.value|escape}</td>
			<td><a name="edit_field" class="btn-link"><i class="fa fa-pencil"></i></a></td>
		</tr>
		{/if}
		{/foreach}
	</tbody>
</table>
<div>
	<a name="add_field" class="btn-link">
		<i class="fa fa-plus fa-green"></i>Добавить дополнительное поле
	</a>
</div>
