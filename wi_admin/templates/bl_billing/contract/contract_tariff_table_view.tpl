

<table class="table table-frame">
	<thead>
	<tr>
		<td>Тариф</td>
	</tr>
	</thead>

	{foreach $contract.tariff as $ct}
	<tr>
		<td>{$ct.name}</td>
	</tr>
	{/foreach}
</table>


