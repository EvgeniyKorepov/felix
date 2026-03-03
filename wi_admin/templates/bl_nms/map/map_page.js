//
// схема сети (D3.js)
//

+function ($) {
	'use strict';

	//
	//
	$.ctl.map_page= function()
	{
		var div= $(this);
		var wnd= div.closest('.window');
		var map= d3.select('[ctl="map_page"] > svg');
		//
		// параметры перемещаемого оборудования на схеме сети
		map.move_device= {
			'node': undefined, // перемещаемый узел
			'start_x': {'mouse': 0, 'rect': 0, 'text': 0, 'center': 0}, // положение в начале перемещения (x)
			'start_y': {'mouse': 0, 'rect': 0, 'text': 0, 'center': 0}, // --//-- (y)
			'p0_links': undefined, // соединения, связанные с перемещаемым узлом
			'p1_links': undefined	// --//--
		};
		//
		// параметры добавляемого соединения на схеме сети
		map.add_link= {
			'link': undefined, // временная линия, обозначающая новое соединение
			'device': undefined // оборудование под указателем мыши
		};
		//
		// режим редактирования схемы сети
		Object.defineProperty(map, 'mode', {
			get() {
				return this.attr('mode');
			},
			//
			set(m) {
				this.attr('mode', (m == 'add_device' || m == 'move_device' || m == 'add_link')?m:'');
			}
		});
		map.mode= '';
		//
		// возвращет ширину текста описания оборудования
		map.get_device_text_width= function(text) {
			var canvas= map.canvas || (map.canvas = document.createElement('canvas'));
			var context= canvas.getContext('2d');
			context.font= '14px Tahoma';
			var metrics= context.measureText(text);
			return metrics.width;
		};
		//
		// возвращет ширину текста для соединения
		map.get_link_text_width= function(d) {
			var rx_text= map.get_link_text(d, 'rx');
			var tx_text= map.get_link_text(d, 'tx');
			if (rx_text.length == 0 && tx_text.length == 0) return 0;
			//
			var canvas= map.canvas || (map.canvas = document.createElement('canvas'));
			var context= canvas.getContext('2d');
			context.font= '10px Tahoma';
			var rx_metrics= context.measureText(rx_text);
			var tx_metrics= context.measureText(tx_text);
			return rx_metrics.width > tx_metrics.width?rx_metrics.width:tx_metrics.width;
		};
		//
		// возвращает текст лейбла для соединения
		map.get_link_text= function(d, type)
		{
			//
			if (d.data && (type == 'rx' || type == 'tx') && (d.data.rx_rate != undefined || d.data.tx_rate != undefined))
			{
				var rate= type == 'rx'
					?(d.data.rx_rate==undefined?0:d.data.rx_rate)
					:(d.data.tx_rate==undefined?0:d.data.tx_rate);
				var text= type == 'rx'?'Rx: ':'Tx: ';
				if (rate >= 1000000000) text+= (rate/1000000000).toFixed(2) + ' Gbps';
				else if (rate >= 1000000) text+= (rate/1000000).toFixed(2) + ' Mbps';
				else if (rate >= 1000) text+= (rate/1000).toFixed(2) + ' kbps';
				else text+= rate + ' bps';
				return text;
			}
			//
			return '';
		}
		//
		// возвращает точку - центр изображения оборудования на схеме сети. На входе соотв. узел (эелемент g.device)
		map.get_device_center= function(node) {
			if (!node) return [0,0];
			//
			var rect= node.select('rect.device');
			return [
				+rect.attr('x') + rect.attr('width')/2,
				+rect.attr('y') + rect.attr('height')/2
			];
		}
		//
		// обработчик меню "Добавить оборудование"
		div.find('[name="add_device"]').click(function(){
			map.mode= 'add_device';
		});
		//
		// обработчик меню "Добавить соединение"
		div.find('[name="add_link"]').click(function(){
			map.add_link.link= undefined;
			map.mode= 'add_link';
		});
		
		
		//
		// поиск оборудования на схеме сети
		function filter_device()
		{
			var matched_total= 0;
			var m= wnd.find('[ctl="map_page"] > svg');
			$('g.device', m).removeAttr('matched');
			//
			var search_str= wnd.find('[name="filter"]').val().toLowerCase();
			if (search_str.length < 3) return;
			//
			var words= search_str.split(/\s/); 
			//
			$('g.device', m).each(function(){
				var text= $('text.device', this);
				if (text.length)
				{
					var str= text.text().toLowerCase();
					var last_index= 0;
					var matched= true;
					$.each(words, function(i, v)
					{
						var index= str.indexOf(v, last_index);
						if (index == -1) {matched= false; return false;}
					});
					//
					if (matched) {
						$(this).attr('matched', '1');
						matched_total++;
					}
					//
				}
			});
			//
			return matched_total;
		}
		//
		// обработчик ввода в поле "Поиск"
		wnd.find('[name="filter"]').on('input', function(){
			
			if (filter_device() == 0 && $(this).val().length >= 3){
				$(this).attr('no_matches', '1');
			}
			else $(this).removeAttr('no_matches');
		});
		//
		// обработчик кнопки очистки поля "Поиск"
		wnd.find('[name="clear_filter"]').click(function(){
			var el= wnd.find('[name="filter"]');
			el.val('');
			el.removeAttr('no_matches');
			filter_device();
		});
		//
		// отображаем карточку оборудования
		map.show_device_form= function(device_id)
		{
			// открываем новое окно, загружаем в него данные
			wnd.wm('open', {
				'params':{'wnd_id':'device_card'},
				'content':$.exec({'method':'bl_nms.device.device_card_form.get', target: null,
					'params':{'device':{'id': device_id}}})
			});
			
		}
		//
		// отображаем карточку соединения
		map.show_link_form= function (link_id, p0_device_id, p1_device_id)
		{
			if (link_id)
			{// существующее соединение
				wnd.wm('open', {
					'params':{'wnd_id':'link_card'},
					'content':$.exec({'method':'bl_nms.link.link_card_form.get', target: null,
						'params':{'link':{'id': link_id}}})
				});
			}
			else
			{// новое соединение
				wnd.wm('open', {
					'params':{'wnd_id':'link_new'},
					'content':$.exec({'method':'bl_nms.link.link_edit_form.get', target: null,
						'params':{'link':{'id': 0, 'p0_device_id': p0_device_id, 'p1_device_id': p1_device_id}}})
				});
				
			}
		}
		//
		// устанавливаем размер SVG в соответствии с содержимым
		map.rezise_to_content= function()
		{
			var bbox;
			try {// отлавливаем ошибку NS_ERROR_FAILURE в Firefox
				bbox= map.node().getBBox();
			}
			catch(err) {return;}
			//
			if (!div.is(':visible')) return; // если схема сети скрыта, не пересчитываем размер
			//
			var delta= 50;
			var svg_width= (bbox.width + bbox.x + delta > div.width())?bbox.width + bbox.x + delta:div.width();
			var svg_height= (bbox.height + bbox.y + delta > div.height())?bbox.height + bbox.y + delta:div.height();
			//
			map.attr('viewBox', '0 0 ' + svg_width + ' ' + svg_height);
			map.attr('width', svg_width + 'px');
			map.attr('height', svg_height + 'px');
			//
		}
		//
		// обновление на схеме позиции перемещаемого узла схемы сети (оборудования)
		map.update_device_position= function(pt){
			//
			// вычисляем перемещение указателя мыши
			var delta_x= pt[0] - map.move_device.start_x.mouse;
			var delta_y= pt[1] - map.move_device.start_y.mouse;
			// перемещаем графические элементы
			map.move_device.node
				.select('rect.device')
					.attr('x', function(d){return +map.move_device.start_x.rect + delta_x;})
					.attr('y', function(d){return +map.move_device.start_y.rect + delta_y;});
			map.move_device.node
				.select('text.device')
					.attr('x', function(d){return +map.move_device.start_x.text + delta_x;})
					.attr('y', function(d){return +map.move_device.start_y.text + delta_y;});
			//
			$.each([map.move_device.p0_links, map.move_device.p1_links], function(i, links)
			{
				links
					.select('line.link')
						.attr(i?'x2':'x1', function(d){return +map.move_device.start_x.center + delta_x;})
						.attr(i?'y2':'y1', function(d){return +map.move_device.start_y.center + delta_y;});
				links
					.select('rect.link')
						.attr('x', function(d){return d.pt[0] + delta_x/2;})
						.attr('y', function(d){return d.pt[1] + delta_y/2;});
				links
					.select('text.link')
						.attr('y', function(d){return d.pt[1] + delta_y/2;});
				links
					.select('tspan.rx')
						.attr('x', function(d){return d.pt[0] + 5 + delta_x/2;});
				links
					.select('tspan.tx')
						.attr('x', function(d){return d.pt[0] + 5 + delta_x/2;});
			});
			//
		}
		//
		// обновление на схеме нового соединения
		map.update_link_position= function(pt){
			if (map.add_link.link)
				map.add_link.link
					.select('line.link')
						.attr('x2', function(d){return pt[0] - 2;})
						.attr('y2', function(d){return pt[1] - 2;});
		}
		//
		// инициализация схемы сети (добавляем неизменяемый код)
		map.init= function(){
			//
			map
				.on('mousemove', function(){
					if (map.mode == 'move_device') {
						//
						var old_height = map.node().clientHeight;
						var old_width = map.node().clientWidth;
						//
						map.rezise_to_content();
						//
						var new_height = map.node().clientHeight;
						var new_width = map.node().clientWidth;
						//
						if (new_height > old_height) $('html, body').stop().animate({scrollTop: document.body.scrollHeight}, 'slow');
						if (new_width > old_width) $('html, body').stop().animate({scrollLeft: document.body.scrollWidth}, 'slow');
						//
						map.update_device_position(d3.mouse(d3.select(this).node()));
						//
					}
					else if (map.mode == 'add_link') map.update_link_position(d3.mouse(d3.select(this).node()));							
				})
				.on('mouseup', function(){
					if (map.mode == 'move_device')
					{// перемещение оборудования
						//var pt = d3.mouse(d3.select(this).node());
						//map.update_device_position(pt);
						//
						var device_id= map.move_device.node.attr('id').substring(1); // убираем символ 'd' в начале идентификатора
						//
						// сохраняем новую позицию оборудования в БД
						var rect= map.move_device.node.select('rect.device');
						var result= $.exec({'method': 'bl_nms.device.device_edit_form.set',
							'params': {
								'device': {
										'id': device_id,
										'pos_x': rect.attr('x'),
										'pos_y': rect.attr('y'),
										'oper_log': 0,
										'result_message': 0
									}
								},
							    'show_error': false
							}).data;
						//
					}
					else if (map.mode == 'add_device')
					{// новое оборудование
						var mouse = d3.mouse(this);
						// открываем новое окно, загружаем в него данные
						wnd.wm('open', {
							'params': {'wnd_id': 'device_new'},
							'content':$.exec(
								{'method': 'bl_nms.device.device_edit_form.get',
									'params': {
										'device': {
											'id': '0',
											'map_id': div.attr('map_id'),
											'pos_x': +mouse[0],
											'pos_y': +mouse[1] | 0
										}
									}
								}).html
						});
						//
					}
					else if (map.mode == 'add_link')
					{// новое соединение
						if (map.add_link.device)
						{
							// отображаем форму создания соединения
							map.show_link_form(0,
								map.add_link.link.attr('p0_device_id').substring(1),
								map.add_link.device.attr('id').substring(1)
							);
							//
							return; // не выходим из режима 'add_link'
						}
						else
						{
							// убираем временную линию
							map.select('g.link#ltemp').remove();
						}
					}
					//
					map.mode= '';
				});
		}
		//
		map.init();
		
		//
		// обновление схемы сети (запускается после загрузки данных)
		map.update_handler= function(request){
			
			// TODO: реализовать кэширование - обновление только если данные схемы изменились
			//
			if (map.mode == 'move_device' || map.mode == 'add_link') return;
			//
			var result= request.response.data;
			// корректируем координаты оборудования (если нужно)
			//
			$.each(result.device, function(i, v){
				if (v.pos_y <= 0) v.pos_y= 0;
				if (v.pos_x <= 0) v.pos_x= 0;
				if (v.pos_x <= 280 && v.pos_y <= 40) v.pos_y= 40;
			});
			//
			if (result && result.errno == 0)
			{
				// console.log('got MAP data');
				//
				var max_x= 0, max_y= 0;
				//
				// добавляем оборудование на схему сети
				//
				var devices= map.selectAll('g.device').data(result.device)
					.enter()
					.append('g')
					.classed('device', true);
				devices
					.append('rect')
					.classed('device', true);
				devices
					.append('text')
					.classed('device', true);
				//
				devices= map.selectAll('g.device').data(result.device);
				//
				devices
					.attr('id', function(d){return 'd'+d.id;})
					.attr('state', function(d){return d.state;})
					.on('dblclick', function(d) {map.show_device_form(d.id);})
					.on('mousedown', function(){
						if (map.mode == '')
						{
							map.mode= 'move_device';
							var n= d3.select(this);
							var pt= d3.mouse(n.node());
							var center= map.get_device_center(n);
							map.move_device.node= n;
							// сохраняем начальные координаты перемещаемых элементов
							map.move_device.start_x= {
								'mouse': +pt[0],
								'rect': n.select('rect.device').attr('x'),
								'text': n.select('text.device').attr('x'),
								'center': center[0]
							};
							map.move_device.start_y= {
								'mouse': +pt[1] | 0,
								'rect': n.select('rect.device').attr('y'),
								'text': n.select('text.device').attr('y'),
								'center': center[1]
							};
							map.move_device.p0_links= map.selectAll('g.link[p0_device_id="' + n.attr('id') + '"]');
							map.move_device.p1_links= map.selectAll('g.link[p1_device_id="' + n.attr('id') + '"]');
						}
						else if (map.mode == 'add_link')
						{
							var n= d3.select(this);
							var pt= d3.mouse(n.node());
							var center= map.get_device_center(n);
							// добавляем линию для визуализации нового соединения
							map.add_link.link= map.insert('g', 'g.device')
								.classed('link', true)
								.attr('id', 'ltemp')
								.attr('p0_device_id', function(d){return n.attr('id');});
							map.add_link.link
								.append('line')
								.classed('link', true)
								.attr('x1', function(d){return center[0];})
								.attr('y1', function(d){return center[1];});
							map.add_link.link
								.append('rect')
								.classed('link', true);
							var link_text= map.add_link.link
								.append('text')
								.classed('link', true);
							link_text
								.append('tspan')
								.classed('rx', true);
							link_text
								.append('tspan')
								.classed('tx', true);
							//
							map.update_link_position(pt);
							//
							map.add_link.device= undefined;
						}
					})
					.on('mouseover', function(d){
						if (map.mode == 'add_link')
						{// запоминаем узел под указателем мыши
							map.add_link.device= d3.select(this);
						}
					})
					.on('mouseout', function(d){
						if (map.mode == 'add_link')
						{// забываем узел
							map.add_link.device= undefined;
						}
					});
				//
				devices
					.select('rect.device')
						.attr('x', function(d){return d.pos_x;})
						.attr('y', function(d){return d.pos_y;})
						.attr('rx', 5)
						.attr('ry', 5)
						.attr('width', function(d){return map.get_device_text_width(d.name.length?d.name:d.ip) + 16;})
						.attr('height', 26);
				devices
					.select('text.device')
					.attr('x', function(d){return +d.pos_x + 8;})
					.attr('y', function(d){return +d.pos_y + 19;})
					.text(function(d){return d.name.length?d.name:d.ip;});
				//
				map.selectAll('g.device').data(result.device)
					.exit()
					.remove();
				
				//
				// добавляем соединения на схему сети
				//
				
				// рассчитываем координаты линий, соединяющих узлы
				$.each(result.link, function(i, v){
					v.p0= map.get_device_center(map.select('g.device#d' + v.p0_device_id));
					v.p1= map.get_device_center(map.select('g.device#d' + v.p1_device_id));
					// рассчитываем координаты центра линии
					v.pc= [v.p0[0] + (v.p1[0] - v.p0[0])/2, v.p0[1] + (v.p1[1] - v.p0[1])/2];
					// формируем надписи в центре линии
					v.rx_text= map.get_link_text(v, 'rx');
					v.tx_text= map.get_link_text(v, 'tx');
					// рассчитываем ширину текста
					v.text_width= map.get_link_text_width(v);
					// рассчитываем ширину прямоугольника под текстом
					v.rect_width= v.text_width?(v.text_width + 16):0;
					// высота прямоугольника под текстом
					v.rect_height= 39;
					// рассчитываем левый верхний угол прямоугольника с текстом
					v.pt= [v.pc[0] - v.rect_width/2, v.pc[1] - v.rect_height/2];
				});
				//
				//
				var links= map.selectAll('g.link').data(result.link)
					.enter()
					.insert('g', 'g.device')
					.classed('link', true);
				links
					.append('line')
					.classed('link', true);
				links
					.append('rect')
					.classed('link', true);
				var link_text= links
					.append('text')
					.classed('link', true);
				link_text
					.append('tspan')
					.classed('rx', true);
				link_text
					.append('tspan')
					.classed('tx', true);
				//
				links= map.selectAll('g.link').data(result.link);
				//
				links
					.on('dblclick', function(d) {map.show_link_form(d.id);})
					.attr('id', function(d){return 'l'+d.id;})
					.attr('p0_device_id', function(d){return 'd' + d.p0_device_id;})
					.attr('p1_device_id', function(d){return 'd' + d.p1_device_id;})
					.select('line.link')
						.attr('x1', function(d){return d.p0[0];})
						.attr('y1', function(d){return d.p0[1];})
						.attr('x2', function(d){return d.p1[0];})
						.attr('y2', function(d){return d.p1[1];});
				//
				links
					.select('rect.link')
						.attr('x', function(d){return d.pt[0];})
						.attr('y', function(d){return d.pt[1];})
						.attr('width', function(d){
							if (d.rect_width) return d.rect_width;
							else return 0;
						})
						.attr('height', function(d){return d.rect_height;});
				//
				links
					.select('text.link')
						.attr('y', function(d){
							return d.pt[1];
						});
				//
				links
					.select('tspan.rx')
						.text(function(d){
							return d.rx_text;
						})
						.attr('x', function(d){
							return d.pt[0] + 5;
						})
						.attr('dy', 15);
				links
					.select('tspan.tx')
						.text(function(d){
							return d.tx_text;
						})
						.attr('x', function(d){
							return d.pt[0] + 5;
						})
						.attr('dy', 15);
				//
				map.selectAll('g.link').data(result.link)
					.exit()
					.remove();
				//
				// пересчитываем размер SVG
				map.rezise_to_content();

			}
		}
		//
		// загрузка данных для обновления схемы сети
		map.update= function(){
			// загружаем данные для текущей схемы сети из БД	
			$.exec({'method': 'bl_nms.map.map_page.get_data',
				'params': {	'map_id': div.attr('map_id') },
				'success': function(request) { map.update_handler(request);	},
				'show_error': false
			});
		}
		//
		map.update();
		//
		// WM обработчик
		wnd.bind('WM_HANDLER', function(event, params){
			switch (params.msg_id)
			{
				case 'WM_NOTIFY_CHILD_CLOSE':
				case 'WM_NOTIFY_CHILD_CHANGE':
				{
					switch (params.wnd_id)
					{
						case 'device_new':
						case 'device_edit':
						case 'device_card':
						{// обновляем схему сети
							map.mode= '';
							map.update();
							//
							break;
						}
						case 'link_new':
						case 'link_edit':
						{// обновляем схему сети
							map.mode= '';
							map.update();
							//
							if (params.wnd_id == 'link_new')
								setTimeout(map.update, 1000); // планируем обновление схемы через 1 сек
							//
							break;
						}
					}
				}
			}
		});
		//
		// обработчик обновления схемы сети вызываемый извне
		div.bind('update_map', function(){ map.update(); });
  		//
		//
		
	}
}(jQuery);

