//
// редактирование кабельной муфты (вводы кабеля)
//

+function ($) {
	
'use strict';

// классы узлов (тип узла / 100)
const NC_JOIN=			1; // кабельная муфта / узел
const NC_MARGIN=      	2; // запас кабеля (кольцо)
const NC_SUPPORT=     	3; // опоры
const NC_END=         	4; // конечная точка линии связи (абонент,МКД,итд)
	
$.ctl.node_box_binds= function()
{
	var wnd= $(this);
	var params= wnd.data('params');
	if (params.map == undefined) return;
	var map= params.map;
	//
	// console.log("node_box_binds");
	map.binds= {
	m: map,
	//
	// отобразить входы/выходы всех кабелей в муфте
	// входные данные (this.data.line):
	/*
		{
			data: {
				module: [
					{
						"color": "red",
						"fiber": [
							{"color": "red"},
							{"color": "yellow"},
							{"color": "green"},
							{"color": "blue"}
						]
					},
					{
						"color": "yellow",
						"fiber": [
							{"color": "red", "mark": 1},
							{"color": "yellow", "mark": 1},
							{"color": "green", "mark": 1},
							{"color": "blue", "mark": 1}
						]
					}
				]
			},
			bind: {
				data: {
					position: {
						"side": "L/R/T/B",
						"offset": "123"
					}
				}
			}
		}
	*/
	draw: function() {
		//
		function compare( a, b ) {
		  if ( a.offset < b.offset ) return -1;
		  if ( a.offset > b.offset ) return 1;
		  return 0;
		}
		//
		var self= this;
		var m= this.m;
		var lines= m.data.line;
		var node= m.data.node;
		var step= m.options.grid_step;
		//var parent= m.parent;
		var svg= m.svg;
		//
		// вычисляем координаты размещения вводов кабеля
		var side= {L: [], R: [], T: [], B: []};
		$.each(lines, function(i, d){
			if (d.bind.data == undefined || d.bind.data.position == undefined || d.bind.data.position.side == undefined) return;
			//
			var pos= d.bind.data.position;
			// вычисляем размер ввода кабеля на схеме
			var n= 0;
			$.each(d.data.module, function(i, mod){ n+= mod.fiber.length; });
			//
			side[pos.side].push({offset: pos.offset-0, size: n*step});
		});
		// сортируем
		$.each(side, function(j, d) {d.sort(compare);});
		// рассчитываем координаты вводов кабеля
		$.each(lines, function(j, d) {
			if (d.bind.data == undefined || d.bind.data.position == undefined)
			{// размещение точки ввода кабеля НЕ задано -> вычисляем его автоматически
				// вычисляем размер ввода кабеля на схеме
				var n= 0;
				$.each(d.data.module, function(i, mod){ n+= mod.fiber.length; });
				// ищем первое свободное "окно" достаточное для размещения ввода кабеля
				var size= n*step;
				//
				// ищем место для ввода кабеля для левой и правой сторон. Выбираем место "повыше"
				var pos_result= {side: undefined, offset: undefined};
				for (const s_index of ['L', 'R'])
				{
					var pos= {side: s_index, offset: undefined, size: size};
					var s= side[s_index];
					for (var i= 0; i < s.length; i++)
					{
						if (s[i].offset - (i?(s[i-1].offset + s[i-1].size):0) >= (size + 4*step))
						{// нашли подходящее окно
							pos.offset= (i?(s[i-1].offset + s[i-1].size):0) + 2*step;
							pos.index= i;
						}
					}
					//
					if (pos.offset == undefined) {// "окно" не нашли -> размещаем в конце
						pos.offset= 2*step;
						pos.index= 0;
						if (s.length > 0) {
							var p= s[s.length - 1];
							pos.offset= p.offset + p.size + 2*step;
							pos.index= s.length;
						}
					}
					//
					if (pos_result.offset == undefined || pos_result.offset > pos.offset) pos_result= pos;
				}
				// сохраняем результат
				d.bind.data.position= pos_result;
				d.bind.changed= true;
				side[pos_result.side].splice(pos_result.index, 0, pos_result);
				//
				// console.log(pos_result);
			}
		});
		//
		// вычисляем размещение и размер внутренней области муфты
		//
		// рассчитываем минимальные значения отступов
		var work_area_offset= $.extend({}, m.options.work_area.min_offset);
		//
		$.each(lines, function(j, d) {
			if (d.bind.data != undefined && d.bind.data.position != undefined)
			{
				var size= 9*step;
				if (d.data.module != undefined && d.data.module.length > 1) {size+= step*2;}
				var text_width= 3*step;
				//
				var num= undefined;
				if (d.bind.end_node != undefined) num= d.bind.end_node.node_num;
				var name= undefined;
				if (d.bind.end_node != undefined) name= d.bind.end_node.node_name;
				//
				if (num) {
					var w= self.get_text_width(num);
					if (w > text_width) text_width= (w/step | 0)*step + step;
					//
					// console.log('num: ' + num + ', width: ' + w + ', text_width: ' + text_width);
				}
				if (name)
				switch (d.bind.data.position.side) {
					case 'L':
					case 'R': {
						var w= self.get_text_width(name);
						if (w > text_width) text_width= (w/step | 0)*step + step;
						//
						// console.log('name: ' + name + ', width: ' + w + ', text_width: ' + text_width);
						break; 
					}
				}
				size+= text_width;
				//
				switch (d.bind.data.position.side) {
					case 'L': { if (work_area_offset.left < size) work_area_offset.left= size; break; }
					case 'R': { if (work_area_offset.right < size) work_area_offset.right= size; break; }
					case 'T': { if (work_area_offset.top < size) work_area_offset.top= size; break;	}
					case 'B': { if (work_area_offset.bottom < size) work_area_offset.bottom= size; break; }
				}
			}
			//
		});
		//
		var work_area_size= $.extend({}, m.options.work_area.default_size);
		if (node.data.work_area != undefined && node.data.work_area.size != undefined)
			work_area_size= node.data.work_area.size;
		
		// проверяем: умещаются ли вводы кабелей в текущие размеры рабочей области (увеличиваем рабочую область в случае необходимости)
		$.each(side, function(j, s) {
			if (s.length == 0) return;
			//
			var n= 0;
			if (j == 'T' || j == 'B') {n= 0;}
			if (j == 'L' || j == 'R') {n= 1;}
			var p= s[s.length - 1];
			var ps= p.offset + p.size + 2*step;
			if (ps > work_area_size[n]) work_area_size[n]= ps;
		});
		// корректируем размер рабочей области в соответствии с шагом сетки
		work_area_size= m.get_grid_point(work_area_size);
		// console.log('work_area_size');
		// console.log(work_area_size);
		// проверяем: умещается ли рабочая область (+рамка) на SVG (корректируем размер SVG в случае необходимости)
		var frame_size= m.options.svg.frame_size();
		var svg_width= frame_size[0];
		var svg_height= frame_size[1];
		if (work_area_size[0] + work_area_offset.left + work_area_offset.right > svg_width) {
			svg_width= work_area_size[0] + work_area_offset.left + work_area_offset.right;
		}
		else {
			var w= (svg_width - work_area_size[0])/2;
			if (w >= work_area_offset.left && w >= work_area_offset.right) {
				work_area_offset.left= work_area_offset.right= w;
			}
		}
		//
		if (work_area_size[1] + work_area_offset.top + work_area_offset.bottom > svg_height) {
			svg_height= work_area_size[1] + work_area_offset.top + work_area_offset.bottom - 5;
		}
		else {
			var h= (svg_height - work_area_size[1])/2;
			if (h >= work_area_offset.top && h >= work_area_offset.bottom) {
				work_area_offset.top= work_area_offset.bottom= h;
			}
		}
		// корректируем смещение рабочей области в соответствии с шагом сетки
		//work_area_offset= m.get_grid_point(work_area_offset);
		var p= [work_area_offset.left, work_area_offset.top];
		p= m.get_grid_point(p);
		work_area_offset.left= p[0];
		work_area_offset.top= p[1];
		//
		// console.log('work_area_offset');
		// console.log(work_area_offset);
		// проверяем минимальные размеры рабочей области
		if (work_area_size[0] < m.options.work_area.min_size[0]) work_area_size[0]= m.options.work_area.min_size[0];
		if (work_area_size[1] < m.options.work_area.min_size[1]) work_area_size[1]= m.options.work_area.min_size[1];
		//
		m.options.work_area.offset= work_area_offset;
		m.options.work_area.size= work_area_size;
		m.options.work_area.min= [work_area_offset.left, work_area_offset.top];
		m.options.work_area.max= [work_area_offset.left + work_area_size[0], work_area_offset.top + work_area_size[1]];
		// сохраняем размер рабочей области
		if (node.data.work_area == undefined) node.data.work_area= {};
		node.data.work_area.size= work_area_size;
		//
		
		// корректируем размер SVG
		svg.attr('viewBox', '0 0 ' + svg_width + ' ' + svg_height);
		svg.attr('width', svg_width*m.options.svg.scale + 'px');
		svg.attr('height', svg_height*m.options.svg.scale + 'px');
		//
		svg.selectAll('g.work_area').remove();
		// добавляем рабочую область
		var work_area= svg.selectAll('g.work_area').data([m.options.work_area])
			.enter()
			.append('g')
			.classed('work_area', true);
		work_area // рисуем прямоугольник на весь размер SVG, вырезаем рабочую область
			.append('path')
			.classed('frame', true)
			.attr('d', function(d){return 'M0 0 h'+svg_width+' v'+svg_height+' h-'+svg_width+'z'+
				' M'+work_area_offset.left+' '+work_area_offset.top+' v'+work_area_size[1]+' h'+work_area_size[0]+' v-'+work_area_size[1]+'z';});
		work_area // рисуем рамку вокруг рабочей области
			.append('rect')
			.classed('frame', true)
			.attr('x', function(d){return d.offset.left;})
			.attr('y', function(d){return d.offset.top;})
			.attr('width', function(d){return d.size[0];})
			.attr('height', function(d){return d.size[1];});
		 // добавляем скрытую рамку для изменения размеров рабочей области
		var d= m.options.work_area;
		var p= [/*[[d.offset.left, d.offset.top], [d.offset.left+d.size[0], d.offset.top], 'top'],*/
				[[d.offset.left, d.offset.top+d.size[1]],[d.offset.left+d.size[0], d.offset.top+d.size[1]], 'bottom'],
				/*[[d.offset.left, d.offset.top],[d.offset.left, d.offset.top+d.size[1]], 'left'],*/
				[[d.offset.left+d.size[0], d.offset.top],[d.offset.left+d.size[0], d.offset.top+d.size[1]], 'right']];
		$.each(p, function(i, v){
			work_area
				.append('line')
				.classed('resize', true)
				.attr('resize', function(d){return v[2];})
				.attr('x1', v[0][0])
				.attr('y1', v[0][1])
				.attr('x2', v[1][0])
				.attr('y2', v[1][1])
				.on('mousedown', function(d, i){
					if (m.mode == 'M_VIEW' && d3.event.button === 0)
					{// выбираем перемещаемый элемент
						// console.log('resize mousedown');
						self.resize_start_handler(this);
					}
				});
		});
		//
		// отображаем кабельные вводы на схеме
		//
		svg.selectAll('g.bind').remove(); // перерисовываем все элементы
		//
		var binds= svg.selectAll('g.bind').data(m.data.line)
			.enter()
			.append('g')
			.classed('bind', true)
			.attr('name', function(d){return d.bind.id;});
		var binds_data= binds.selectAll('g.bind')
			.data(function(d) {
				//
				var data= [];
				if (d.data.module == undefined) return data;
				//
				var opt= m.options.binds;
				//
				var n= 0;
				$.each(d.data.module, function(i, mod){ n+= mod.fiber.length; });
				var width= (8 + (d.data.module.length > 1?2:0)) * step;
				var height= n * step;
				var name= undefined;
				var descr= undefined;
				var node_type_id= undefined;
				var end_node_id= undefined;
				//
				if (d.bind.end_node != undefined) {
					//
					node_type_id= d.bind.end_node.node_type_id;
					end_node_id= d.bind.end_node.node_id;
					//
					var node_class= (node_type_id / 100) | 0;
					switch (node_class) {
						case NC_JOIN: {
							name= d.bind.end_node.node_num;
							descr= d.bind.end_node.node_name;
							break;
						}
						default: {
							switch (d.bind.data.position.side) {
								case 'L':
								case 'R': {
									name= d.bind.end_node.node_name;
									break;
								}
								case 'T':
								case 'B': {
									descr= d.bind.end_node.node_name;
									break;
								}
							}
						}
					}
				}
				//
				var bind= { x: 0, y: 0, width: 0, height: 0,
						   		end_node: {
									node_id: end_node_id, node_type_id: node_type_id, node_class: node_class,
									name: {
										x: 0, y: 0, anchor: undefined, rotation: undefined, 
										text: name
									},
									arrow: {
										x: 0, y: 0, anchor: undefined, rotation: undefined, 
										text: ''
									},
									descr: {
										x: 0, y: 0, anchor: undefined, rotation: undefined, 
										text: descr
									}
								}
						  };
				//
				var name_size= opt.end_node_font_size;
				if (!bind.end_node.name.text) name_size= 0;
				switch (d.bind.data.position.side)
				{
					case 'L': {
						bind.x= work_area_offset.left - width + step/2;
						bind.y= work_area_offset.top + parseInt(d.bind.data.position.offset); 
						bind.width= width;
						bind.height= height;
						bind.end_node.name.x= bind.x - step;
						bind.end_node.name.y= bind.y + step - 4;
						bind.end_node.name.anchor= 'end';
						bind.end_node.arrow.x= bind.end_node.name.x;
						bind.end_node.arrow.y= bind.end_node.name.y + name_size + 6;
						bind.end_node.arrow.anchor= bind.end_node.name.anchor;
						bind.end_node.arrow.text= '🠔';
						bind.end_node.descr.x= bind.end_node.name.x;
						bind.end_node.descr.y= bind.end_node.name.y + name_size + opt.end_node_font_size;
						bind.end_node.descr.anchor= bind.end_node.name.anchor;
						break;
					}
					case 'R': {
						bind.x= work_area_offset.left + work_area_size[0] - step/2;
						bind.y= work_area_offset.top + parseInt(d.bind.data.position.offset); 
						bind.width= width;
						bind.height= height;
						bind.end_node.name.x= bind.x + bind.width + step;
						bind.end_node.name.y= bind.y + step - 4;
						bind.end_node.name.anchor= 'start';
						bind.end_node.arrow.x= bind.end_node.name.x;
						bind.end_node.arrow.y= bind.end_node.name.y + name_size + 6;
						bind.end_node.arrow.anchor= bind.end_node.name.anchor;
						bind.end_node.arrow.text= '🠖';
						bind.end_node.descr.x= bind.end_node.name.x;
						bind.end_node.descr.y= bind.end_node.name.y + name_size + opt.end_node_font_size;
						bind.end_node.descr.anchor= bind.end_node.name.anchor;
						break;
					}
					case 'T': {
						bind.x= work_area_offset.left + parseInt(d.bind.data.position.offset);
						bind.y= work_area_offset.top - width + step/2;
						bind.width= height;
						bind.height= width;
						bind.end_node.name.x= bind.x + step - 4;
						bind.end_node.name.y= bind.y - step - 4;
						bind.end_node.name.anchor= 'start';
						bind.end_node.name.rotation= -90;
						bind.end_node.arrow.x= bind.end_node.name.x + name_size + 6;
						bind.end_node.arrow.y= bind.end_node.name.y + 4;
						bind.end_node.arrow.anchor= bind.end_node.name.anchor;
						bind.end_node.arrow.rotation= bind.end_node.name.rotation;
						bind.end_node.arrow.text= '🠖';
						bind.end_node.descr.x= bind.end_node.name.x + name_size + opt.end_node_font_size - 8;
						bind.end_node.descr.y= bind.end_node.name.y;
						bind.end_node.descr.anchor= 'start';
						break;
					}
					case 'B': {
						bind.x= work_area_offset.left-0 + parseInt(d.bind.data.position.offset);
						bind.y= work_area_offset.top + work_area_size[1] - step/2;
						bind.width= height;
						bind.height= width;
						bind.end_node.name.x= bind.x + step - 4;
						bind.end_node.name.y= bind.y + bind.height + step;
						bind.end_node.name.anchor= 'end';
						bind.end_node.name.rotation= -90;
						bind.end_node.arrow.x= bind.end_node.name.x + name_size + 6;
						bind.end_node.arrow.y= bind.end_node.name.y;
						bind.end_node.arrow.anchor= bind.end_node.name.anchor;
						bind.end_node.arrow.rotation= bind.end_node.name.rotation;
						bind.end_node.arrow.text= '🠔';
						bind.end_node.descr.x= bind.end_node.name.x + name_size + opt.end_node_font_size - 8;
						bind.end_node.descr.y= bind.end_node.name.y + opt.end_node_font_size;
						bind.end_node.descr.anchor= 'start';
						break;
					}
				};
				//
				d.bind.rect= { x: bind.x, y: bind.y, width: bind.width, height: bind.height};
				data.push(bind);
				//
				return data;
			})
			.enter();
		binds_data
			.append('rect')
			.classed('bind', true)
			.attr('x', function(d){return d.x;})
			.attr('y', function(d){return d.y;})
			.attr('width', function(d){return d.width;})
			.attr('height', function(d){return d.height;})
			.on('click', function(d){
				d3.event.stopPropagation();
				//
				// console.log('bind click');
				self.click_handler(this);
			})
			.on('mousedown', function(d, i){
				if (m.mode == 'M_VIEW' && d3.event.button === 0)
				{// переключаемся в режим перемещения ввода кабеля
					// console.log('bind mousedown');
					self.move_start_handler(this);
				}
			});
		var end_node= binds_data
			.append('g')
			.classed('end_node', true);
		
		var end_node_name= end_node
			.append('text')
			.classed('name', true)
			.attr('x', 0)
			.attr('y', 0)
			.attr('text-anchor', function(d){return d.end_node.name.anchor;})
			.attr('transform', function(d){
				var transform= 'translate('+d.end_node.name.x+', '+d.end_node.name.y+')';
				if (d.end_node.name.rotation) transform+= ' rotate('+d.end_node.name.rotation+')';
				return transform;
			})
			.text(function(d){return (d.end_node.name.text==undefined)?'':d.end_node.name.text;});
		var end_node_arrow= end_node
			.append('text')
			.classed('arrow', true)
			.attr('x', 0)
			.attr('y', 0)
			.attr('text-anchor', function(d){return d.end_node.arrow.anchor;})
			.attr('transform', function(d){
				var transform= 'translate('+d.end_node.arrow.x+', '+d.end_node.arrow.y+')';
				if (d.end_node.arrow.rotation) transform+= ' rotate('+d.end_node.arrow.rotation+')';
				return transform;
			})
			.text(function(d){return d.end_node.arrow.text;});
		var end_node_descr= end_node
			.append('text')
			.classed('descr', true)
			.attr('x', 0)
			.attr('y', 0)
			.attr('text-anchor', function(d){return d.end_node.descr.anchor;})
			.attr('transform', function(d){
				var transform= 'translate('+d.end_node.descr.x+', '+d.end_node.descr.y+')';
				if (d.end_node.descr.rotation) transform+= ' rotate('+d.end_node.descr.rotation+')';
				return transform;
			})
			.text(function(d){return (d.end_node.descr.text==undefined)?'':d.end_node.descr.text;});
		//
		end_node.on('click', function(e){
				//
				// открываем новое окно, загружаем в него данные
				// режим открытия окна зависит от типа узла
				//
				// console.log('open wnd ... node_id: ' + e.end_node.node_id + ', node_type_id: ' + e.end_node.node_type_id);
				if (e.end_node.node_id)
				{
					//
					// получаем 'node' по e.end_node.node_id
					
					//
					var node_class= (e.end_node.node_type_id / 100) | 0;
					switch (node_class) {
						case NC_JOIN: {
							//
							var maximize= undefined;
							if (wnd.find('[name="btn_restore"]').css('display') != 'none') maximize= true;
							params.maximize= maximize;
							var fn= function() {
								wnd.wm('reload', {
									params: {'wnd_id': 'node_edit', 'node': undefined, 'maximize': maximize},
									content: $.exec({'method': 'bl_fiber.node.node_edit_form.get', target: null,
									'params': {'node': {'id': e.end_node.node_id}}})
								});
							}

							var btn_close= wnd.find('input[name="btn_close"]');
							if (btn_close.length && map.changed) {
								var buttons= JSON.parse(btn_close.attr('buttons'));
								//
								$.confirm(btn_close.attr('confirm'), function() {
										map.save();
										fn();
									},
									buttons,
									fn
								);
							} else fn();
							break;
						}
						default:
						{
							wnd.wm('open', {
								params: {'wnd_id': 'node_edit', 'node': undefined},
								content: $.exec({'method': 'bl_fiber.node.node_edit_form.get', target: null,
								'params': {'node': {'id': e.end_node.node_id}}})
							});
						}
					};
				}
		});
		//
		// добавляем модули
		//
		var modules= binds.selectAll('g.bind')
			.data(function(d) {
				var data= [];
				if (d.data.module == undefined) return data;
				//
				var opt= m.options.binds;
				if (d.data.module.length > 1) {
					// формируем массив модулей
					var offset= 0;
					$.each(d.data.module, function(i, mod){
						var color= undefined;
						var color_name= undefined;
						if (mod.color != undefined && mod.color != '') {
							var c= m.data.settings.fiber_color[mod.color];
							if (c != undefined)	{ color= c.color; color_name= c.name; }
							else {color_name= '('+mod.color+')';} // цвет не найден
						}
						//
						var module= { x: 0, y: 0, width: 0, height: 0, color: color,  
									 	text: {
											x: 0, y: 0, index: i+1, color_name: color_name, rotation: undefined, dy: opt.color_name_font_size+1
										}
									};
						var module_size= mod.fiber.length * step;
						switch (d.bind.data.position.side) {
							case 'L': {
								module.x= d.bind.rect.x + d.bind.rect.width - (3+opt.color_name_width)*step;
								module.y= d.bind.rect.y + offset;
								module.width= 2*step;
								module.height= module_size;
								module.text.x= module.x + step - 2;
								module.text.y= module.y + module.height/2;
								module.text.rotation= -90;
								break;
							}
							case 'R': {
								module.x= d.bind.rect.x + (1+opt.color_name_width)*step;
								module.y= d.bind.rect.y + offset;
								module.width= 2*step;
								module.height= module_size;
								module.text.x= module.x + step - 2;
								module.text.y= module.y + module.height/2;
								module.text.rotation= -90;
								break;
							}
							case 'T': {
								module.x= d.bind.rect.x + offset;
								module.y= d.bind.rect.y + d.bind.rect.height - (3+opt.color_name_width)*step;
								module.width= module_size;
								module.height= 2*step;
								module.text.x= module.x + module.width/2;
								module.text.y= module.y + step - 2;
								break;
							}
							case 'B': {
								module.x= d.bind.rect.x + offset;
								module.y= d.bind.rect.y + (1+opt.color_name_width)*step;
								module.width= module_size;
								module.height= 2*step;
								module.text.x= module.x + module.width/2;
								module.text.y= module.y + step - 2;
								break;
							}
						};
						offset+= module_size;
						//
						data.push(module);
					});
				}
				//
				return data;
			})
			.enter()
			.append('g')
			.classed('module', true);
		modules
			.append('rect')
			.classed('module', true)
			.attr('x', function(d){return d.x;})
			.attr('y', function(d){return d.y;})
			.attr('width', function(d){return d.width;})
			.attr('height', function(d){return d.height})
			.attr('fill', function(d){return d.color==undefined?'#ffffff':d.color;});
		var module_text= modules
			.append('text')
			.classed('color_name', true)
			.attr('x', 0)
			.attr('y', 0)
			.attr('text-anchor', 'middle')
			.attr('transform', function(d){
				var transform= 'translate('+d.text.x+', '+d.text.y+')';
				if (d.text.rotation) transform+= ' rotate('+d.text.rotation+')';
				return transform;
			});
		module_text
			.append('tspan')
			.text(function(d){return d.text.index;});
		module_text
			.append('tspan')
			.attr('x', 0)
			.attr('y', 0)
			.attr('dy', function(d){return d.text.dy;})
			.text(function(d){return d.text.color_name;});
				
		//
		// добавляем волокна
		//
		var fibers= binds.selectAll('g.bind')
			.data(function(d) {
				var data= [];
				var opt= m.options.binds;
				var index= 0;
				var name_offset= (step - opt.color_name_font_size)/2 + 2;
				$.each(d.data.module, function(i, mod){
					$.each(mod.fiber, function(j, f){
						var color= undefined;
						var color_name= undefined;
						if (f.color != undefined && f.color != '') {
							var c= m.data.settings.fiber_color[f.color];
							if (c != undefined)	{color= c.color; color_name= '('+c.name+')';}
							else {color_name= '('+f.color+')';} // цвет не найден
						}
						//
						var fiber= { x: 0, y: 0, width: 0, height: 0, name: '', fiber_index: index+1, bind_id: d.bind.id,
									color: {x: 0, y: 0, width: step, height: step, color: color},
								    color_name: {x: 0, y: 0, anchor: undefined, rotation: undefined}
								   	};
						if (d.bind.dynamic_data != undefined && d.bind.dynamic_data[index+1] != undefined) {
							var dd= d.bind.dynamic_data[index+1];
							//
							if (dd.active_element != undefined) {
								fiber.active_element= $.extend({}, dd.active_element);
							}
							//
							if (dd.fiber_info != undefined) {
								fiber.info= {
									remote: $.extend({}, dd.fiber_info)
								};
							}
							//
							if (dd.error != undefined) {
								fiber.error= $.extend({}, dd.error);
							}
						}
						if (d.bind.data.fiber != undefined && d.bind.data.fiber[index+1] != undefined) {
							if (fiber.info == undefined) fiber.info= {};
							fiber.info.local= $.extend({}, d.bind.data.fiber[index+1]);
						}
						//
						switch (d.bind.data.position.side) {
							case 'L': {
								fiber.x= d.bind.rect.x + d.bind.rect.width - (1+opt.color_name_width)*step;
								fiber.y= d.bind.rect.y + index*step;
								fiber.width= opt.color_name_width*step;
								fiber.height= step;
								fiber.color.x= fiber.x + fiber.width;
								fiber.color.y= fiber.y;
								fiber.color_name.x= d.bind.rect.x + d.bind.rect.width - step - name_offset;
								fiber.color_name.y= d.bind.rect.y + index*step + step - name_offset;
								fiber.color_name.anchor= 'end';
								fiber.name= (color_name!=undefined?color_name:'') + ' ' + (index+1);
								var icon_offset= fiber.x + 4;
								if (fiber.error != undefined) {
									fiber.error.x= icon_offset;
									fiber.error.y= fiber.y + step - 4;
									fiber.error.text= '⚠';
									fiber.error.anchor= 'start';
									icon_offset+= 18;
								}
								if (fiber.info != undefined) {
									fiber.info.x= icon_offset;
									fiber.info.y= fiber.y + step - 4;
									fiber.info.text= 'ｉ';
									fiber.info.anchor= 'start';
									icon_offset+= 18;
								}
								if (fiber.active_element != undefined) {
									fiber.active_element.x= icon_offset;
									fiber.active_element.y= fiber.y + step - 4;
									fiber.active_element.text= '🡆';
									fiber.active_element.anchor= 'start';
								}
								break;
							}
							case 'R': {
								fiber.x= d.bind.rect.x + step;
								fiber.y= d.bind.rect.y + index*step;
								fiber.width= opt.color_name_width*step;
								fiber.height= step;
								fiber.color.x= fiber.x - step;
								fiber.color.y= fiber.y;
								fiber.color_name.x= d.bind.rect.x + step + name_offset;
								fiber.color_name.y= d.bind.rect.y + index*step + step - name_offset;
								fiber.color_name.anchor= 'start';
								fiber.name= (index+1) + ' ' + (color_name!=undefined?color_name:'');
								var icon_offset= fiber.x + fiber.width - 4;
								if (fiber.error != undefined) {
									fiber.error.x= icon_offset;
									fiber.error.y= fiber.y + step - 4;
									fiber.error.text= '⚠';
									fiber.error.anchor= 'end';
									icon_offset-= 18;
								}
								if (fiber.info != undefined) {
									fiber.info.x= icon_offset;
									fiber.info.y= fiber.y + step - 4;
									fiber.info.text= 'ｉ';
									fiber.info.anchor= 'end';
									icon_offset-= 18;
								}
								if (fiber.active_element != undefined) {
									fiber.active_element.x= icon_offset;
									fiber.active_element.y= fiber.y + step - 4;
									fiber.active_element.text= '🡄';
									fiber.active_element.anchor= 'end';
								}
								break;
							}
							case 'T': {
								fiber.x= d.bind.rect.x + index*step;
								fiber.y= d.bind.rect.y + d.bind.rect.height - (1+opt.color_name_width)*step;
								fiber.width= step;
								fiber.height= opt.color_name_width*step;
								fiber.color.x= fiber.x;
								fiber.color.y= fiber.y + opt.color_name_width*step;
								fiber.color_name.x= d.bind.rect.x + index*step + step - name_offset;
								fiber.color_name.y= d.bind.rect.y + d.bind.rect.height - step - name_offset;
								fiber.color_name.anchor= 'start';
								fiber.color_name.rotation= '-90';
								fiber.name= (index+1) + ' ' + (color_name!=undefined?color_name:'');
								var icon_offset= 0;
								if (fiber.error != undefined) {
									fiber.error.x= fiber.x + step - 2;
									fiber.error.y= fiber.y + step - 2;
									fiber.error.text= '⚠';
									fiber.error.anchor= 'end';
									icon_offset= step + 4;
								}
								if (fiber.info != undefined) {
									fiber.info.x= fiber.x + step - 2;
									fiber.info.y= fiber.y + step - 2;
									fiber.info.text= 'ｉ';
									fiber.info.anchor= 'end';
									icon_offset= step + 4;
								}
								if (fiber.active_element != undefined) {
									fiber.active_element.x= fiber.x + step - 4;
									fiber.active_element.y= fiber.y + 2 + (icon_offset?icon_offset:2);
									fiber.active_element.text= '🡄';
									fiber.active_element.anchor= 'end';
									fiber.active_element.rotation= '-90';
								}
								break;
							}
							case 'B': {
								fiber.x= d.bind.rect.x + index*step;
								fiber.y= d.bind.rect.y + step;
								fiber.width= step;
								fiber.height= opt.color_name_width*step;
								fiber.color.x= fiber.x;
								fiber.color.y= d.bind.rect.y;
								fiber.color_name.x= d.bind.rect.x + index*step + step - name_offset;
								fiber.color_name.y= d.bind.rect.y + step + name_offset;
								fiber.color_name.anchor= 'end';
								fiber.color_name.rotation= '-90';
								fiber.name= (color_name!=undefined?color_name:'') + ' ' + (index+1);
								var icon_offset= fiber.y + fiber.height - 4;
								if (fiber.error != undefined) {
									fiber.error.x= fiber.x + step - 2;
									fiber.error.y= icon_offset;
									fiber.error.text= '⚠';
									fiber.error.anchor= 'end';
									icon_offset-= 18;
								}
								if (fiber.info != undefined) {
									fiber.info.x= fiber.x + step - 2;
									fiber.info.y= icon_offset;
									fiber.info.text= 'ｉ';
									fiber.info.anchor= 'end';
									icon_offset-= 18;
								}
								if (fiber.active_element != undefined) {
									fiber.active_element.x= fiber.x + step - 4;
									fiber.active_element.y= icon_offset;
									fiber.active_element.text= '🡆';
									fiber.active_element.anchor= 'start';
									fiber.active_element.rotation= '-90';
								}
								break;
							}
						};
						//
						fiber.side= d.bind.data.position.side;
						//
						// добавляем маркер для волокна (если требуется)
						if (f.mark) {
							fiber.mark= {
								cx: fiber.color.x + step / 2, cy: fiber.color.y + step / 2, r: opt.fiber_mark_radius
							};
						}
						//
						index++;
						data.push(fiber);
					});
				});
				//
				return data;
			})
			.enter()
			.append('g')
			.classed('fiber', true)
			.attr('index', function(d){return d.fiber_index;});
		fibers
			.append('rect')
			.classed('fiber', true)
			.attr('x', function(d){return d.x;})
			.attr('y', function(d){return d.y;})
			.attr('width', function(d){return d.width;})
			.attr('height', function(d){return d.height});
		fibers
			.append('rect')
			.classed('color', true)
			.attr('x', function(d){return d.color.x;})
			.attr('y', function(d){return d.color.y;})
			.attr('width', function(d){return d.color.width;})
			.attr('height', function(d){return d.color.height})
			.attr('fill', function(d){return d.color.color==undefined?'#dddddd':d.color.color;})
			.on('click', function(e){
				//
				d3.event.stopPropagation();
				//
				switch (m.mode){
					case 'M_NEW_LINK': {
						m.links.start_new_link(this); 
						break;
					}
					case 'M_DRAW_LINK': {
						m.links.finish_new_link(this);
						break;
					}
					case 'M_VIEW': {
						self.fiber_click_handler(this);
						break;
					}
				}
			});
		fibers
			.append('text')
			.classed('color_name', true)
			.attr('x', function(d){return d.color_name.rotation==undefined?d.color_name.x:0;})
			.attr('y', function(d){return d.color_name.rotation==undefined?d.color_name.y:0;})
			.attr('text-anchor', function(d){return d.color_name.anchor==undefined?'inherit':d.color_name.anchor;})
			.attr('transform', function(d){
				if (d.color_name.rotation==undefined) return '';
				return 'translate('+d.color_name.x+', '+d.color_name.y+') rotate('+d.color_name.rotation+')';
			})
			.text(function(d){return d.name;});
		fibers
			.filter(function(d) {return d.mark != undefined;})
			.append('circle')
			.classed('mark', true)
			.attr('cx', function(d){return d.mark.cx;})
			.attr('cy', function(d){return d.mark.cy;})
			.attr('r', function(d){return d.mark.r;});
		fibers
			.filter(function(d) {return d.active_element != undefined;})
			.append('text')
			.classed('active', true)
			.attr('x', function(d){return d.active_element.rotation==undefined?d.active_element.x:0;})
			.attr('y', function(d){return d.active_element.rotation==undefined?d.active_element.y:0;})
			.attr('text-anchor', function(d){return d.active_element.anchor;})
			.attr('transform', function(d){
				if (d.active_element.rotation==undefined) return '';
				return 'translate('+d.active_element.x+', '+d.active_element.y+') rotate('+d.active_element.rotation+')';
			})
			.text(function(d){return d.active_element.text;})
			.on("mouseover", function(e){
				//
				d3.event.stopPropagation();
				//
				// console.log('active: mouseover EVENT');
				// console.log(e);
				//
				self.show_tooltip(this);
			})
			.on("mouseout", function(e){
				//
				d3.event.stopPropagation();
				//
				// console.log('active: mouseout EVENT');
				//
				self.hide_tooltip(this);
			})
			.on('click', function(e){
				//
				d3.event.stopPropagation();
				//
				// console.log('active: click EVENT');
				//
				var el= d3.select(this);
				var data= el.data()[0];
				var node_id= undefined;
				if (data.active_element != undefined)
					node_id= data.active_element.node_id;
				//
				if (node_id && node_id != m.data.node.id)
					wnd.wm('open', {
						params: {'wnd_id': 'node_edit', 'node': undefined},
						content: $.exec({'method': 'bl_fiber.node.node_edit_form.get', target: null,
						'params': {'node': {'id': node_id}}})
					});
			});
		fibers
			.filter(function(d) {return d.info != undefined;})
			.append('text')
			.classed('info', true)
			.attr('x', function(d){return d.info.rotation==undefined?d.info.x:0;})
			.attr('y', function(d){return d.info.rotation==undefined?d.info.y:0;})
			.attr('text-anchor', function(d){return d.info.anchor;})
			.attr('transform', function(d){
				if (d.info.rotation==undefined) return '';
				return 'translate('+d.info.x+', '+d.info.y+') rotate('+d.info.rotation+')';
			})
			.text(function(d){return d.info.text;})
			.on("mouseover", function(e){
				//
				d3.event.stopPropagation();
				//
				// console.log('info: mouseover EVENT');
				// console.log(e);
				//
				self.show_tooltip(this);
			})
			.on("mouseout", function(e){
				//
				d3.event.stopPropagation();
				//
				// console.log('info: mouseout EVENT');
				//
				self.hide_tooltip(this);
			})
			.on('click', function(e){
				//
				d3.event.stopPropagation();
				//
				// console.log('info: click EVENT');
				//
				var el= d3.select(this);
				var data= el.data()[0];
				var node_id= undefined;
				if (data.info != undefined && data.info.remote != undefined) {
					node_id= data.info.remote.node_id;
					if (node_id && node_id != m.data.node.id)
						wnd.wm('open', {
							params: {'wnd_id': 'node_edit', 'node': undefined},
							content: $.exec({'method': 'bl_fiber.node.node_edit_form.get', target: null,
							'params': {'node': {'id': node_id}}})
						});
				}
			});
		fibers
			.filter(function(d) {return d.error != undefined;})
			.append('text')
			.classed('error', true)
			.attr('x', function(d){return d.error.rotation==undefined?d.error.x:0;})
			.attr('y', function(d){return d.error.rotation==undefined?d.error.y:0;})
			.attr('text-anchor', function(d){return d.error.anchor;})
			.attr('transform', function(d){
				if (d.error.rotation==undefined) return '';
				return 'translate('+d.error.x+', '+d.error.y+') rotate('+d.error.rotation+')';
			})
			.text(function(d){return d.error.text;})
			.on("mouseover", function(e){
				//
				d3.event.stopPropagation();
				//
				// console.log('error: mouseover EVENT');
				// console.log(e);
				//
				self.show_tooltip(this);
			})
			.on("mouseout", function(e){
				//
				d3.event.stopPropagation();
				//
				// console.log('error: mouseout EVENT');
				//
				self.hide_tooltip(this);
			});
		//
		//
	},
	// возвращет ширину текста названия ввода кабеля
	get_text_width: function(text) {
		var self= this;
		var canvas= self.canvas || (self.canvas = document.createElement('canvas'));
		var context= canvas.getContext('2d');
		context.font= '14px Arial';
		var metrics= context.measureText(text);
		return metrics.width;
	},
	// сохранить данные по входам/выходам всех кабелей в муфте
	save: function() {
		//
		var self= this;
		var m= this.m;
		var lines= m.data.line;
		//
		$.each(lines, function(i, d){
			if (d.bind.changed === true) {
				// сохраняем параметры связки
				var bind= {
					id: d.bind.id,
					data: {}
				};
				//
				if (d.bind.data.position.side != undefined && d.bind.data.position.offset != undefined) {
					bind.data.position= {
						side: d.bind.data.position.side,
						offset: d.bind.data.position.offset
					};
				}
				if (d.bind.data.fiber) {
					bind.data.fiber= d.bind.data.fiber;
				}
				//
				//
				var result= $.exec({'method':'bl_fiber.bind.set', 'params': {'bind': bind}}).data;
			}
		});
	},
	// обработчик начала перемещения ввода кабеля
	move_start_handler: function(e) {
		var m= this.m;
		var svg= m.svg;
		m.mode= 'M_SELECT_BIND';
		var el= d3.select(e);
		m.temp.bind= el;
		m.temp.g_bind= d3.select(e.parentNode);
		// добавляем рамку по размерам прямоугольника кабельного ввода (ее будем перемещать)
		// запоминаем координаты мыши относительно рамки
		//
		var frame_data= {
			x: el.attr('x'),
			y: el.attr('y'),
			width: el.attr('width'),
			height: el.attr('height')
		};
		m.temp.frame_data= frame_data;
		m.temp.mouse_pos= d3.mouse(e);
		//
	},
	// обработчик перемещения ввода кабеля
	move_handler: function(e) {
		var m= this.m;
		var svg= m.svg;
		//
		const mouse_pos= d3.mouse(e);
		const step= m.options.grid_step;
		//
		var dx= mouse_pos[0] - m.temp.mouse_pos[0];
		var dy= mouse_pos[1] - m.temp.mouse_pos[1];
		//
		if (m.mode == 'M_SELECT_BIND')
		{
			if (Math.abs(dx) > 5 || Math.abs(dy) > 5)
			{
				var frame= svg.selectAll('rect.move_frame').data([m.temp.frame_data])
					.enter()
					.append('rect')
					.classed('move_frame', true)
					.attr('x', function(d){return d.x;})
					.attr('y', function(d){return d.y;})
					.attr('width', function(d){return d.width;})
					.attr('height', function(d){return d.height;});
				//
				m.temp.frame= frame;
				//
				m.mode= 'M_MOVE_BIND';
			}
		}
		//
		if (m.mode == 'M_MOVE_BIND')
		{
			var data= m.temp.g_bind.data();
			var side= data[0].bind.data.position.side;
			var offset= data[0].bind.data.position.offset;
			//
			var x= parseInt(m.temp.frame_data.x) + dx;
			var y= parseInt(m.temp.frame_data.y) + dy;
			// вырвниваем по сетке
			x= (x/step|0) * step;
			y= (y/step|0) * step;
			//
			var rotate= false;
			//
			const wa_x_min= m.options.work_area.min[0];
			const wa_x_max= m.options.work_area.max[0];
			const wa_y_min= m.options.work_area.min[1];
			const wa_y_max= m.options.work_area.max[1];
			//
			var fixed_x= undefined;
			var fixed_y= undefined;
			//
			if (mouse_pos[1] < wa_y_min) {
				switch (side)
				{
					case 'T': {
						fixed_y= m.temp.frame_data.y;
						break;
					}
					case 'B': {
						fixed_y= wa_y_min - parseInt(m.temp.frame_data.height) + step/2;
						break;
					}
					case 'L': {
						fixed_y= wa_y_min - parseInt(m.temp.frame_data.width) + step/2;
						rotate= true;
						break;
					}
					case 'R': {
						fixed_y= wa_y_min - parseInt(m.temp.frame_data.width) + step/2;
						rotate= true;
						break;
					}
				};
				side= 'T';
			}
			else if (mouse_pos[1] > wa_y_max) {
				switch (side)
				{
					case 'B': {
						fixed_y= m.temp.frame_data.y;
						break;
					}
					case 'T': {
						fixed_y= wa_y_max - step/2;
						break;
					}
					case 'L': {
						fixed_y= wa_y_max - step/2;
						rotate= true;
						break;
					}
					case 'R': {
						fixed_y= wa_y_max - step/2;
						rotate= true;
						break;
					}
				};
				side= 'B';
			}
			else if (mouse_pos[0] < wa_x_min) {
				switch (side)
				{
					case 'L': {
						fixed_x= m.temp.frame_data.x;
						break;
					}
					case 'R': {
						fixed_x= wa_x_min - parseInt(m.temp.frame_data.width) + step/2;
						break;
					}
					case 'T': {
						fixed_x= wa_x_min - parseInt(m.temp.frame_data.height) + step/2;
						rotate= true;
						break;
					}
					case 'B': {
						fixed_x= wa_x_min - parseInt(m.temp.frame_data.height) + step/2;
						rotate= true;
						break;
					}
				};
				side= 'L';
			}
			else if (mouse_pos[0] > wa_x_max) {
				switch (side)
				{
					case 'R': {
						fixed_x= m.temp.frame_data.x;
						break;
					}
					case 'L': {
						fixed_x= wa_x_max - step/2;
						break;
					}
					case 'T': {
						fixed_x= wa_x_max - step/2;
						rotate= true;
						break;
					}
					case 'B': {
						fixed_x= wa_x_max - step/2;
						rotate= true;
						break;
					}
				};
				side= 'R';
			}
			else return;

			//
			// корректируем координаты при выходе за границы рабочей области
			const x_min= wa_x_min + step*2;
			const x_max= wa_x_max - parseInt(rotate?m.temp.frame_data.height:m.temp.frame_data.width) - step*2;
			const y_min= wa_y_min + step*2;
			const y_max= wa_y_max - parseInt(rotate?m.temp.frame_data.width:m.temp.frame_data.height) - step*2;
			//
			if (x < x_min) x= x_min; if (x > x_max)	x= x_max;
			if (y < y_min) y= y_min; if (y > y_max)	y= y_max;

			//
			// вычисляем смещение
			switch (side)
			{
				case 'R':
				case 'L':
					offset= y - wa_y_min;
				break;
				case 'T':
				case 'B':
					offset= x - wa_x_min;
				break;
			}
			//
			if (fixed_x != undefined) m.temp.frame.attr('x', fixed_x);
			else m.temp.frame.attr('x', x);
			//
			if (fixed_y != undefined) m.temp.frame.attr('y', fixed_y);
			else m.temp.frame.attr('y', y);
			//
			m.temp.frame.attr('width', rotate?m.temp.frame_data.height:m.temp.frame_data.width);
			m.temp.frame.attr('height', rotate?m.temp.frame_data.width:m.temp.frame_data.height);
			//
			m.temp.frame.attr('side', side);
			m.temp.frame.attr('offset', offset);
			//
		}
	},
	// обработчик окончания перемещения ввода кабеля
	move_stop_handler: function(e) {
		var m= this.m;
		//
		var side= m.temp.frame.attr('side');
		var offset= m.temp.frame.attr('offset');
		if (side != undefined && offset != undefined)
		{
			// применяем изменения
			var data= m.temp.g_bind.data();
			data[0].bind.data.position.side= side;
			data[0].bind.data.position.offset= offset;
			data[0].bind.changed= true;
			//
			m.changed= true;
			m.mode= 'M_VIEW';
			//
			// перерисовываем схему
			m.draw();
		}
	},
	// обработчик клика на вводе кабеля
	click_handler: function(e) {
		var self= this;
		var m= this.m;
		//var svg= m.svg;
		//
		if (m.mode == 'M_SELECT_BIND' && d3.event.button === 0)
		{
			var data= m.temp.g_bind.data();
			if (data == undefined || data.length == 0) return;
			var line= data[0];
			//
			// console.log('BIND click handler');
			// расчитываем минимально допустимое значение волоконности кабеля
			var min_fiber_count= 0;
			var bind_id= m.temp.g_bind.attr('name')-0;
			$.each(m.data.node.data.link, function(i, link){
				if (link.start != undefined && link.start.bind_id == bind_id) {
					if (link.start.fiber-0 > min_fiber_count) min_fiber_count= link.start.fiber-0;
				}
				if (link.finish != undefined && link.finish.bind_id == bind_id) {
					if (link.finish.fiber-0 > min_fiber_count) min_fiber_count= link.finish.fiber-0;
				}
			});
			// console.log('min_fiber_count= ' + min_fiber_count);
			// открываем новое окно, загружаем в него данные
			wnd.wm('open', {
				params: {wnd_id: 'line_edit', line: line, min_fiber_count: min_fiber_count},
				content: $.exec({method: 'bl_fiber.line.line_edit_form.get', target: null,
							   params: {line: {id: line.id}, bind_id: bind_id}})
			});

			m.mode= 'M_VIEW';
			//
			// перерисовываем схему
			//m.draw();
		}
	},
	// обработчик клика на ОВ (на вводе кабеля)
	fiber_click_handler: function(e) {
		var self= this;
		var m= this.m;
		//var svg= m.svg;
		//
		if (m.mode == 'M_VIEW')
		{
			//
			// console.log('FIBER click handler');
			//
			var bind= d3.select(e.parentNode.parentNode).data()[0].bind;
			//
			var fiber_index= d3.select(e).data()[0].fiber_index;
			var fiber_info= '';
			var data= bind.data;
			if (data.fiber && data.fiber[fiber_index] != undefined && data.fiber[fiber_index].info != undefined) {
				fiber_info= data.fiber[fiber_index].info;
			}
			// открываем новое окно, загружаем в него данные
			wnd.wm('open', {
				params: {'wnd_id': 'fiber_edit', bind: bind, fiber_index: fiber_index},
				content: $.exec({'method': 'bl_fiber.line.fiber_edit_form.get', target: null,
								params: {fiber: {index: fiber_index, info: fiber_info}}})
			});
		}
	},
	// обработчик начала изменения размера рабочей области
	resize_start_handler: function(e) {
		var m= this.m;
		var svg= m.svg;
		m.mode= 'M_SELECT_RESIZE';
		var el= d3.select(e);
		//
		m.temp.mouse_pos= d3.mouse(e);
		var rect= svg.select('g.work_area rect.frame');
		var frame_data= {
			x: rect.attr('x')-0,
			y: rect.attr('y')-0,
			width: rect.attr('width')-0,
			height: rect.attr('height')-0,
			resize: el.attr('resize')
		};
		m.temp.frame_data= frame_data;
		//
		// console.log('resize_start_handler');
		// console.log(frame_data);
	},
	// обработчик изменения размера рабочей области
	resize_handler: function(e) {
		var m= this.m;
		var svg= m.svg;
		var frame_data= m.temp.frame_data;
		var r_mode= frame_data.resize;
		//
		const mouse_pos= d3.mouse(e);
		const step= m.options.grid_step;
		//
		var dx= mouse_pos[0] - m.temp.mouse_pos[0];
		var dy= mouse_pos[1] - m.temp.mouse_pos[1];
		//
		//
		// console.log('resize_handler');
		//
		if (m.mode == 'M_SELECT_RESIZE')
		{
			if (((r_mode == 'left' || r_mode == 'right') && Math.abs(dx) > 5) || 
				((r_mode == 'top' || r_mode == 'bottom') && Math.abs(dy) > 5))
			{
				var frame= svg.selectAll('rect.resize_frame').data([frame_data])
					.enter()
					.append('rect')
					.classed('resize_frame', true)
					.attr('x', function(d){return d.x;})
					.attr('y', function(d){return d.y;})
					.attr('width', function(d){return d.width;})
					.attr('height', function(d){return d.height;});
				//
				m.temp.frame= frame;
				//
				m.mode= 'M_RESIZE';
			}
		}
		//
		if (m.mode == 'M_RESIZE')
		{
			// выравниваем по сетке
			dx= (dx/step|0) * step;
			dy= (dy/step|0) * step;
			//
			switch (r_mode) {
				/*case 'left': {
					m.temp.frame.attr('x', frame_data.x + dx);
					m.temp.frame.attr('width', frame_data.width - 1*dx);
					break;
				}*/
				case 'right': {
					m.temp.frame.attr('x', frame_data.x - 0*dx);
					m.temp.frame.attr('width', frame_data.width + 1*dx);
					break;
				}/*
				case 'top': {
					m.temp.frame.attr('y', frame_data.y + dy);
					m.temp.frame.attr('height', frame_data.height - 1*dy);
					break;
				}*/
				case 'bottom': {
					m.temp.frame.attr('y', frame_data.y - 0*dy);
					m.temp.frame.attr('height', frame_data.height + 1*dy);
					break;
				}
			}
		}
		//
	},
	// обработчик окончания изменения размера рабочей области
	resize_stop_handler: function(e) {
		var m= this.m;
		//
		// console.log('resize_stop_handler');
		//
		var node= m.data.node;
		if (node.data.work_area == undefined) node.data.work_area= {};
		node.data.work_area.size= [m.temp.frame.attr('width'), m.temp.frame.attr('height')];
		//
		m.changed= true;
		m.mode= 'M_VIEW';
		// перерисовываем схему
		m.draw();
	},
	// отобразить tooltip
	show_tooltip: function(e) {
		//
		var m= this.m;
		var svg= m.svg;
		var el= d3.select(e);
		var el_class= el.attr('class');
		var svg_frame= $('div.svg_frame', m.parent);
		var scroll_x= svg_frame.scrollLeft(); // получаем полицию горизонтального скроллбара
		//
		var pos = el.node().getBoundingClientRect();
		var svg_pos= svg.node().getBoundingClientRect();
		var data= el.data()[0];
		//
		// console.log(data);
		//
		var tooltip= undefined;
		var side_class= '';
		var dx= 0;
		var dy= 0;
		//
		var tooltip_data= {};
		var tooltip_parts= {};
		tooltip= $('.tooltip[name="'+el_class+'_tooltip"]', m.parent);
		if (tooltip == undefined) return;
		//
		switch (el_class) {
			case 'active': {
				//
				tooltip_data= {
					element_name: '',
					element_port: '',
					node_num: '',
					node_name: '',
					map_name: '',
					node_type_name: ''
				};
				tooltip_parts= {
					map_name_frame: true,
					node_name_frame: true
				};
				//
				if (data.active_element != undefined) {
					var d= data.active_element;
					tooltip_data.element_name= d.label;
					if (d.port) tooltip_data.element_port= d.port.name;
					tooltip_data.node_num= d.node_num;
					tooltip_data.node_name= d.node_name;
					tooltip_data.map_name= d.map_name;
					tooltip_data.node_type_name= m.data.node_type[d.node_type_id].name;
					tooltip_parts.map_name_frame= (d.map_id != m.data.node.map_id)?true:false;
					tooltip_parts.node_name_frame= d.node_name?true:false;
				}
				//
				break;
			}
			case 'info': {
				//
				tooltip_data= {
					local_info: '',
					remote_info: '',
					node_num: '',
					node_name: '',
					map_name: '',
					node_type_name: ''
				};
				tooltip_parts= {
					remote_info_frame: false,
					local_info_frame: false,
					space_frame: false,
					map_name_frame: true,
					node_name_frame: true
				};
				//
				if (data.info.local != undefined && data.info.local.info != undefined) {
					tooltip_data.local_info= data.info.local.info;
					tooltip_parts.local_info_frame= true;
				}
				if (data.info.remote != undefined) {
					var d= data.info.remote;
					tooltip_data.remote_info= d.info;
					tooltip_data.node_num= d.node_num;
					tooltip_data.node_name= d.node_name;
					tooltip_data.map_name= d.map_name;
					tooltip_data.node_type_name= m.data.node_type[d.node_type_id].name;
					tooltip_parts.map_name_frame= (d.map_id != m.data.node.map_id)?true:false;
					tooltip_parts.node_name_frame= d.node_name?true:false;
					tooltip_parts.remote_info_frame= true;
					if (data.info.local != undefined) tooltip_parts.space_frame= true;
				}
				//
				break;
			}
			case 'error': {
				//
				tooltip_data= {
					errstr: ''
				};
				//
				if (data.error != undefined) {
					tooltip_data.errstr= data.error.errstr;
				}
				//
				break;
			}
		};
		//
		$.each(Object.keys(tooltip_data), function(i, v) {
			var s= $('<p>'+tooltip_data[v]+'</p>').text().replace(/\n/g,'<br>');
			$('[name="'+v+'"]', tooltip).html(s);
		});
		$.each(Object.keys(tooltip_parts), function(i, v) {
			$('[name="'+v+'"]', tooltip).css('display',	tooltip_parts[v]?'':'none');
		});
		switch (data.side) {
			case 'L': {side_class= 'left'; break;}
			case 'R': {side_class= 'right'; break;}
			case 'T': {side_class= 'top'; break;}
			case 'B': {side_class= 'bottom'; break;}
		}
		//
		tooltip.attr('class','tooltip '+side_class);
		//
		var trect= tooltip[0].getBoundingClientRect();
		//
		switch (side_class) {
			case 'right': {dx= 20; dy= -trect.height/2 + 11; break;}
			case 'left': {dx= -trect.width -10; dy= -trect.height/2 + 11; break;}
			case 'bottom': {dx= -trect.width/2 + 10; dy= 18; break;}
			case 'top': {dx= -trect.width/2 + 10; dy= -trect.height; break;}
		}
		//
		if (tooltip.length) {
			var x= pos.x - svg_pos.x + dx - scroll_x;
			var y= pos.y - svg_pos.y + dy;
			tooltip
				.css('transform', 'translate('+x+'px, '+y+'px)')
				.removeClass('tooltip-hidden');
		}
	},
	// скрыть tooltip
	hide_tooltip: function(e) {
		var m= this.m;
		//
		var el= d3.select(e);
		var el_class= el.attr('class');
		$('.tooltip[name="'+el_class+'_tooltip"]', m.parent)
			.addClass('tooltip-hidden');
	}
	//
	}; // map.binds
}

}(jQuery);
