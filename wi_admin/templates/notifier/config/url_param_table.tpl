<table class="table table-frame table-hover">
	<thead>
		<tr>
			<td width="200px">Название переменной</td><td>Значение</td><td>Комментарий</td><td width="1px"></td>
		</tr>
	</thead>
	<tbody>
		{foreach $sms_gateway.params as $p}
		{if $p}
		<tr>
			<td>${$p.name|escape}</td>
			<td>{if $p.value != ''}{$p.value|escape}{else if $p.default != ''}<i class="comment">{$p.default|escape}</i>{/if}</td>
			<td>{$p.comment|escape}</td>
			<td><a name="edit_url_param" class="btn-link" index="{$id}"><i class="fa fa-pencil"></i></a></td>
		</tr>
		{/if}
		{/foreach}
	</tbody>
</table>
<div>
	<a name="add_url_param" class="btn-link">
		<i class="fa fa-plus fa-green"></i>Добавить переменную
	</a>
</div>
