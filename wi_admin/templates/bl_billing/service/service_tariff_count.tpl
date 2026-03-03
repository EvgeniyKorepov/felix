	<div class="pull-right">
		<a name="btn_tariff" type="button" 
		class="btn btn-link {if !$service.id}disabled{/if}">{if $tariff_count}Используется в <b>{$tariff_count}</b> {$tools->get_number_ending({$tariff_count},array('тарифном','тарифных','тарифных'))} {$tools->get_number_ending({$tariff_count},array('плане','планах','планах'))}{else}Не используется в тарифных планах{/if}<i class="fa fa-pencil" style="margin-left: 8px"></i></a>
	</div>