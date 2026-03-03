
<form name="fm_task_material" class="form-horizontal" style="max-width:none; padding-right:45px;">

	<div class="form-group">
		<div class="catalog-section-header" style="padding-bottom:0; padding-top:15px;">
			{if $material_group.id}Группа работ &laquo;{$material_group.name}&raquo;{else}{/if}
		</div>
	</div>
	
	<div class="form-group" >
		<input name="task_id" type="hidden" value="{$task_id}" />
		<table class="table table-frame">
			<thead>
			<tr>
				<td><input name="all_material" type="checkbox" /></td><td>Название типов расходных материалов</td>
			</tr>
			</thead>
			<tbody name="material_table_container">
				{foreach $material as $m}
					{assign var=disabled value=''}
					{foreach $task_material as $tm}
						{if $m.id == $tm.material_id}
							{assign var=disabled value='disabled'}
							{break}
						{/if}
					{/foreach}
				<tr>
					<td><input name="material[]" value="{$m.id}" type="checkbox" {$disabled}/></td>
					<td>{$m.name} <i class="comment">{$m.comment}</i></td>
				</tr>
				{/foreach}
			</tbody>
		</table>
	</div>

</form>
