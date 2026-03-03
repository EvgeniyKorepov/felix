{include file="common/i18n/i18n.tpl"}

<table class="table table-bordered">
	<thead>
	<tr><td>Внутренние комментарии</td></tr>
	</thead>
	<tbody name="order_comment_table">
		<tr>
			<td>
				{foreach $order_comment as $oc}
					<div>
						<div>{$oc.admin.name}</div>
						<div style="font-size: 0.8em;color: #aaa;">
							{$year=$oc.date_add|date_format:"%Y"}
							{$current_year="Y"|date}
							{$oc.date_add|date_format:"%e"} {call name=date_literal_month date=$oc.date_add} {if $year != $current_year}{$year}{/if} в {$oc.date_add|date_format:"%H:%M"}
						</div>
						<div style="padding:5px 0 15px 0">
							<span comment_text>{$oc.comment|escape|nl2br}</span>
							<span style="font-size: 0.8em;color: #aaa;">
								{if $oc.date_change} ( изменено {$oc.date_change|date_format:"%e"} {call name=date_literal_month date=$oc.date_change} в {$oc.date_change|date_format:"%H:%M"} ){/if}
							</span>
							{if $oc.admin.id == $admin_id}<a class="gray-link" name="edit_comment" order_comment_id="{$oc.id}" style="margin-left:8px;"><i class="fa fa-pencil"></i></a>{/if}
						</div>
					</div>
				{/foreach}
			</td>
		</tr>
	</tbody>
</table>



<textarea name="order_comment_text" class="form-control" style="height: 120px"></textarea>
<div new_comment>
	<input name="order_comment_post" order_comment_id="0" style="margin-top:15px;" class="btn btn-ok pull-right" value="Написать" type="button">
</div>
<div edit_comment style="display:none">
	<input name="order_comment_post" order_comment_id="0" style="margin-top:15px;" class="btn btn-ok pull-right" value="Изменить" type="button">
	<input name="cancel_comment_change" order_comment_id="0" style="margin-top:15px;margin-right:15px;" class="btn btn-cancel pull-right" value="Отмена" type="button">

</div>

