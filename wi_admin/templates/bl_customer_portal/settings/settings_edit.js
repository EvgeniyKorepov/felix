//
// форма редактирования настроек
//

+function ($) {
	'use strict';
	
	// ф-я сортировки узлов для fancytree
	function fancytree_sort(a, b)
	{
		var a_position= a.data.position; if (a_position == undefined) a_position= 0;
		var b_position= b.data.position; if (b_position == undefined) b_position= 0;
		// сортируем, группы вверху
		var x = (a.isFolder() ? 0 : 10000) + a_position-0,
			y = (b.isFolder() ? 0 : 10000) + b_position-0;
		return x === y ? 0 : x > y ? 1 : -1;
	}

	// разворачиваем узел до заданного уровня
	function expand_node(node, depth) {
		node.setExpanded(true);
		depth--;
		if (depth > 0) {
			for (var i = 0; i < node.children.length; i++) {
				expand_node(node.children[i], depth);
			}
		}
	}

	// убираем дубликаты из массива строк
	function unique(array) {
		return $.grep(array, function(el, index) {
			return index === $.inArray(el, array);
		});
	}


	$.ctl.bl_customer_portal_settings_edit= function()
	{
		var wnd= $(this);
		var fm= wnd.find('[name="fm_settings"]');

		//
		// обработчик нажатия кнопки "Закрыть"
		wnd.find('[name="btn_close"]').click( function() {
			wnd.wm('close', false);
		});
		//
		// обработчик нажатия кнопки "OK"
		wnd.find('[name="btn_ok"]').click( function() {
			var handler= fm.find('[name="settings[handler]"]').val();
			
			// формируем список разрешенных пунктов меню
			for (const e of ['web', 'app']) {
				var items= [];
				var tree= fm.find('[name="tree_' + e + '_priv"]').fancytree("getTree");
				$.each(tree.getSelectedNodes(), function(index, node){
						$.each(node.getParentList(false, true), function(index, node){
							items.push(node.data.id);
						}
					)
				});
				wnd.find('[name="profile_'+e+'_priv"]').val(unique(items).join(' '));
			}

			var result= $.exec({'method': handler, 'form': fm}).data;
			//
			if (result.errno == 0)
			{
				wnd.wm('close');
			}
		});
		//
		// обаботчик чекбокса "Используется"
		fm.find('[name="settings[data][active]"]').click(function(){
			if (!$(this).prop('checked')) fm.find('[name="settings[data][default]"]').prop('checked','');
		});
		//
		// обаботчик чекбокса "Значение по умолчанию"
		fm.find('[name="settings[data][default]"]').click(function(){
			if ($(this).prop('checked')) fm.find('[name="settings[data][active]"]').prop('checked', true);
		});
		
		// WEB интерфейс =======================================================================================
		
		//
		// инициируем дерево доступных привилегий
		fm.find('[name="tree_web_priv"]').fancytree(
			{
				checkbox: true,
				selectMode: 3,
				minExpandLevel: 1, // 1: root node is not collapsible
				clickFolderMode: 4, // 1:activate, 2:expand, 3:activate and expand, 4:activate (dblclick expands)
				toggleEffect: false,
				activate: function(event, data) {
					//var node = data.node;
					//
				}
			}
		);
		var web_tree= fm.find('[name="tree_web_priv"]').fancytree("getTree");
		web_tree.getNodeByKey('.').sortChildren(fancytree_sort, true);
		expand_node(web_tree.getRootNode(), 3);
		//
		// устанавливаем обработчики для доп. настроек пунктов меню
		fm.find('[name="tree_web_priv"]').on('click', 'i[settings="1"]', function(){
			// открываем новое окно, загружаем в него данные
			wnd.wm('open', {
				'content':$.exec({
					method: 'bl_customer_portal.settings.web_menu_settings_edit_form.get',
					params: {
						'profile_id': fm.find('[name="settings[id]"]').val(),
						'menu_id': $(this).attr('menu_id')
					}
				}).html
			});
		});

		// Мобильное приложение =======================================================================================
		
		//
		// инициируем дерево доступных привилегий
		fm.find('[name="tree_app_priv"]').fancytree(
			{
				checkbox: true,
				selectMode: 3,
				minExpandLevel: 1, // 1: root node is not collapsible
				clickFolderMode: 4, // 1:activate, 2:expand, 3:activate and expand, 4:activate (dblclick expands)
				toggleEffect: false,
				activate: function(event, data) {
					//var node = data.node;
					//
				}
			}
		);
		var app_tree= fm.find('[name="tree_app_priv"]').fancytree("getTree");
		app_tree.getNodeByKey('.').sortChildren(fancytree_sort, true);
		expand_node(app_tree.getRootNode(), 3);
		//
		// устанавливаем обработчики для доп. настроек пунктов меню
		fm.find('[name="tree_app_priv"]').on('click', 'i[settings="1"]', function(){
			// открываем новое окно, загружаем в него данные
			wnd.wm('open', {
				'content':$.exec({
					method: 'bl_customer_portal.settings.app_menu_settings_edit_form.get',
					params: {
						'profile_id': fm.find('[name="settings[id]"]').val(),
						'menu_id': $(this).attr('menu_id')
					}
				}).html
			});
		});
		
		// =========================================================================================================
		
		//
		// отображаем первую страницу
		fm.find('[name="settings_tablist"] [data-toggle="tab"]:eq(0)').tab('show');
	}
}(jQuery);