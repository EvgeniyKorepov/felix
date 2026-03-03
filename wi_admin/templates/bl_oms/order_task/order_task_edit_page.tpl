
<form name="fm_order_task" class="form-horizontal" style="max-width:none; padding-right:45px;">

	<div class="form-group">
		<div class="catalog-section-header" style="padding-bottom:0; padding-top:15px;">
			{if $task_group.id}Группа работ &laquo;{$task_group.name}&raquo;{else}{/if}
		</div>
	</div>
	
	<div class="form-group" >
		<input name="order_type_id" type="hidden" value="{$order_type_id}" />
		<table class="table table-frame">
			<thead>
			<tr>
				<td><input name="all_task" type="checkbox" /></td><td>Название работ</td>
			</tr>
			</thead>
			<tbody name="task_table_container">
				{foreach $task as $t}
					{assign var=disabled value=''}
					{if $order_type_task}
						{foreach $order_type_task as $ott}
							{if $t.id == $ott.task_id}
								{assign var=disabled value='disabled'}
								{break}
							{/if}
						{/foreach}
					{else if $order_task}
						{foreach $order_task as $ot}
							{if $t.id == $ot.task_id}
								{assign var=disabled value='disabled'}
								{break}
							{/if}
						{/foreach}
					{/if}
				<tr>
					<td><input name="task[]" value="{$t.id}" type="checkbox" {$disabled}/></td>
					<td>{$t.name} <i class="comment">{$t.comment}</i></td>
				</tr>
				{/foreach}
			</tbody>
		</table>
	</div>

</form>
