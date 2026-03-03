{include file="common/i18n/i18n.tpl"}
<form name="fm_worker" class="form-horizontal">
	<input name="worker[id]" type="hidden" value="{$worker.id}" />

	<div class="catalog-page-header">
		{if $worker.id}
			Ответственный &laquo;<span name="label_worker_name">{$worker.name|escape}</span>&raquo;
		{else}
			Добавление нового ответственного
		{/if}
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Группа</label>
		<div class="col-xs-8">
			<select name="worker[worker_group_id]" class="form-control">
				<option>&nbsp;</option>
				{foreach $worker_group as $g}
				<option value="{$g.id}" {if $worker.worker_group_id == $g.id}selected{/if}>{$g.name|escape}</option>
				{/foreach}
			</select>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Название</label>
		<div class="col-xs-8">
			<input name="worker[name]" type="text" class="form-control" value="{$worker.name|escape}">
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Комментарий</label>
		<div class="col-xs-8">
			<textarea name="worker[comment]" type="text" class="form-control">{$worker.comment|escape}</textarea>
		</div>
	</div>
	<div class="form-group">
		<label class="col-xs-4 control-label">Администратор</label>
		<div class="col-xs-8">

			<select name="worker[params][admin_id]" class="form-control" >
				<option value="0">любой</option>
				{foreach $admin as $a}
					<option value="{$a.id}" {if $a.id == $worker.params.admin_id}selected{/if}>
						{if !empty($a.name)}{$a.name}{else}{$a.login}{/if}
					</option>
				{/foreach}
				{foreach $admin_group as $ag}
					<optgroup label="{$ag.name}">
					{foreach $ag.admin as $a}
						<option value="{$a.id}" {if $a.id == $worker.params.admin_id}selected{/if}>
							{if !empty($a.name)}{$a.name}{else}{$a.login}{/if}
						</option>
					{/foreach}
					</optgroup>
				{/foreach}
			</select>			
			
		</div>
	</div>

	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-section-header">График работ</div>
		</div>
	</div>

	<div class="row">
		<div class="col-sm-12">
			<table class="table table-frame table-hover schedule">
				<tbody name="schedule_table_container">
					{$shedule= $worker.params.schedule}
					{foreach [1,2,3,4,5,6,0] as $wday}
					<tr>
						<td>{call date_wday wday=$wday assign=wday_name}{$wday_name|capitalize}</td>
						<td>{if $shedule[$wday].holiday}
								Нерабочий день
							{else}
								{if $shedule[$wday]}с {"%02d"|sprintf:($shedule[$wday].work_day_start/3600)}:{"%02d"|sprintf:(($shedule[$wday].work_day_start%3600)/60)} до {"%02d"|sprintf:($shedule[$wday].work_day_finish/3600)}:{"%02d"|sprintf:(($shedule[$wday].work_day_finish%3600)/60)}{else}<i class="comment" style="margin-left:0">с 09:00 до 21:00</i>{/if}
								{foreach $shedule[$wday].free_time as $ft}
									<br>Нерабочее время: с {"%02d"|sprintf:($ft.start/3600)}:{"%02d"|sprintf:(($ft.start%3600)/60)} до {"%02d"|sprintf:($ft.finish/3600)}:{"%02d"|sprintf:(($ft.finish%3600)/60)}
									{if $ft.comment != ''} <i class="comment">{$ft.comment|escape}</i>{/if}
								{/foreach}
							{/if}
						</td>
						<td><a name="edit_schedule" wday="{$wday}" class="pull-right"
						><i class="fa fa-pencil"></i></a></td>
					</tr>
					{/foreach}
				</tbody>
			</table>

		</div>
	</div>


	<hr />
	
	<div class="form-group">
		<div class="col-xs-offset-4 col-xs-8">
			{if $worker.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$worker.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данного ответственного ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
