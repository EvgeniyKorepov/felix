
<form name="fm_tariff_service" class="form-horizontal" style="max-width:none; padding-right:45px;">

	<div class="form-group">
		<div class="catalog-section-header" style="padding-bottom:0; padding-top:15px;">
			{if $service_group.id}Группа услуг &laquo;{$service_group.name}&raquo;{else}{/if}
		</div>
	</div>
	
	<div class="form-group" >
		<input name="tariff_id" type="hidden" value="{$tariff_id}" />
		<table class="table table-frame">
			<thead>
			<tr>
				<td><input name="all_service" type="checkbox" /></td><td>Услуга</td><td>Сумма периодического списания</td><td>Стоимость подключения / отключения</td>
			</tr>
			</thead>
			<tbody name="service_table_container">
				{foreach $service as $s}
					{assign var=disabled value=''}
					{foreach $service_ as $s_}
						{if $s.id == $s_.id}
							{assign var=disabled value='disabled'}
							{break}
						{/if}
					{/foreach}
				<tr>
					<td><input name="service[]" value="{$s.id}" type="checkbox" {$disabled}/></td>
					<td>{$s.name} <i class="comment">{$s.comment}</i></td>
					<td>{$s.price_periodic} {$currency[$s.currency].short_name}</td>
					<td>{$s.price_attach} / {$s.price_detach} {$currency[$s.currency].short_name}</td>
				</tr>
				{/foreach}
			</tbody>
		</table>
	</div>

</form>
