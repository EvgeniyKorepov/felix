{$apt_column=0}
{foreach $subnet_bind as $sb}
	{if $sb.number_range != ''}{$apt_column=1}{break}{/if}
{/foreach}

<div class="row">
	<div class="col-sm-12">
		<div class="catalog-section-header">Адреса подключения</div>
	</div>
</div>

<div class="row">
	<div class="col-xs-12">
		<table class="table table-frame table-striped table-hover">
			<thead>
			<tr>
				<td>Населенный пункт</td><td>Улица</td><td>Номер дома</td>{if $apt_column}<td>Квартиры</td>{/if}<td></td>
			</tr>
			</thead>

			<tbody name="subnet_bind_table_container">
				{foreach $subnet_bind as $sb}
				<tr>
					<td>{if $sb.city.id}{$sb.city.name}{else}любой{/if}</td>
					<td>{if $sb.street.id}{$sb.street.name}{else}любая{/if}</td>
					<td>{if $sb.building.id}{$sb.building.name}{else}любой{/if}</td>
					{if $apt_column}<td>{if $sb.number_range}{$sb.number_range}{else}любые{/if}</td>{/if}
					<td><a name="edit_subnet_bind" subnet_bind_id="{$sb.id}" class="pull-right"><i class="fa fa-pencil-square-o"></i></a></td>
				</tr>
				{/foreach}
			</tbody>
		</table>
	</div>
</div>

