<table class="table table-frame table-narrow table-hover" style="margin-bottom:0;">
	<thead>
		<tr>
		<td style="width:250px">Следующий тариф</td>
		<td>Условие</td>
		<td style="width:0px">
			<a {if $tariff.id && !$tariff.contract_id}name="add_tariff_next"{/if} class="btn-link pull-right{if !$tariff.id || $tariff.contract_id} disabled{/if}">
			<i class="fa fa-plus fa-green" style="margin-right:0"></i>
			</a>
		</td>
		</tr>
	</thead>
	<tbody>
		{$next_method=[1,2]}
		{foreach $next_method as $nm}
		{if ($nm==1 && $tariff.next_tariff_id) || ($nm==2 && $tariff.on_block_tariff_id)}
		<tr>
			<td>
				{if $nm==1 && $tariff.next_tariff_id}
					{$tariff.next_tariff_name|escape}{if $tariff.next_tariff_comment}<i class="comment">{$tariff.next_tariff_comment|escape}</i>{/if}
				{else if $nm==2 && $tariff.on_block_tariff_id}
					{$tariff.on_block_tariff_name|escape}{if $tariff.on_block_tariff_comment}<i class="comment">{$tariff.on_block_tariff_comment|escape}</i>{/if}
				{/if}
			</td>
			
			<td>
				{if $nm==1 && $tariff.next_tariff_id}
					{$tariff.next_in_period} РП
				{else if $nm==2 && $tariff.on_block_tariff_id}
					Фин. блок.
				{/if}
				<a name="edit_tariff_next"
				   next_method="{$nm}"
				   style="margin-left:8px"
				><i class="fa fa-pencil"></i></a>
			</td>
			<td><a name="del_tariff_next"
				   next_method="{$nm}"
				   class="pull-right"
					confirm="Вы действительно хотите удалить выбранную запись ?"
				><i class="fa fa-remove"></i></a></td>
		</tr>
		{/if}
		{/foreach}
	</tbody>
</table>
