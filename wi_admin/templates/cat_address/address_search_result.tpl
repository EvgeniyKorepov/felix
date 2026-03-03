<table class="table table-striped" style="margin-bottom:0;margin-top: 15px;border-bottom:1px solid #d7d7d7;">
	<tbody>
	{foreach $building as $b}
		<tr>
			<td>
				<i class="fa fa-circle building-connected-{$b.connected}"></i>
				<a building_id="{$b.id}">
				{$b.name}
				</a>
			</td>
		</tr>
	{/foreach}
	</tbody>
<table>
