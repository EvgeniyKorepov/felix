{foreach $service_class as $sc}
{foreach $sc.account_params as $ap}
<tr>
	<td>{$sc.name}</td>
	<td>{$ap.string}</td>
	<td>{$ap.scheme_name}</td>
	<td><a name="edit_account_params" module_name="{$sc.module_name}" account_params_id="{$ap.id}" class="pull-right"><i class="fa fa-pencil-square-o"></i></a></td>
</tr>
{/foreach}
{/foreach}