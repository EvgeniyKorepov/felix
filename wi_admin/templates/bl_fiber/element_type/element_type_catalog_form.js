//
// форма справочника типов пассивных элементов
//

+function ($) {
	'use strict';

	// ф-я сортировки узлов для fancytree
	function fancytree_sort(a, b)
	{
		// сортируем, группы вверху
		var x = (a.isFolder() ? "0" : "1") + a.title.toLowerCase(),
			y = (b.isFolder() ? "0" : "1") + b.title.toLowerCase();
		return x === y ? 0 : x > y ? 1 : -1;
	}


	function update_element_numbers(table) {
		$('tr[index]',table).each(function(i, v){
			$('td:first', this).text(i+1);
			$('input', this).attr('placeholder', i+1);
		});
	}

	$.ctl.element_type_catalog_form= function()
	{
		var wnd= $(this);
		var tree;	
		//
		// обработчик нажатия кнопки "Закрыть"
		wnd.find('[name="btn_close"]').click( function() {
			wnd.wm('close');
		});
		//
		// инициируем сплиттер
		var splitter= wnd.find('.modal-body').split({orientation:'vertical', position: '20%', limit: 400, x_delta: 30});
		//
		// обработчик выбора группы в дереве
		function show_element_type_group(element_type_group_id)
		{
			var active_node= tree.getActiveNode();
			if (active_node == undefined) active_node= tree.getNodeByKey('root-0');
			//
			var element_type_group= {};
			element_type_group.id= element_type_group_id;
			//
			if (element_type_group_id == 0)
			{
				active_node= tree.getNodeByKey('root-0');
				active_node.setActive(true, {noEvents:true});
			}
			if (active_node == null) return;
			//
			var edit_page_container= wnd.find('[name="edit_page_container"]');
			edit_page_container.html(
				$.exec({
					'method': 'bl_fiber.element_type.element_type_group_edit_page.get',
					'params': {'element_type_group': element_type_group}
				}).html
			);
			if (element_type_group_id == 0) wnd.find('[name="element_type_group[name]"]').focus();
			//
			// обработчик кнопки "Сохранить" для группы
			var fm= edit_page_container.find('[name="fm_element_type_group"]');
			fm.find('[name="btn_save"]').click( function() {
				//
				var result= $.exec({'method': 'bl_fiber.element_type.element_type_group_edit_page.set', 'form': fm }).data;
				//
				if (result.errno == 0)
				{
					var title= result.element_type_group.name + ' <i>' + result.element_type_group.comment + '</i>';
					//
					if (element_type_group_id == 0)
					{// новая группа типов заявок
						var node= {
							'data':{'element_type_group_id': result.element_type_group.id}, 
							'title': title, 
							'folder': true, 
							'key': 'element_type_group_id-' + result.element_type_group.id
						};
						//
						active_node= active_node.addNode(node, 'child');
						active_node.getParent().sortChildren(fancytree_sort); // сортируем
						active_node.setActive();
					}
					else
					{
						active_node.setTitle(title); // обновляем название гуппы в дереве
						active_node.getParent().sortChildren(fancytree_sort); // сортируем
						fm.find('[name="label_element_type_group_name"]').html(result.element_type_group.name); // обновляем название группы в заголовке формы
					}
				}
			});
			//
			// обработчик нажатия кнопки "Удалить" для группы
			fm.find('[name="btn_delete"]').click( function() {
				$.confirm($(this).attr('confirm'), function() {
					var res= $.exec({'method':'bl_fiber.element_type.element_type_group_edit_page.del', 'form':fm}).data;
					if (res.errno == 0)
					{ // удаляем группу из дерева
						var active_node = tree.getActiveNode();
						active_node.remove();
						edit_page_container.html(''); // очищаем форму
					}
				});
			});
			//
		}
		//
		// обработчик выбора типа элемента в дереве
		function show_element_type(element_type_id, element_class_id= undefined)
		{
			var active_node= tree.getActiveNode();
			if (active_node == undefined) active_node= tree.getNodeByKey('root-0');
			//
			var element_type= {};
			element_type.id= element_type_id;
			//
			if (element_type_id == 0)
			{
				if (active_node.data.element_type_group_id !== undefined) ;
				else if (active_node.data.element_type_id !== undefined) active_node= active_node.getParent();
				else active_node= null;
				//
				if (active_node != null)
				{
					active_node.setActive(true, {noEvents:true});
					element_type.element_type_group_id= active_node.data.element_type_group_id;
				}
			}
			if (active_node == null) return;
			//
			var edit_page_container= wnd.find('[name="edit_page_container"]');
			edit_page_container.html(
				$.exec({
					'method': 'bl_fiber.element_type.element_type_edit_page.get',
					'params': {'element_type': element_type, 'element_class_id': element_class_id,
					'view_mode': 'page'}
				}).html
			);
			if (element_type_id == 0) wnd.find('[name="element_type[name]"]').focus();
			//
			// обработчик кнопки "Сохранить" для типа элемента
			var fm= edit_page_container.find('[name="fm_element_type"]');
			fm.find('[name="btn_save"]').click( function() {
				//
				if (!fm.validate()) return;
				//
				var element_class_id= fm.find('[name="element_type[element_class_id]"]').val();
				var data= {};
				switch (element_class_id-0)
				{
					case 101:
					{
						data.in= [];
						$('table[name="in"] tr[index]',fm).each(function(i, v){
							var p= {};
							var name= $('input', this).val();
							if (name) p.name= name;
							var color= $('select[color_select]', this).val();
							if (color) p.color= color;
							if ($.isEmptyObject(p)) p.empty= 1;
							data.in.push(p);
						});
						data.out= [];
						$('table[name="out"] tr[index]',fm).each(function(i, v){
							var p= {};
							var name= $('input', this).val();
							if (name) p.name= name;
							var color= $('select[color_select]', this).val();
							if (color) p.color= color;
							if ($.isEmptyObject(p)) p.empty= 1;
							data.out.push(p);
						});
						break;
					}
					case 102:
					{
						data.in= [];
						$('table[name="in"] tr[index]',fm).each(function(i, v){
							var p= {};
							var name= $('input', this).val();
							if (name) p.name= name;
							var color= $('select[color_select]', this).val();
							if (color) p.color= color;
							if ($.isEmptyObject(p)) p.empty= 1;
							data.in.push(p);
						});
						data.out= [];
						$('table[name="out"] tr[index]',fm).each(function(i, v){
							var p= {};
							var name= $('input[name="name"]', this).val();
							if (name) p.name= name;
							var ratio= $('input[name="ratio"]', this).val();
							if (ratio) p.ratio= ratio;
							var color= $('select[color_select]', this).val();
							if (color) p.color= color;
							if ($.isEmptyObject(p)) p.empty= 1;
							data.out.push(p);
						});
						break;
					}
					case 103:
					{
						data.out= [];
						$('table[name="out"] tr[index]',fm).each(function(i, v){
							var p= {};
							var name= $('input[name="name"]', this).val();
							if (name) p.name= name;
							if ($.isEmptyObject(p)) p.empty= 1;
							data.out.push(p);
						});
						data.in= data.out;
						break;
					}
					case 104:
					{
						var attenuation= $('input[name="attenuation"]', fm).val();
						data= {in: [{empty: 1}], out: [{empty: 1}], attenuation: attenuation};
						break;
					}
					case 201:
					{
						data.port= [];
						$('table[name="port"] tr[index]',fm).each(function(i, v){
							var p= {};
							var name= $('input[name="name"]', this).val();
							if (name) p.name= name;
							if ($.isEmptyObject(p)) p.empty= 1;
							data.port.push(p);
						});
						break;
					}
				}
				//
				// формируем данные, описывающие элемент
				var params= {
					element_type: {
						id: fm.find('[name="element_type[id]"]').val(),
						element_type_group_id: fm.find('[name="element_type[element_type_group_id]"]').val(),
						name: fm.find('[name="element_type[name]"]').val(),
						comment: fm.find('[name="element_type[comment]"]').val(),
						label: fm.find('[name="element_type[label]"]').val(),
						element_class_id: element_class_id,
						data: data
					}
				};
				//
				var result= $.exec({'method': 'bl_fiber.element_type.element_type_edit_page.set', params: params }).data;
				//
				if (result.errno == 0)
				{
					var title= result.element_type.name + ' <i>' + result.element_type.comment + '</i>';
					//
					if (element_type_id == 0)
					{// новый 
						var node= {
							'data':{'element_type_id': result.element_type.id}, 
							'title': title, 
							'folder': false, 
							'key': 'element_type_id-' + result.element_type.id
						};
						// проверяем не изменилась ли группа
						if (result.element_type.element_type_group_id != element_type.element_type_group_id)
							active_node= result.element_type.element_type_group_id==0 
								?tree.getNodeByKey('root-0')
								:tree.getNodeByKey('element_type_group_id-' + result.element_type.element_type_group_id); // ищем группу
						//
						active_node= active_node.addNode(node, 'child');
						active_node.getParent().sortChildren(fancytree_sort); // сортируем
						active_node.setActive();
					}
					else
					{
						// проверяем не изменилась ли группа
						if (active_node.getParent().data.element_type_group_id != result.element_type.element_type_group_id)
						{// перемещаем группу
							var new_parent= tree.getNodeByKey(
								(result.element_type.element_type_group_id-0?'element_type_group_id-':'root-') + result.element_type.element_type_group_id); // ищем группу
							active_node.moveTo(new_parent, 'child'); // перемещаем тип заявки
							new_parent.sortChildren(fancytree_sort); // сортируем
							new_parent.setExpanded(); // раскрываем группу
						}
						active_node.setTitle(title); // обновляем название элемента в дереве
						active_node.getParent().sortChildren(fancytree_sort); // сортируем
						fm.find('[name="label_element_type_name"]').html(result.element_type.name); // обновляем название тарифа в заголовке формы
					}
				}
			});
			//
			// обработчик нажатия кнопки "Удалить" для элемента
			fm.find('[name="btn_delete"]').click( function() {
				$.confirm($(this).attr('confirm'), function() {
					var res= $.exec({'method':'bl_fiber.element_type.element_type_edit_page.del', 'form':fm}).data;
					if (res.errno == 0)
					{ // удаляем элемент из дерева
						var active_node = tree.getActiveNode();
						active_node.remove();
						edit_page_container.html(''); // очищаем форму
					}
				});
			});
			//
			// обработчик нажатия кнопки "Добавить копию"
			fm.find('[name="btn_copy"]').click( function() {
				var name= fm.find('[name="element_type[name]"]').val() + $(this).attr('copy_suffix');
				var id= fm.find('[name="element_type[id]"]').val()-0;
				if (id)
				{
					$.confirm($(this).attr('confirm'), function() {
						var params= {'element_type': {'id': id, 'name': name}};
						var result= $.exec({'method':'bl_fiber.element_type.element_type_edit_page.copy', 'params': params}).data;
						if (result.errno == 0)
						{
							var title= result.element_type.name + ' <i>' + result.element_type.comment + '</i>';
							var node= {
								'data':{'element_type_id': result.element_type.id}, 
								'title': title, 
								'folder': false, 
								'key': 'element_type_id-' + result.element_type.id
							};
							//
							active_node= result.element_type.element_type_group_id==0 
								?tree.getNodeByKey('root-0')
								:tree.getNodeByKey('element_type_group_id-' + result.element_type.element_type_group_id); // ищем группу
							active_node= active_node.addNode(node, 'child');
							active_node.getParent().sortChildren(fancytree_sort); // сортируем
							active_node.setActive();
						}
					});
				}
			});
			//
			// обработичик выбора класса элемента
			fm.find('select[name="element_type[element_class_id]"]').bind('change', function(){
				var ec_id= $(this).val();
				//
				show_element_type(element_type_id, ec_id);
				//
			});
			//
			// обработчик добавления оптического вывода
			wnd.find('[name="add_out"]').bind('click', function(){
				var tab= $(this).closest('table');
				var clone= $('tr[index]:first', tab).clone(true).appendTo(tab);
				$('select[color_select] option:selected',clone).removeAttr('selected');
				$('select[color_select]',clone).val('');
				$('select[color_select]',clone).change();
				//
				// обновляем номера выводов
				update_element_numbers(tab);
			});
			//
			// обработичик выбора цвета оптического вывода
			wnd.find('select[color_select]').bind('change', function(){
				var fc= $('option:selected', this).attr('fcolor');
				if (fc != '') {
					$(this).css('background-color', fc);
				}
				//
				$('option[value="' + this.value + '"]', this)
				.attr('selected', true).siblings()
				.removeAttr('selected');
			}).change();
			//
			// обработчик удаления оптического волокна
			wnd.find('[name="remove_fiber"]').bind('click', function(){
				var tab= $(this).closest('table');
				if ($('tr[index]', tab).length > 1)
				{
					$(this).closest('tr[index]').remove();
					//
					// обновляем номера волокон
					update_element_numbers(tab);
				}
			});

			//
			//
		}




		//
		// инициируем дерево
		wnd.find('[name="tree"]').fancytree(
			{
				extensions: ['filter'],
				quicksearch: true,
				filter: {
					autoApply: true,
					autoExpand: true,
					mode: "hide"
				},
				minExpandLevel: 2, // 1: root node is not collapsible
				clickFolderMode: 4, // 1:activate, 2:expand, 3:activate and expand, 4:activate (dblclick expands)
				toggleEffect: false,
				activate: function(event, data) {
					var node = data.node;
					if (node.data.element_type_group_id !== undefined && node.key != 'root-0') 
						show_element_type_group(node.data.element_type_group_id);
					else if (node.data.element_type_id !== undefined)
						show_element_type(node.data.element_type_id);
					else
						wnd.find('[name="edit_page_container"]').html('');  // очищаем форму
					splitter.refresh();
				},
				// пересчитываем высоту разделителя при разворачивании/сворачивании узлов
				expand: function(event, data) {
					splitter.refresh();
				},
				collapse: function(event, data) {
					tree.options.expand();
				}//
			}
		);
		tree = wnd.find('[name="tree"]').fancytree("getTree");
		tree.getNodeByKey('root-0').sortChildren(fancytree_sort);
		tree.options.expand();
		//
		// поиск адреса по части названия
		wnd.find('[name="search"]').keyup(function(e){
			if ($(this).val() == '')
				tree.clearFilter();
			else
				tree.filterNodes($(this).val(), {
		          autoExpand: true,
        		  leavesOnly: false
				});
		}).focus();
		//
		// сброс строки поиска
		wnd.find('[name="reset_search"]').click(function(){
			wnd.find('[name="search"]').val('');
			tree.clearFilter();
		});
		//
		// обработчик меню "Добавить группу"
		wnd.find('[name="add_element_type_group"]').click(function(){
			show_element_type_group(0);
		});
		//
		// обработчик меню "Добавить элемент"
		wnd.find('[name="add_element_type"]').click(function(){
			show_element_type(0);
		});

		//
		// пересчитываем позицию разделителя при hide -> show текущего окна или всей секции
		wnd.on('show', function() { $(window).trigger('resize.splitter'); });
		//
		// WM обработчик
		wnd.bind('WM_HANDLER', function(event, params){
			switch (params.msg_id)
			{
				case 'WM_NOTIFY_CHILD_CLOSE':
				{
					switch (params.wnd_id)
					{
						case 'add_element_type_task':
						{
							var active_node= tree.getActiveNode();
							if (active_node.data.element_type_id !== undefined) show_element_type(active_node.data.element_type_id);
							break;
						}
					}
				}
			}
		});
		//
		//
	};

}(jQuery);
