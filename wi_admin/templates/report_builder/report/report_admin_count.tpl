	<div class="pull-right">
		<a name="btn_admin" type="button" 
		class="btn btn-link {if !$report.id}disabled{/if}">{if $admin_count}Доступен для <b>{$admin_count}</b> {$tools->get_number_ending({$admin_count},array('администратора','администраторов','администраторов'))}{else}Недоступен для администраторов{/if}<i class="fa fa-pencil" style="margin-left: 8px"></i></a>
	</div>