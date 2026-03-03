{function name=line_type_tree}
	{foreach $line_type as $t}
	<option value="{$t.id}" line_type_name="{$t.name|escape}">{$t.name}{if $t.comment} {literal}{{/literal}{$t.comment}{literal}}{/literal}{/if}</option>
	{/foreach}
	{foreach $group|@sortby:"name" as $g}
	<optgroup label="{$g.name|escape}">
		{call name=line_type_tree group=$g.line_type_group line_type=$g.line_type}
	</optgroup>
	{/foreach}
{/function}

<div class="fiber_map_page" ctl="fiber_map_page" map_id="{$map.id}" 
	 {literal}
	 	button_title='{
			"settings": "Настройки",
			"print": "Печать",
			"zoom_in": "Увеличить масштаб",
			"zoom_out": "Уменьшить масштаб",
			"locate": "Центрировать карту в текущую геопозицию",
			"cable_start": "[C] Новая ВОЛС",
			"cable_stop": "[C] Завершить ВОЛС",
			"box_start": "[X] Добавить кабельную муфту",
			"box_stop": "[X] Отменить размещение кабельной муфты",
			"ponbox_start": "[B] Добавить PON-бокс",
			"ponbox_stop": "[B] Отменить размещение PON-бокса",
			"mount_start": "Добавить узел связи",
			"mount_stop": "Отменить размещение узла связи",
			"margin_start": "[Z] Добавить запас кабеля",
			"margin_stop": "[Z] Отменить размещение запаса кабеля",
			"house_start": "[A] Добавить абонентское подключение",
			"house_stop": "[A] Отменить размещение абонентского подключения",
			"support_start": "[S] Переключиться в режим добавления опор",
			"support_stop": "[S] Выключить режим добавления опор",
			"edit_start": "[V] Режим редактирования размещения объектов на карте",
			"edit_stop": "[V] Выйти из режима редактирования размещения объектов на карте",
			"edit_plus_start": "Режим добавления точек ВОЛС",
			"edit_plus_stop": "Выйти из режима добавления точек ВОЛС",
			"edit_minus_start": "Режим удаления точек ВОЛС",
			"edit_minus_stop": "Выйти из режима удаления точек ВОЛС",
			"delete_start": "[E] Режим удаления объектов",
			"delete_stop": "[E] Выйти из режима удаления объектов"
					  }'
	 {/literal}
	 >

	<div id="fiber_map"></div>

	<div name="map_menu" class="form-inline" style="display:none">
		<div>
			<select name="line_type" class="form-control" style="width:400px">
				{call name=line_type_tree group=$line_type_group line_type=$line_type}
			</select>
		</div>
	</div>
	
	<div name="line_tooltip_template">
		<div class="leaflet-tooltip-data">
			<div name="node0" class="node"></div>
			<div name="node1" class="node"></div>
			<div class="fiber_count">ОВ: <span name="fiber_count"></span></div>
			<div class="line_type">Тип: <span name="line_type"></span></div>
		</div>
	</div>
	<div name="node_tooltip_template">
		<div class="leaflet-tooltip-data">
			<div name="num" class="node_num"></div>
			<div name="name" class="node_name"></div>
			<div name="comment" class="node_comment"></div>
		</div>
	</div>
	
</div>