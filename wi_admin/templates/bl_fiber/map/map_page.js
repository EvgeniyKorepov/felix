//
// схема ВОЛС (leaflet)
//
'use strict';

(function (factory, window) {
    /*globals define, module, require*/

    // define an AMD module that relies on 'leaflet'
    if (typeof define === 'function' && define.amd) {
        define(['leaflet'], factory);


    // define a Common JS module that relies on 'leaflet'
    } else if (typeof exports === 'object') {
        module.exports = factory(require('leaflet'));
    }

    // attach your plugin to the global 'L' variable
    if(typeof window !== 'undefined' && window.L){
        factory(window.L);
    }

}(function (L) {

	// максимальное расстояние до элемента схемы (по умолчанию)
	const DEFAULT_CLOSEST_DISTANCE= 15;
	//
	// классы узлов (тип узла / 100)
    const NC_JOIN=			1; // кабельная муфта / узел
    const NC_MARGIN=      	2; // запас кабеля (кольцо)
    const NC_SUPPORT=     	3; // опоры
    const NC_END=         	4; // конечная точка линии связи (абонент,МКД,итд)
	
	// Узел схемы ВОЛС (кабельная муфта, запас кабеля, столб, итд)
	L.fiberNode= L.Marker.extend({
		options: {
			name: '', // отображаемое название узла
		},

		divIcon: function () {
			var opt= this.options;
			//
			// модифицируем стили отображения объектов на карте (если необходимо)
			var show_node_num= true;
			if (opt.map_settings != undefined && opt.map_settings.show_node_num == '0') show_node_num= false;
			var show_node_name= true;
			if (opt.map_settings != undefined && opt.map_settings.show_node_name == '0') show_node_name= false;
			//
			var num= undefined;
			var name= undefined;
			var text= undefined;
			var linked= false;
			var state_id= undefined;
			//
			var node_class= ( opt.node_type_id / 100 ) | 0;
			switch (node_class) {
				case NC_JOIN: {
					if (show_node_num) num= opt.num;
					if (show_node_name) text= opt.name;
					//
					if (opt.state != undefined) {
						state_id= opt.state;
					}
					//
					break;
				}
				case NC_MARGIN: {
					if (show_node_name) text= opt.name;
					break;
				}
				case NC_SUPPORT: {
					if (show_node_name) text= opt.name;
					break;
				}
				case NC_END: {
					if (show_node_name) name= opt.name;
					if (opt.connection_id) {
						linked= true;
						if (opt.connection_info != undefined) {
							if(opt.connection_info.signal_level != undefined) text= opt.connection_info.signal_level;
							if(opt.connection_info.state_id != undefined) state_id= opt.connection_info.state_id | 0;
						}
					}
					break;
				}
			}
			//
			var html= '<div class="leaflet-node-marker'+
				(linked?' linked':'')+ '"' +
				((state_id != undefined)?(' state_id="'+state_id+'"'):'')+
				'>';
			if (num != undefined) html+= '<div class="node_num">' + num + '</div>';
			if (name != undefined) html+= '<div class="node_name">' + name + '</div>';
			if (text != undefined) html+= '<div class="node_text">' + text + '</div>';
			html+= '</div>';
			return L.divIcon({
				html: html,
				className: 'node_type_' + opt.node_type_id,
				iconSize: [undefined, undefined]
			});
		},
		
		
		initialize: function (latlng, options) {
			L.Util.setOptions(this, options);
			this.options.icon= this.divIcon();
			L.Marker.prototype.initialize.call(this, latlng, this.options);
		}

	});
	L.fibernode= function(latlng, options) {
		return new L.fiberNode(latlng, options);
	};
	//
	// Оптическая линия (ВОЛС) на схеме ВОЛС
	L.fiberLine= L.Polyline.extend({
		options: {
			weight: 5 // TOD: вынести в настройки
		},
		//
		//
		initialize: function (latlngs, options) {
			L.Util.setOptions(this, options);
			var opt= this.options;
			if (opt.color == undefined) {
				opt.color= '#ff0000';
				opt.dashArray= '5 10';
				opt.dashOffset= '10';
				//line.setStyle(line.options);
			}
			//this.options.icon= this.divIcon();
			L.Polyline.prototype.initialize.call(this, latlngs, this.options);
		},
		//
		// вставить точку заданную координатами в линию (между соседними точками)
		insert_vertex: function(latlng) {
			var latlngs= this.getLatLngs();
			for (var i= 0; i < latlngs.length-1; i++)
			{
				var p0= latlngs[i];
				var p1= latlngs[i+1];
				if (((p0.lat >= latlng.lat && latlng.lat >= p1.lat) || (p0.lat <= latlng.lat && latlng.lat <= p1.lat)) &&
					((p0.lng >= latlng.lng && latlng.lng>= p1.lng) || (p0.lng <= latlng.lng && latlng.lng <= p1.lng)))
				{
					var d0= p0.distanceTo(p1);
					var d1= latlng.distanceTo(p0) + latlng.distanceTo(p1);
					if (Math.abs(d0 - d1) < 0.3)
					{// нашли 2 точки
						latlngs.splice(i+1, 0, latlng);
						this.setLatLngs(latlngs);
						return i+1;
					}
				}
			}
			return undefined;
		}
	});
	L.fiberline= function(latlngs, options) {
		return new L.fiberLine(latlngs, options);
	};
	//
	// Маркер для редактирования ВОЛС
	L.fiberMarker= L.Marker.extend({
		options: {
			icon: L.divIcon({iconSize: [10, 10]}),
			draggable: true
		},
		
		initialize: function (latlng, options) {
			L.Util.setOptions(this, options);
			L.Marker.prototype.initialize.call(this, latlng, this.options);
		}
	});
	L.fibermarker= function(latlng, options) {
		return new L.fiberMarker(latlng, options);
	};
	//

	
	//
	// найти начало (или конец) ВОЛС ближайший к заданной точке "latlng"
	L.closest_end= function(latlng, options, map){
		//
		var min_distance= undefined; // дистанция в метрах до ближайшего конца
		//
		var closest= {
			distance: undefined, 	// дистанция в пикселах до найденной точки
			line: undefined, 		// найденная линия
			latlng: undefined,		// координаты точки
			latlng_index: undefined	// индекс точки в массиве точек
		};
		//
		var layers= [];
		if (options != undefined && options.line != undefined) layers= [options.line];
		else layers= map.fg.line.getLayers();
		//
		$.each(layers, function(k, layer){
			if (layer instanceof L.Polyline)
			{// если слой - полилиния
				var latlngs= layer.getLatLngs();
				if (latlngs.length > 1)
				{
					var index_arr= [0, latlngs.length-1];
					for (var i= 0; i < index_arr.length; i++)
					{
						var distance= map.distance(latlngs[index_arr[i]], latlng);
						if ((distance < min_distance || min_distance == undefined)
							&& layer != map.new.line)
						{
							closest.line= layer;
							closest.latlng= latlngs[index_arr[i]];
							closest.latlng_index= index_arr[i];
							min_distance= distance;
						}
					}
				}
			}
		});
		//
		if (closest.latlng != undefined)
		{// вычисляем расстояние до найденной точки в пикселях
			var p1= map.latLngToLayerPoint(latlng);
			var p2= map.latLngToLayerPoint(closest.latlng);
			closest.distance= p1.distanceTo(p2);
		}else return undefined;
		//
		return closest;
	}
	//
	// найти вершину ВОЛС ближайшую к заданной точке "latlng"
	L.closest_vertex= function(latlng, options, map){
		var min_distance= undefined; // дистанция в метрах до ближайшей вершины
		//
		var closest= {
			distance: undefined, 	// дистанция в пикселах до найденной точки
			line: undefined, 		// найденная линия
			latlng: undefined,		// координаты точки
			latlng_index: undefined	// индекс точки в массиве точек
		};
		//
		var layers= [];
		if (options != undefined && options.line != undefined) layers= [options.line];
		else layers= map.fg.line.getLayers();
		//
		$.each(layers, function(k, layer){
			if (layer instanceof L.Polyline)
			{// если слой - полилиния
				var latlngs= layer.getLatLngs();
				if (latlngs.length > 1)
				{
					for (var i= 0; i < latlngs.length; i++)
					{
						var distance= map.distance(latlngs[i], latlng);
						if ((distance < min_distance || min_distance == undefined)
							&& layer != map.new.line)
						{
							closest.line= layer;
							closest.latlng= latlngs[i];
							closest.latlng_index= i;
							min_distance= distance;
						}
					}
				}
			}
		});
		//
		if (closest.latlng != undefined)
		{// вычисляем расстояние до найденной точки в пикселях
			var p1= map.latLngToLayerPoint(latlng);
			var p2= map.latLngToLayerPoint(closest.latlng);
			closest.distance= p1.distanceTo(p2);
		}else return undefined;
		//
		return closest;
	}
	// 
	// найти ближайшую точку на ВОЛС к заданной точке "latlng"
	L.closest_point= function(latlng, options, map) {
		//
		var closest_point= undefined; // ближайшая точка на полилинии
		var pointer_point= map.latLngToLayerPoint(latlng);
		//
		var closest= {
			distance: undefined, // дистанция в пикселах до найденной точки
			line: undefined,
			latlng: undefined
		};
		//
		var layers= [];
		if (options != undefined && options.line != undefined) layers= [options.line];
		else layers= map.fg.line.getLayers();
		//
		$.each(layers, function(k, layer){
			if (layer instanceof L.Polyline)
			{// если слой - полилиния
				var p= layer.closestLayerPoint(pointer_point);
				if (p) {						
					var distance= p.distanceTo(pointer_point);
					if (distance < closest.distance || closest.distance == undefined)
					{
						closest.line= layer;
						closest.distance= distance;
						closest_point= p;
					}
				}
			}
		});
		//
		if (closest_point != undefined)
		{
			closest.latlng= map.layerPointToLatLng(closest_point);
		}else return undefined;
		//
		return closest;
	}
	//
	// найти узел (центр) ближайший к заданной точке "latlng"
	L.closest_node= function(latlng, options, map){
		//
		var min_distance= undefined; // дистанция в метрах до ближайшего центра
		//
		var closest= {
			distance: undefined, // дистанция в пикселах до найденной точки
			node: undefined,	// найденный узел
			latlng: undefined	// координаты узла
		};
		var node_type_id= undefined;
		if (options != undefined) node_type_id= options.node_type_id;
		//
		map.fg.node.eachLayer(function(layer){
			if (layer instanceof L.Marker)
			{// если слой - маркер
				var _node_type_id= layer.options.node_type_id;
				var ok= false;
				if (node_type_id == undefined) ok= true;
				else $.each(node_type_id, function(i,v){// проверяем что узел соответствует заданным типам узлов
					if (_node_type_id == v) {ok= true; return false;}
				});
				if (!ok) return;
				//
				var latlng_= layer.getLatLng();
				var distance= map.distance(latlng_, latlng);
				if (distance < min_distance || min_distance == undefined)
				{
					closest.node= layer;
					closest.latlng= latlng_;
					min_distance= distance;
				}
			}
		});
		//
		if (closest.latlng != undefined)
		{// вычисляем расстояние до найденной точки в пикселях
			var p1= map.latLngToLayerPoint(latlng);
			var p2= map.latLngToLayerPoint(closest.latlng);
			closest.distance= p1.distanceTo(p2);
		}else return undefined;
		//
		return closest;
	}
	//
	// найти ближайшую точку на ВОЛС к заданной точке "latlng"
	// порядок и режимы поиска задаются в "closest_type" [{'mode': xxx, 'max_distance': xxx}]
	L.closest= function(latlng, closest_type, map) {
		//
		if (closest_type != undefined)
			for (var i= 0; i < closest_type.length; i++)
			{
				var ct= closest_type[i];
				var c= undefined;
				//
				switch (ct.mode)
				{
					case 'end':	{
						c= L.closest_end(latlng, ct.options, map);
						break;
					}
					case 'vertex': {
						c= L.closest_vertex(latlng, ct.options, map);
						break;
					}
					case 'point': {
						c= L.closest_point(latlng, ct.options, map);
						break;
					}
					case 'node': {
						c= L.closest_node(latlng, ct.options, map);
						break;
					}
				}
				//
				if (c != undefined)
				{
					var max_distance= ct.max_distance;
					if (max_distance == undefined) max_distance= DEFAULT_CLOSEST_DISTANCE;
					if (c.latlng != undefined && c.distance < max_distance) {
						c.mode= ct.mode;
						return c;
					}
				}
			}
		//
		return undefined;
	}
	//
	// найти узел на карте по идентификатору из БД
	L.get_node_by_id= function(node_id, options, map) {
		var node_type_id= undefined;
		if (options != undefined) node_type_id= options.node_type_id;
		//
		var node= undefined;
		//
		for (var i in map.fg.node._layers) {
            var layer= map.fg.node._layers[i];
			if (layer instanceof L.Marker)
			{// если слой - маркер
				var _node_type_id= layer.options.node_type_id;
				var ok= false;
				if (node_type_id == undefined) ok= true;
				else $.each(node_type_id, function(i,v){// проверяем что узел соответствует заданным типам узлов
					if (_node_type_id == v) {ok= true; return false;}
				});
				if (!ok) continue;
				//
				if (layer.options.id == node_id) {// нашли узел
					node= layer;
					break; // выходим
				}
			}
		}
		//
		return node;
	}
	//
	// найти линию ВОЛС на карте по идентификатору из БД
	L.get_line_by_id= function(line_id, options, map) {
		//
		var line= undefined;
		//
		for (var i in map.fg.line._layers) {
            var layer= map.fg.line._layers[i];
			if (layer instanceof L.Polyline)
			{// если слой - полилиния
				if (layer.options.id == line_id) {// нашли линию
					line= layer;
					break; // выходим
				}
			}
		}
		//
		return line;
	}
	
}, window));

//
//
//


+function ($) {
	'use strict';
	
	// типы узлов 
	const NODE_CABLE_BOX=     101; // кабельная муфта
	const NODE_MOUNT=     	  102; // узел связи
	const NODE_PONBOX=        103; // PON-бокс
	const NODE_CABLE_MARGIN=  201; // запас кабеля (кольцо)
	const NODE_SUPPORT=       301; // опора
	const NODE_FINISH=        401; // конечная точка линии связи (абонент)
	// классы узлов (тип узла / 100)
    const NC_JOIN=			1; // кабельная муфта / узел
    const NC_MARGIN=      	2; // запас кабеля (кольцо)
    const NC_SUPPORT=     	3; // опоры
    const NC_END=         	4; // конечная точка линии связи (абонент,МКД,итд)
	// режимы работы со схемой
	const M_VIEW=			0; // режим просмотра схемы ВОЛС
	const M_NEW_CABLE=		10; // добавление новой ВОЛС (выбор начальной точки)
	const M_DRAW_CABLE=		11; // добавление новой ВОЛС (рисование)
	const M_NEW_BOX=		20; // добавление новой кабельной муфты
	const M_NEW_MOUNT=		21; // добавление нового узла связи
	const M_NEW_PONBOX=		23; // добавление нового PON-бокса
	const M_NEW_MARGIN=		30; // добавление нового кольца (запас кабеля)
	const M_NEW_HOUSE=		40; // добавление новой точки подключения абонента (дом)
	const M_NEW_SUPPORT=	50; // добавление новой опоры для кабеля (столб)
	const M_EDIT=			1000; // режим редактирования позиций точек ВОЛС и узлов
	const M_SELECT=			1001; // режим выделения объектов ВОЛС
	const M_EDIT_PLUS=		1002; // --//-- (добавление точек)
	const M_EDIT_MINUS=		1003; // --//-- (удаление точек)
	const M_DELETE=			2000; // режим элементов схемы (ВОЛС и узлов)
	//
	$.ctl.fiber_map_page= function()
	{
		var div= $(this);
		var wnd= div.closest('.window');
		//var map_id= div.attr('map_id');
		//
		//
		// создаем карту
		var map= L.map('fiber_map', {
			//
			parent: div,
			map_id: div.attr('map_id'),
			//
			zoomControl: false,
			attributionControl: false,
			zoomDelta: 0.5,
			zoomSnap: 0.5,
			autoupdate_period: 15000, // периодичность обновления карты (уровни сигналов) (миллисекунды)
			last_update: Date.now(), // время последнего обновления карты
			// настройки отображения ВОЛС
			line_color: {} // чсло_волокон -> цвет
 		});
		// добавляем слои для элементов карты(схемы)
		map.fg= {};
		$.each(['marker',	// слой маркеров и вспомогательных линий
				'line',		// слой ВОЛС
				'node',		// слой узлов
				'geolocation' // слой маркера текущей геолокации
			   ], function(i,v){map.fg[v]= L.featureGroup().addTo(map);});
		map.button_title= JSON.parse(div.attr('button_title'));
		//
		// добавляем маркеры
		map.marker= {};
		map.marker.circle= L.circleMarker([0, 0], {radius: 10});
		map.marker.line= undefined; // линия, отображающая рисуемый в данный момент сегмент ВОЛС
		// отобразить "circle" маркер
		map.marker.circle.show= function(){
			map.marker.circle.setLatLng([0,0]);
			map.fg.marker.addLayer(map.marker.circle);
			map.fg.marker.bringToFront(); // перемещаем слой с маркерами наверх
			//
			L.DomUtil.addClass(map._container,'crosshair-cursor-enabled');
		}
		// скрыть "circle" маркер
		map.marker.circle.hide= function(){
			map.fg.marker.removeLayer(map.marker.circle);
			//
			L.DomUtil.removeClass(map._container,'crosshair-cursor-enabled');
		}
		// маркер текущей геолокации
		map.marker.geolocation= L.circleMarker([0, 0], {radius: 12, color: 'red', fillColor: 'red', fillOpacity: '0.5'});
		// отобразить "geolocation" маркер
		map.marker.geolocation.show= function(){
			map.marker.geolocation.setLatLng([0,0]);
			map.fg.geolocation.addLayer(map.marker.geolocation);
			map.fg.geolocation.bringToFront(); // перемещаем слой с маркером наверх
		}
		// скрыть "geolocation" маркер
		map.marker.geolocation.hide= function(){
			map.fg.geolocation.removeLayer(map.marker.geolocation);
		}
		// рамка выделения объектов
		map.marker.select= L.rectangle([[0,0],[0,0]], {weight: 2, dashArray: '10, 5'});
		// отобразить "select" маркер
		map.marker.select.show= function(){
			map.marker.select.setLatLngs([[0,0],[0,0]]);
			map.fg.marker.addLayer(map.marker.select);
			map.fg.marker.bringToFront(); // перемещаем слой с маркером наверх
		}
		// скрыть "select" маркер
		map.marker.select.hide= function(){
			map.fg.marker.removeLayer(map.marker.select);
		}
		//
		map.marker.tooltip= L.circleMarker([0, 0], {radius: 0});
		map.fg.marker.addLayer(map.marker.tooltip);
		map.marker.tooltip.bindTooltip('', {direction: 'right', offset: L.point(10,0), sticky: true});
		map.tooltip_template= {
			line: $('[name="line_tooltip_template"]', div),
			node: $('[name="node_tooltip_template"]', div)
		};
		
		//
		// добавляем свойства для хранения новых элементов схемы
		map.new= {};
		$.each([
				'line',		// новая(рисуемая в данный момент) ВОЛС
				'node'		// новый узел
		], function(i,v){map.new[v]= undefined;});
		//
		// добавляем свойства для хранения выбранных элементов схемы
		map.selected= {};
		$.each([
				'line',		// новая(рисуемая в данный момент) ВОЛС
				'node'		// новый узел
		], function(i,v){map.selected[v]= undefined;});
		//
		// добавляем кнопки управления
		map.btn= {};
		map.btn.settings= L.easyButton({ // настройки отображения схемы ВОЛС
			position: 'topright',
			states: [{
					icon: 'fa-cog',
					title: map.button_title['settings'],
					onClick: function(btn, map){
						// открываем новое окно, загружаем в него данные
						wnd.wm('open', {
							params: {'wnd_id': 'map_settings', 'map': map},
							content: $.exec({'method': 'bl_fiber.map.map_settings_form.get',
										   'params': {'map': {'id': map.options.map_id}}}).html
						});
					}
			}]
		});
		map.btn.print= L.easyButton({ // настройки отображения схемы ВОЛС
			position: 'topright',
			states: [{
					icon: 'fa-print',
					title: map.button_title['print'],
					onClick: function(btn, map){
						/*
						L.control.browserPrint().addTo(map);
						//var modeToUse = L.control.browserPrint.mode('Landscape', 'Landscape Custom', 'A3', undefined, true);
						var modeToUse = L.control.browserPrint.mode.auto();
						map.printControl.print(modeToUse);
						*/
						
						var fiber_map_page= $('[ctl="fiber_map_page"]');
						var vhex= $('meta[name=application-name]').attr('data-vhex');
						//
						var fiber_map= $('#fiber_map', fiber_map_page)[0];
						var mw= fiber_map.clientWidth;
						var mh= fiber_map.clientHeight;
						//
						var w= window.open('', '_blank', 'width=1000,height=700,scrollbars=no,menubar=no,toolbar=no,location=no,status=no,titlebar=no');
						$.get('/templates/common/lib/leaflet/leaflet.css?'+vhex, function (data0) {
							$.get('/templates/common/css/main.css?'+vhex, function (data1) {
								$.get('/templates/bl_fiber/_css/fiber_map.css?'+vhex, function (data2) {
									$.get('/templates/bl_fiber/_css/fiber_node_marker.css?'+vhex, function (data3) {
									w.document.write('<html><head><style type="text/css">');
									w.document.write(data0);
									w.document.write('</style><style type="text/css">');
									w.document.write(data1);
									w.document.write('</style><style type="text/css">');
									w.document.write(data2);
									w.document.write('</style><style type="text/css">');
									w.document.write(data3);
									w.document.write('</style></head><body><div  style="position:absolute;left:0;top:0;width:'+mw+'px;height:'+mh+'px">');
									w.document.write(fiber_map_page[0].outerHTML);
									w.document.write('</div></body></html>');
									w.print();
									w.close();
									});
								});
							});
						});
					}
			}]
		});
		L.easyBar([map.btn.settings, map.btn.print], {position: 'topright'}).addTo( map );
		//
		map.btn.zoom_in= L.easyButton({ // масштабирование карты (приближение)
			position: 'topright',
			states: [{
					icon: 'fa-plus',
					title: map.button_title['zoom_in'],
					onClick: function(btn, map){
						map.zoomIn();
					}
			}]
		});
		map.btn.zoom_out= L.easyButton({ // масштабирование карты (удаление)
			position: 'topright',
			states: [{
					icon: 'fa-minus',
					title: map.button_title['zoom_out'],
					onClick: function(btn, map){
						map.zoomOut();
					}
			}]
		});
		//
		L.easyBar([map.btn.zoom_in, map.btn.zoom_out], {position: 'topright'}).addTo( map );
		//
		map.btn.locate= L.easyButton({ // кнопка позиционирования карты в текущую позицию GPS
			position: 'topright',
			states: [{
					icon: 'fa-location-arrow',
					title: map.button_title['locate'],
					onClick: function(btn, map){
						map.locate({}); // геолокация
						map.location_set_view= true;
					}
			}]
		}).addTo( map );
		map.btn.cable= L.easyButton({ // кнопка добавления новой ВОЛС
			position: 'topright',
			states: [{
						stateName: 'start',
						title: map.button_title['cable_start'],
						icon: 'control-icon leaflet-icon-cable',
						onClick: function(btn, map){
							//
							map.mode= M_NEW_CABLE;
						}
					},
					{
						stateName: 'stop',
						title: map.button_title['cable_stop'],
						icon: 'control-icon leaflet-icon-cable active',
						onClick: function(btn, map){
							//
							map.mode= M_VIEW;
						}
					}
					//
			]
		});
		map.btn.box= L.easyButton({ //
			position: 'topright',
			states: [{
						stateName: 'start',
						icon: 'control-icon leaflet-icon-box',
						title: map.button_title['box_start'],
						onClick: function(btn, map){
							//
							map.mode= M_NEW_BOX;
						}
					},
					{
						stateName: 'stop',
						title: map.button_title['box_stop'],
						icon: 'control-icon leaflet-icon-box active',
						onClick: function(btn, map){
							//
							map.mode= M_VIEW;
						}
					}
					//
			]
		})
		map.btn.ponbox= L.easyButton({ //
			position: 'topright',
			states: [{
						stateName: 'start',
						icon: 'control-icon leaflet-icon-ponbox',
						title: map.button_title['ponbox_start'],
						onClick: function(btn, map){
							//
							map.mode= M_NEW_PONBOX;
						}
					},
					{
						stateName: 'stop',
						title: map.button_title['ponbox_stop'],
						icon: 'control-icon leaflet-icon-ponbox active',
						onClick: function(btn, map){
							//
							map.mode= M_VIEW;
						}
					}
					//
			]
		})
		map.btn.mount= L.easyButton({ //
			position: 'topright',
			states: [{
						stateName: 'start',
						icon: 'control-icon leaflet-icon-mount',
						title: map.button_title['mount_start'],
						onClick: function(btn, map){
							//
							map.mode= M_NEW_MOUNT;
						}
					},
					{
						stateName: 'stop',
						title: map.button_title['mount_stop'],
						icon: 'control-icon leaflet-icon-mount active',
						onClick: function(btn, map){
							//
							map.mode= M_VIEW;
						}
					}
					//
			]
		})
		map.btn.margin= L.easyButton({ //
			position: 'topright',
			states: [{
						stateName: 'start',
						title: map.button_title['margin_start'],
						icon: 'control-icon leaflet-icon-margin',
						onClick: function(btn, map){
							//
							map.mode= M_NEW_MARGIN;
						}
					},
					{
						stateName: 'stop',
						title: map.button_title['margin_stop'],
						icon: 'control-icon leaflet-icon-margin active',
						onClick: function(btn, map){
							//
							map.mode= M_VIEW;
						}
					}
					//
			]
		});
		map.btn.house= L.easyButton({ //
			position: 'topright',
			states: [{
						stateName: 'start',
						title: map.button_title['house_start'],
						icon: 'control-icon leaflet-icon-house',
						onClick: function(btn, map){
							//
							map.mode= M_NEW_HOUSE;
						}
					},
					{
						stateName: 'stop',
						title: map.button_title['house_stop'],
						icon: 'control-icon leaflet-icon-house active',
						onClick: function(btn, map){
							//
							map.mode= M_VIEW;
						}
					}
					//
			]
		});
		map.btn.support= L.easyButton({ //
			position: 'topright',
			states: [{
						stateName: 'start',
						title: map.button_title['support_start'],
						icon: 'control-icon leaflet-icon-support',
						onClick: function(btn, map){
							//
							map.mode= M_NEW_SUPPORT;
						}
					},
					{
						stateName: 'stop',
						title: map.button_title['support_stop'],
						icon: 'control-icon leaflet-icon-support active',
						onClick: function(btn, map){
							//
							map.mode= M_VIEW;
						}
					}
					//
			]
		});
		//
		L.easyBar([map.btn.cable, map.btn.box, map.btn.ponbox, map.btn.mount, map.btn.margin, map.btn.house, map.btn.support], 
				  {position: 'topright'}).addTo( map );
		//
		map.btn.edit= L.easyButton({ //
			position: 'topright',
			states: [{
						stateName: 'start',
						title: map.button_title['edit_start'],
						icon: 'control-icon leaflet-icon-edit',
						onClick: function(btn, map){
							//
							map.mode= M_EDIT;
						}
					},
					{
						stateName: 'stop',
						title: map.button_title['edit_stop'],
						icon: 'control-icon leaflet-icon-edit active',
						onClick: function(btn, map){
							//
							map.mode= M_VIEW;
						}
					}
					//
			]
		});
		map.btn.edit_plus= L.easyButton({ //
			position: 'topright',
			states: [{
						stateName: 'start',
						title: map.button_title['edit_plus_start'],
						icon: 'control-icon leaflet-icon-edit_plus',
						onClick: function(btn, map){
							//
							map.mode= M_EDIT_PLUS;
						}
					},
					{
						stateName: 'stop',
						title: map.button_title['edit_plus_stop'],
						icon: 'control-icon leaflet-icon-edit_plus active',
						onClick: function(btn, map){
							//
							map.mode= M_VIEW;
						}
					}
					//
			]
		});
		map.btn.edit_minus= L.easyButton({ //
			position: 'topright',
			states: [{
						stateName: 'start',
						title: map.button_title['edit_minus_start'],
						icon: 'control-icon leaflet-icon-edit_minus',
						onClick: function(btn, map){
							//
							map.mode= M_EDIT_MINUS;
						}
					},
					{
						stateName: 'stop',
						title: map.button_title['edit_minus_stop'],
						icon: 'control-icon leaflet-icon-edit_minus active',
						onClick: function(btn, map){
							//
							map.mode= M_VIEW;
						}
					}
					//
			]
		});
		map.btn.select= L.easyButton({ //
			position: 'topright',
			states: [{
						stateName: 'start',
						title: map.button_title['select_start'],
						icon: 'control-icon leaflet-icon-select',
						onClick: function(btn, map){
							//
							map.mode= M_SELECT;
						}
					},
					{
						stateName: 'stop',
						title: map.button_title['select_stop'],
						icon: 'control-icon leaflet-icon-select active',
						onClick: function(btn, map){
							//
							map.mode= M_VIEW;
						}
					}
					//
			]
		});
		map.btn.delete= L.easyButton({ //
			position: 'topright',
			states: [{
						stateName: 'start',
						title: map.button_title['delete_start'],
						icon: 'control-icon leaflet-icon-delete',
						onClick: function(btn, map){
							//
							map.mode= M_DELETE;
						}
					},
					{
						stateName: 'stop',
						title: map.button_title['delete_stop'],
						icon: 'control-icon leaflet-icon-delete active',
						onClick: function(btn, map){
							//
							map.mode= M_VIEW;
						}
					}
					//
			]
		});
		//
		L.easyBar([map.btn.edit, map.btn.edit_plus, map.btn.edit_minus, map.btn.select, map.btn.delete], {position: 'topright'}).addTo( map );
		//
		// обработчики
		//
		map.handler= {}
		// обработчик начала перемещения маркера (при редактировании ВОЛС)
		map.handler.marker_movestart= function(e){}
		// обработчик перемещения маркера (при редактировании ВОЛС)
		map.handler.marker_move= function(e){
			var marker= e.target;
			var line= marker.options.line;
			var vertex= marker.options.vertex;
			//
			vertex.lat= e.latlng.lat;
			vertex.lng= e.latlng.lng;
			//
			line.redraw();
		}
		// обработчик окончания перемещения маркера (при редактировании ВОЛС)
		map.handler.marker_moveend= function(e){
			// обновляем координаты ВОЛС в БД
			var marker= e.target;
			var line= marker.options.line;
			var m= marker._map;
			//
			m.save_line(line, {update_latlngs_only: true});
		}
		// обработчик клика мышкой на маркере (при редактировании ВОЛС)
		map.handler.marker_click= function(e){
			//
			var marker= e.target;
			var line= marker.options.line;
			var m= marker._map;
			//
			if (m.mode == M_EDIT_MINUS)
			{
				var latlng= marker.getLatLng();
				var latlngs= line.getLatLngs();
				if (latlngs.length > 2) {
					if (latlngs.length <= 4 && latlngs[0] == latlngs[latlngs.length-1]) // доп проверка для кольца
						return;
					// удаляем выбранную точку
					var vertex_removed= false;
					$.each(latlngs, function(i, v){
						if (v.equals(latlng)) {latlngs.splice(i, 1); vertex_removed= true; return false;}
					});
					if (vertex_removed)
					{
						line.setLatLngs(latlngs);
						// удаляем маркер со схемы
						marker.removeFrom(m.fg.marker);
						// обновляем координаты ВОЛС в БД
						m.save_line(line, {update_latlngs_only: true});
					}
				}
			}
		}
		// обработчик начала перемещения узла (при редактировании ВОЛС)
		map.handler.node_movestart= function(e){
			var node= e.target;
			var latlng= node.getLatLng();
			node.options.latlng= latlng;
		}
		// обработчик перемещения узла (при редактировании ВОЛС)
		map.handler.node_move= function(e){
			var node= e.target;
			var latlng= node.getLatLng();
			var latlng_= node.options.latlng;
			//
			if (latlng_ != undefined){
				latlng_.lat= latlng.lat;
				latlng_.lng= latlng.lng;
				if (latlng_.line != undefined){
					$.each(latlng_.line, function(i, line){
						line.redraw();
					});
				}
			}
		}
		// обработчик окончания перемещения узла (при редактировании ВОЛС)
		map.handler.node_moveend= function(e){
			var node= e.target;
			var latlng_= node.options.latlng;
			if (latlng_ != undefined) node.setLatLng(latlng_);
			var m= node._map;
			// сохраняем данные в БД
			m.save_node(node, {update_latlngs_only: true});
			if (latlng_ != undefined && latlng_.line != undefined)
			$.each(latlng_.line, function(i, line){
				m.save_line(line, {update_latlngs_only: true});
			});
		}
		// обработчик "mousedown" на схеме ВОЛС
		map.on('mousedown', function(e) {
			var m= this;
			var latlng= e.latlng;
			//
			switch (m.mode){
				case M_SELECT:
				{
					map.marker.select.start_latlng= latlng;
					map.marker.select.setBounds(L.latLngBounds(latlng, latlng));
					map.marker.select.show();
					//
					break;
				}
			}
		});
		// обработчик "mouseup" на схеме ВОЛС
		map.on('mouseup', function(e) {
			var m= this;
			var latlng= e.latlng;
			//
			switch (m.mode){
				case M_SELECT:
				{
					//map.marker.select.end_latlng= latlng;
					// открываем новое окно, загружаем в него данные
					wnd.wm('open', {
						params: {'wnd_id': 'selection_edit'},
						content: $.exec({'method': 'bl_fiber.map.map_selection_edit_form.get',
									   'params': {'map_id': m.options.map_id}}).html
					});
					//
					break;
				}
			}
		});
		// обработчик "mousemove" на схеме ВОЛС
		map.on('mousemove', function(e){
			//
			var m= this;
			var latlng= e.latlng;
			var circle_latlng= [0,0];
			var ct_node_options= {'node_type_id': [NODE_CABLE_BOX, NODE_FINISH]};
			//
			var closest_type= undefined;
			//
			if (m.mode == M_NEW_CABLE || m.mode == M_DRAW_CABLE)
				closest_type= [{'mode': 'node', 'options': ct_node_options}, {'mode': 'end'}];
			else if (m.mode == M_NEW_BOX)
				closest_type= [{'mode': 'end'}, {'mode': 'vertex'}, {'mode': 'point'}];
			else if (m.mode == M_NEW_PONBOX)
				closest_type= [{'mode': 'end'}, {'mode': 'vertex'}, {'mode': 'point'}];
			else if (m.mode == M_NEW_MOUNT)
				closest_type= [{'mode': 'end'}, {'mode': 'vertex'}, {'mode': 'point'}];
			else if (m.mode == M_NEW_MARGIN)
				closest_type= [{'mode': 'end'}, {'mode': 'vertex'}, {'mode': 'point'}];
			else if (m.mode == M_NEW_HOUSE)
				closest_type= [{'mode': 'end'}];
			else if (m.mode == M_NEW_SUPPORT)
				closest_type= [{'mode': 'node', 'mode': 'end'}, {'mode': 'vertex'}, {'mode': 'point'}];
			else if (m.mode == M_EDIT_PLUS)
				closest_type= [{'mode': 'vertex'}, {'mode': 'point'}];
			else if (m.mode == M_DELETE)
				closest_type= [{'mode': 'node'}, {'mode': 'point'}];
			else if (m.mode == M_VIEW)
				closest_type= [{'mode': 'node'}, {'mode': 'point'}];
			else if (m.mode == M_SELECT)
				{}
			else return;
				
			// ищем ближайшие точки ВОЛС			
			var closest= L.closest(latlng, closest_type, m);
			if (closest != undefined)
			{
				latlng= closest.latlng;
				circle_latlng= latlng;
			}
			//
			switch (m.mode){
				case M_NEW_CABLE:
				{
					m.marker.circle.setLatLng(circle_latlng);
					//
					break;
				}
				case M_DRAW_CABLE:
				{
					if (m.new.line != undefined)
					{
						var latlngs= m.marker.line.getLatLngs();
						if (latlngs.length == 2) {
							latlngs[1]= latlng;
							m.marker.line.setLatLngs(latlngs);
							m.marker.circle.setLatLng(circle_latlng);
						}
					}
					//
					break;
				}
				case M_NEW_BOX:
				case M_NEW_PONBOX:
				case M_NEW_MOUNT:
				case M_NEW_MARGIN:
				case M_NEW_HOUSE:
				case M_NEW_SUPPORT:
				{
					m.marker.circle.setLatLng(circle_latlng);
					//
					break;
				}
				case M_EDIT_PLUS:
				{
					if (closest != undefined && closest.mode == 'vertex') circle_latlng= [0, 0];
					m.marker.circle.setLatLng(circle_latlng);
					break;
				}
				case M_DELETE:
				{
					if (closest != undefined && closest.mode == 'point')
					{
						if (m.selected.line != undefined && m.selected.line != closest.line)
							{
								m.selected.line.setStyle({color: m.selected.line.options._color}); 
							 	m.selected.line.options._color= undefined;
							 	m.selected.line= undefined;
							}
						m.selected.line= closest.line;
						if (m.selected.line.options._color == undefined)
							m.selected.line.options._color= m.selected.line.options.color;
						m.selected.line.setStyle({color: 'red'});
					}
					else
					{
						if (m.selected.line != undefined) {
							m.selected.line.options.color= m.selected.line.options._color;
							m.selected.line.options._color= undefined;
							m.selected.line.setStyle(m.selected.line.options); m.selected.line= undefined;
						}
					}
					break;
				}
				case M_SELECT:
				{
					if (m.marker.select != undefined && m.marker.select.start_latlng != undefined) {
						m.marker.select.setBounds(L.latLngBounds(m.marker.select.start_latlng, latlng));
					}
					break;
				}
				case M_VIEW:
				{
					if (closest != undefined && closest.mode == 'point')
					{
						if (m.selected.line != undefined && m.selected.line != closest.line)
							{
								m.selected.line.setStyle({color: m.selected.line.options._color}); 
							 	m.selected.line.options._color= undefined;
							 	m.selected.line= undefined;
							}
						m.selected.line= closest.line;
						if (m.selected.line.options._color == undefined)
							m.selected.line.options._color= m.selected.line.options.color;
						m.selected.line.setStyle({color: 'yellow'});
						m.selected.line.bringToFront();
						//
						// добавляем информацию о ВОЛС
						var tmpl= m.tooltip_template.line;
						var latlngs= m.selected.line.getLatLngs();
						var nodes= [];
						if (latlngs.length > 0 && latlngs[0].node != undefined)
							nodes.push(latlngs[0].node);
						if (latlngs.length > 1 && latlngs[latlngs.length-1].node != undefined)
							nodes.push(latlngs[latlngs.length-1].node);
						$('.node', tmpl).text('');
						$.each(nodes, function(i, node){
							var el= $('[name="node'+i+'"]', tmpl);
							var s= node.options.num;
							if (node.options.name) {
								s+= ' ('+node.options.name+')';
							}
							el.text(s);
						});
						$('[name="fiber_count"]', tmpl).text(m.selected.line.options.fiber_count != undefined?m.selected.line.options.fiber_count:'-');
						var line_type_name= '-';
						if (m.selected.line.options.line_type_id && 
							m.options.line_type[m.selected.line.options.line_type_id] != undefined) {
							line_type_name= m.options.line_type[m.selected.line.options.line_type_id].name;
						}
						$('[name="line_type"]', tmpl).text(line_type_name);
						//
						m.marker.tooltip.setTooltipContent(tmpl.html());
						m.marker.tooltip.openTooltip(latlng);
						//
						L.DomUtil.addClass(m._container,'pointer-cursor-enabled');
						break;
					}
					else if (closest != undefined && closest.mode == 'node')
					{
						if (m.getZoom() < 17) {
							if ((closest.node.options.num!=undefined && closest.node.options.num.length != 0) ||
								closest.node.options.name != 0 ||
								closest.node.options.comment != 0)
							{
								// добавляем информацию об узле
								var tmpl= m.tooltip_template.node;
								//
								$('[name="num"]', tmpl).text(closest.node.options.num!=undefined?closest.node.options.num:'');
								$('[name="name"]', tmpl).text(closest.node.options.name!=undefined?closest.node.options.name:'');
								var comment= $('<p>'+
									(closest.node.options.comment!=undefined?closest.node.options.comment:'')+
									'</p>').text().replace(/\n/g,'<br>');
								$('[name="comment"]', tmpl).html(comment);
								//
								m.marker.tooltip.setTooltipContent(tmpl.html());
								m.marker.tooltip.openTooltip(latlng);
								//
								L.DomUtil.addClass(m._container,'pointer-cursor-enabled');
								//
								if (m.selected.line != undefined) { // снимаем выделение с линии
									m.selected.line.options.color= m.selected.line.options._color;
									m.selected.line.options._color= undefined;
									m.selected.line.setStyle(m.selected.line.options); m.selected.line= undefined;
								}
								//
								break;
							}
						}
					}
					//
					if (closest == undefined || closest.mode != 'point')
					{
						if (m.selected.line != undefined) {
							m.selected.line.options.color= m.selected.line.options._color;
							m.selected.line.options._color= undefined;
							m.selected.line.setStyle(m.selected.line.options); m.selected.line= undefined;
						}
					}
					//
					m.marker.tooltip.closeTooltip();
					L.DomUtil.removeClass(m._container,'pointer-cursor-enabled');
					//
					break;
				}
			}
			//
		});
		// обработчик "click" на схеме ВОЛС
		map.on('click', function(e){
			//
			var m= this;
			var latlng= e.latlng;
			var closest_type= undefined;
			//
			if (m.mode == M_NEW_CABLE || m.mode == M_DRAW_CABLE)
				closest_type= [{'mode': 'node'}, {'mode': 'end'}];
			else if (m.mode == M_NEW_BOX)
				closest_type= [{'mode': 'node'}, {'mode': 'end'}, {'mode': 'vertex'}, {'mode': 'point'}];
			else if (m.mode == M_NEW_PONBOX)
				closest_type= [{'mode': 'node'}, {'mode': 'end'}, {'mode': 'vertex'}, {'mode': 'point'}];
			else if (m.mode == M_NEW_MOUNT)
				closest_type= [{'mode': 'node'}, {'mode': 'end'}, {'mode': 'vertex'}, {'mode': 'point'}];
			else if (m.mode == M_NEW_MARGIN)
				closest_type= [{'mode': 'node'}, {'mode': 'end'}, {'mode': 'vertex'}, {'mode': 'point'}];
			else if (m.mode == M_NEW_HOUSE)
				closest_type= [{'mode': 'node'}, {'mode': 'end'}, {'mode': 'vertex'}, {'mode': 'point'}];
			else if (m.mode == M_NEW_SUPPORT)
				closest_type= [{'mode': 'node'}, {'mode': 'end'}, {'mode': 'vertex'}, {'mode': 'point'}];
			else if (m.mode == M_EDIT_PLUS)
				closest_type= [{'mode': 'vertex'}, {'mode': 'point'}];
			else if (m.mode == M_DELETE)
				closest_type= [{'mode': 'node'}, {'mode': 'point'}];
			else if (m.mode == M_VIEW)
				closest_type= [{'mode': 'node'}, {'mode': 'point'}];
			
			// ищем ближайшие точки ВОЛС
			var closest= L.closest(latlng, closest_type, m);
			if (closest != undefined) latlng= closest.latlng;
			//
			switch (m.mode){
				case M_NEW_CABLE:
				{
					//
					var line_type_id= m.options.parent.find('select[name="line_type"]').val();
					var line_type= m.options.line_type[line_type_id];
					var line_color= m.options.line_color[+line_type.fiber_count];
					//
					if (closest != undefined)
					{
						if (closest.mode == 'node')
						{// подключаемся к кабельной муфте
							// проверяем тип узла (разрешено ли подключение к нему ВОЛС)
							var node_type_id= closest.node.options.node_type_id;
							var node_class= ( node_type_id / 100 ) | 0;
							var lines= closest.node.getLatLng().line;
							if (lines == undefined) lines= [];
							if (node_class == NC_JOIN ||
								(node_class == NC_END && lines.length == 0) || 
								(node_class == NC_SUPPORT)
							   )
							{
								// доп. код для корректного отображения параллельных линий
								if (lines.length == 1) {
									if (lines[0].options.offset_index == undefined
									    || lines[0].options.offset_index < 0) {
										lines[0].options.offset_index= 0;
									}
								}
								//
								var extend_line= false;
								if (node_class == NC_SUPPORT) {
									// проверяем: не заканчивается ли ВОЛС на данной опоре
									var closest_= L.closest(latlng, [{'mode': 'end'}], m);
									if (closest_ != undefined) {
										closest= closest_;
										latlng= closest.latlng;
										extend_line= true;
									}
								}
								if (!extend_line)
									m.new.line= L.fiberline([latlng], {line_type_id: line_type_id, 
																   color: line_color}).addTo(m.fg.line);
							}
							else return;
						}
						//
						if (closest.mode == 'end')
						{// продолжаем существующую полилинию
							if (closest.latlng_index == 0)
							{// продолжаем с начала существующей полилинии
								// "переворачиваем" порядок узлов в существующей полилинии
								closest.line.setLatLngs(closest.line.getLatLngs().reverse());
							}
							// продолжаем с конца существующей полилинии
							m.new.line= closest.line;
							//
							line_color= m.new.line.options.color;
						}
					}
					else
					{
						m.new.line= L.fiberline([latlng], {line_type_id: line_type_id, color: line_color}).addTo(m.fg.line);
					}
					//
					m.marker.line= L.fiberline([latlng, latlng], 
						{dashArray: '20 10', dashOffset: '10', color: line_color}).addTo(m.fg.marker);
					//
					m.mode= M_DRAW_CABLE;
					//
					break;
				}
				case M_DRAW_CABLE:
				{
					if (closest != undefined)
					{
						if (closest.mode == 'node')
						{// подключаемся к узлу
							// проверяем тип узла (разрешено ли подключение к нему ВОЛС)
							var node_type_id= closest.node.options.node_type_id;
							var node_class= ( node_type_id / 100 ) | 0;
							var lines= closest.node.getLatLng().line;
							if (lines == undefined) lines= [];
							if (node_class == NC_JOIN ||
								(node_class == NC_END && lines.length == 0) || 
							    (node_class == NC_SUPPORT))
							{
								// доп. код для корректного отображения параллельных линий
								if (lines.length == 1) {
									if (lines[0].options.offset_index == undefined
									    || lines[0].options.offset_index < 0) {
										lines[0].options.offset_index= 0;
									}
								}
								if (node_class == NC_JOIN || node_class == NC_SUPPORT)
								{// проверяем: не является ли начальный узел конечным (запрещаем создание "колец")
									var latlng_= m.new.line.getLatLngs()[0];
									if (latlng_.node == closest.node) return;
								}
								//
								var extend_line= false;
								if (node_class == NC_SUPPORT) {
									// проверяем: не заканчивается ли ВОЛС на данной опоре
									var closest_= L.closest(latlng, [{'mode': 'end'}], m);
									if (closest_ != undefined) {
										closest= closest_;
										latlng= closest.latlng;
										extend_line= true;
									}
								}
								if (!extend_line)
									m.new.line.addLatLng(latlng);
							}
							else return;
						}
						//
						if (closest.mode == 'end')
						{// соединяемся с существующей полилинией
							if (m.new.line.options.id)
							{// объединяем две части ВОЛС
								m.new.line.addLatLng(latlng);
								closest.line.options.merge_line= m.new.line;
							}
							else
							{// "прикрепляем" данные новой ВОЛС к существующей
								var latlngs0= m.new.line.getLatLngs();
								var latlngs1= closest.line.getLatLngs();
								//
								if (closest.latlng_index != 0)
								{// "переворачиваем" порядок узлов в существующей полилинии
									latlngs1= latlngs1.reverse();
								}
								$.merge(latlngs0, latlngs1);
								closest.line.setLatLngs(latlngs0);
							}
							m.new.line.removeFrom(m.fg.line);
							m.new.line= closest.line;
						}
						//
						if (((( node_type_id / 100 ) | 0) == NC_SUPPORT) && closest.mode == 'node') {
							m.marker.line.setLatLngs([latlng, latlng]); // продолжаем процесс рисования ВОЛС
						}
						else { // завершаем процесс рисования
							m.mode= M_VIEW;
						}
						//
					}
					else
					{
						m.new.line.addLatLng(latlng);
						m.marker.line.setLatLngs([latlng, latlng]);
					}
					//
					break;
				}
				case M_NEW_BOX:
				case M_NEW_PONBOX:
				case M_NEW_MOUNT:
				{
					var split_line= undefined;
					if (closest != undefined && closest.mode == 'node')
					{// проверяем тип узла
						var node_type_id= closest.node.options.node_type_id;
						var node_class= ( node_type_id / 100 ) | 0;
						if (node_class == NC_MARGIN || node_class == NC_SUPPORT) 
						{// заменяем узел "опора" или "запас кабеля" на "кабельную муфту"
							
							// установка муфты на опору через которую проходит более одного кабеля 
							// пока не реализовано (TODO! - диалог с выбором ВОЛС которые будут заведены в муфту)
							if (latlng.line != undefined && latlng.line.length > 1) break;
							//
							// определяем: нужно ли "разрезать" ВОЛС
							if (latlng.line != undefined && latlng.line.length == 1) {
								var latlngs= latlng.line[0].getLatLngs();
								if (latlngs.length > 1) $.each(latlngs, function(i, v){
									if (v == latlng) {
										// если узел находится на конце ВОЛС => не разрезаем ВОЛС
										if (i == 0 || i == latlngs.length-1) return false;
										split_line= latlng.line[0];
										return false;
									}
								});
							}
							// удаляем опору или запас кабеля
							m.delete_node(closest.node);
						}
						else break;
					}
					// добавляем кабельную муфту/узел/пон-бокс на схему
					var node_type_id= NODE_CABLE_BOX;
					if (m.mode==M_NEW_MOUNT) {node_type_id= NODE_MOUNT;}
					else if (m.mode==M_NEW_PONBOX) {node_type_id= NODE_PONBOX;}
					//
					m.new.node= L.fibernode(latlng, 
						{node_type_id: node_type_id}).addTo(m.fg.node);
					//
					if (closest != undefined && (closest.mode == 'vertex' || closest.mode == 'point'))
					{// муфта устанавливается в "разрыв" ВОЛС
						split_line= closest.line;						
					}
					//
					if (split_line != undefined) m.new.node.options.split_line= split_line;
					//
					// выходим из режима добавления муфты
					m.mode= M_VIEW;
					//
					break;
				}
				case M_NEW_MARGIN:
				{
					if (closest != undefined)
					{// запас кабеля можно добавить на ВОЛС или на опору
						if (closest.mode == 'node') {
							var node_type_id= closest.node.options.node_type_id;
							var node_class= ( node_type_id / 100 ) | 0;
							if (node_class == NC_SUPPORT) {
								// удаляем опору
								m.delete_node(closest.node);
							}
						}
						// добавляем запас кабеля на схему
						m.new.node= L.fibernode(latlng, 
							{node_type_id: NODE_CABLE_MARGIN, zoom: map.getZoom()}).addTo(m.fg.node);
						//
						if (closest.mode == 'point')
						{// добавляем новую точку на ВОЛС
							var pos= closest.line.insert_vertex(latlng);
							if (pos != undefined) m.save_line(closest.line, {'update_latlngs_only': true});
						}
						//
						// выходим из режима добавления запаса кабеля
						map.mode= M_VIEW;
						//
					}
					//
					break;
				}
				case M_NEW_HOUSE:
				{
					if (closest != undefined)
					{// подключение дома можно добавить только на конец ВОЛС
						if (closest.mode != 'end') break;
					}
					// добавляем подключение дома
					m.new.node= L.fibernode(latlng, 
						{node_type_id: NODE_FINISH, zoom: map.getZoom()}).addTo(m.fg.node);
					latlng.node= m.new.node;
					// выходим из режима добавления дома
					map.mode= M_VIEW;
					//
					break;
				}
				case M_NEW_SUPPORT:
				{
					if (closest != undefined) {
						if (closest.mode == 'node') break; // не даем ставить опоры друг на друга и на муфты
						if (closest.mode == 'point')
						{// добавляем новую точку на ВОЛС
							var pos= closest.line.insert_vertex(latlng);
							if (pos != undefined) m.save_line(closest.line, {'update_latlngs_only': true});
							//
							// проверяем на наличие параллельных линий ВОЛС
							var latlngs= closest.line.getLatLngs();
							for (var i= 0; i < latlngs.length; i++)
							{
								if (latlngs[i] == latlng) {// нашли вставленную точку
									if (i == 0 || i == latlngs.length-1) return false; // исключаем первую и последнюю точки
									//
									if (latlngs[i-1].line != undefined) {
											latlngs[i-1].line.forEach(function(v0){
											if (v0 != closest.line && latlngs[i+1].line != undefined) {			
												latlngs[i+1].line.forEach(function(v1){
													if (v0 == v1) { // добавляем новую точку на ВОЛС
														var pos= v1.insert_vertex(latlng);
														if (pos != undefined) {
															m.save_line(v1, {'update_latlngs_only': true});
															latlng.line.push(v1);
														}
													}
												});
											}
											latlngs[i-1].line.forEach(function(v0){v0.redraw();});
										});
									}
									//
								}
							}
							//
							//
						}
					}
					// добавляем опору
					m.new.node= L.fibernode(latlng, 
						{node_type_id: NODE_SUPPORT, zoom: map.getZoom()}).addTo(m.fg.node);
					
					if (m.new.node != undefined)
					{// добавляем узел в БД
						m.save_node(m.new.node);
						m.new.node.on('movestart', m.handler.node_movestart);
						m.new.node.on('move', m.handler.node_move);
						m.new.node.on('moveend', m.handler.node_moveend);
						m.new.node= undefined;
					}
					m.new.node= undefined;
					
					// выходим из режима добавления опоры
					//map.mode= M_VIEW;
					//
					break;
				}
				case M_EDIT_PLUS:
				{
					if (closest != undefined && closest.mode == 'point')
					{// добавляем новую точку на ВОЛС
						var pos= closest.line.insert_vertex(latlng);
						if (pos != undefined) m.save_line(closest.line, {'update_latlngs_only': true});
						// добавляем маркер на ВОЛС
						var marker= L.fibermarker(latlng, {
									line: closest.line,
									vertex: latlng,
								}).addTo(m.fg.marker);
						marker.on('movestart', m.handler.marker_movestart);
						marker.on('move', m.handler.marker_move);
						marker.on('moveend', m.handler.marker_moveend);
						//
						m.marker.circle.setLatLng([0, 0]);
					}
					break;
				}
				case M_DELETE:
				{
					if (closest == undefined) return;
					//
					if (closest.mode == 'point')
					{
						m.delete_line(closest.line);
					}
					else if (closest.mode == 'node')
					{
						m.delete_node(closest.node);
					}
					break;
				}
				case M_VIEW:
				{
					if (closest == undefined) return;
					//
					if (closest.mode == 'point')
					{
						// открываем новое окно, загружаем в него данные
						wnd.wm('open', {
							params: {'wnd_id': 'line_edit', 'line': closest.line},
							content: $.exec({'method': 'bl_fiber.line.line_edit_form.get', target: null,
										   'params': {'line': {'id': closest.line.options.id}}})
						});
					}
					else if (closest.mode == 'node')
					{
						// открываем новое окно, загружаем в него данные
						wnd.wm('open', {
							params: {'wnd_id': 'node_edit'},
							content: $.exec({'method': 'bl_fiber.node.node_edit_form.get', target: null,
										   'params': {'node': {'id': closest.node.options.id}}})
						});
					}
					break;
				}
			}
			//
		});
		// обработчик "keypress" (нажатие клавиш) на схеме ВОЛС
		map.on('keypress', function(e){
			var k= e.originalEvent.key;
			if (k == 'C' || k == 'c' || k == 'С' || k == 'с') this.btn.cable.button.click();
			else if (k == 'X' || k == 'x' || k == 'Ч' || k == 'ч') this.btn.box.button.click();
			else if (k == 'B' || k == 'b' || k == 'И' || k == 'и') this.btn.ponbox.button.click();
			else if (k == 'Z' || k == 'z' || k == 'Я' || k == 'я') this.btn.margin.button.click();
			else if (k == 'A' || k == 'a' || k == 'Ф' || k == 'ф') this.btn.house.button.click();
			else if (k == 'S' || k == 's' || k == 'ы' || k == 'Ы') this.btn.support.button.click();
			else if (k == 'V' || k == 'v' || k == 'М' || k == 'м') this.btn.edit.button.click();
			else if (k == 'E' || k == 'e' || k == 'У' || k == 'у') this.btn.delete.button.click();
			else if (k == ' ') this.mode= M_VIEW;
			//
			else if (k == 'Q' || k == 'q' || k == 'Й' || k == 'й')
			{
				var m= this;
				//
				if (m.mode == M_DRAW_CABLE && m.new.line != undefined)
				{// убираем последнюю точку рисуемой линии
					var latlngs= m.new.line.getLatLngs();
					if (latlngs.length > 1)
					{
						if (latlngs[latlngs.length-1].line == undefined) // проверяем что точка принадлежит новой линии (не записана в БД)
						{
							latlngs.splice(latlngs.length-1, 1);
							m.new.line.setLatLngs(latlngs);

							var marker_latlngs= m.marker.line.getLatLngs();
							if (marker_latlngs.length == 2) {
								marker_latlngs[0]= latlngs[latlngs.length-1];
								m.marker.line.setLatLngs(marker_latlngs);
							}
						} else this.btn.cable.button.click();
					} else this.btn.cable.button.click();
				}
			}
			
		});
		// обработчик изменения размера карты
		map.on('zoomend', function() {
			$('#fiber_map').attr('map_zoom', map.getZoom()|0);
			//
		});
		// обработчик определения позиции по GPS
		map.on('locationfound', function(e){
			if (map.location_set_view) {
				map.setView(e.latlng);
				//
				map.location_set_view= false;
			}
			//
			if (map.options.map_settings.watch_location == 1)
				map.marker.geolocation.setLatLng(e.latlng);
			//
			//console.log('locationfound');
		});
		//
		// переключение режима работы со схемой ВОЛС
		//
		Object.defineProperty(map, 'mode', {
			set: function(mode) {
				var m= this;
				//
				switch (mode)
				{
					case M_VIEW:
					{
						switch (m._mode)
						{
							case M_NEW_CABLE:
							case M_DRAW_CABLE:
							{
								//
								if (m.new.line != undefined)
								{
									if (m.new.line.getLatLngs().length > 1)
									{// добавляем/обновляем ВОЛС в БД
										m.save_line(m.new.line);
										//
									}
									else m.new.line.removeFrom(m.fg.line);
									//
									m.new.line= undefined;
								}
								if (m.marker.line != undefined)
								{
									m.marker.line.removeFrom(m.fg.marker);
									m.marker.line= undefined;
								}
								//
								m.fg.node.bringToFront(); // перемещаем слой с муфтами наверх (предотвращаем перекрытие линиями)
								//
								m.marker.circle.hide();
								m.btn.cable.state('start');
								//
								//
								/*if (lines.length > 1) { // обновляем линии (на случай параллельных линий)
									$.each(lines, function(i, v){v.redraw();});
								}*/
								//
								break;
							}
							case M_NEW_BOX:
							case M_NEW_PONBOX:
							case M_NEW_MOUNT:
							case M_NEW_MARGIN:
							case M_NEW_HOUSE:
							case M_NEW_SUPPORT:
							{
								if (m.new.node != undefined)
								{// добавляем узел в БД
									m.save_node(m.new.node);
									m.new.node.on('movestart', m.handler.node_movestart);
									m.new.node.on('move', m.handler.node_move);
									m.new.node.on('moveend', m.handler.node_moveend);
									m.new.node= undefined;
								}
								map.marker.circle.hide();
								//
								m.btn.box.state('start');
								m.btn.ponbox.state('start');
								m.btn.mount.state('start');
								m.btn.margin.state('start');
								m.btn.house.state('start');
								m.btn.support.state('start');
								//
								break;
							}
							case M_EDIT:
							case M_EDIT_PLUS:
							case M_EDIT_MINUS:
							{
								// удаляем маркеры
								m.fg.marker.eachLayer(function(layer){
									if (layer instanceof L.Marker)
									{// если слой - маркер, удаляем
										layer.removeFrom(m.fg.marker);
									}
								});
								// запрещаем перемещение узлов
								m.fg.node.eachLayer(function(layer){
									if (layer instanceof L.Marker)
									{// если слой - маркер
										layer.dragging.disable();
									}
								});
								//
								m.marker.circle.hide();
								switch (m._mode) {
									case M_EDIT: m.btn.edit.state('start'); 
										L.DomUtil.removeClass(map._container,'mode-edit');
										break;
									case M_EDIT_PLUS: m.btn.edit_plus.state('start'); 
										L.DomUtil.removeClass(map._container,'mode-edit-plus');
										break;
									case M_EDIT_MINUS: m.btn.edit_minus.state('start'); 
										L.DomUtil.removeClass(map._container,'mode-edit-minus');
										break;
								}
								//
								break;
							}
							case M_SELECT:
							{
								L.DomUtil.removeClass(map._container,'crosshair-cursor-enabled');
								m.btn.select.state('start');
								// разрешаем смещение карты мышкой
								m.dragging.enable();
								//
								map.marker.select.hide();
								//
								break;
							}
							case M_DELETE:
							{
								if (m.selected.line != undefined) 
								{
									m.selected.line.options.color= m.selected.line.options._color;
									m.selected.line.options._color= undefined;
									m.selected.line.setStyle(m.selected.line.options);
									m.selected.line= undefined;
								}
								L.DomUtil.removeClass(map._container,'delete-cursor-enabled');
								m.btn.delete.state('start');
								//
								break;
							}
						};
						//
						break;
					}
					case M_NEW_CABLE:
					{
						if (m._mode != M_VIEW) m.mode= M_VIEW;
						//
						map.marker.circle.show();
						//
						m.btn.cable.state('stop');
						//
						break;
					}
					case M_DRAW_CABLE:
					{
						break;
					}
					case M_NEW_BOX:
					{
						if (m._mode != M_VIEW) m.mode= M_VIEW;
						//
						map.marker.circle.show();
						//
						m.btn.box.state('stop');
						//
						break;
					}
					case M_NEW_PONBOX:
					{
						if (m._mode != M_VIEW) m.mode= M_VIEW;
						//
						map.marker.circle.show();
						//
						m.btn.ponbox.state('stop');
						//
						break;
					}
					case M_NEW_MOUNT:
					{
						if (m._mode != M_VIEW) m.mode= M_VIEW;
						//
						map.marker.circle.show();
						//
						m.btn.mount.state('stop');
						//
						break;
					}
					case M_NEW_MARGIN:
					{
						if (m._mode != M_VIEW) m.mode= M_VIEW;
						//
						map.marker.circle.show();
						//
						m.btn.margin.state('stop');
						//
						break;
					}
					case M_NEW_HOUSE:
					{
						if (m._mode != M_VIEW) m.mode= M_VIEW;
						//
						map.marker.circle.show();
						//
						m.btn.house.state('stop');
						//
						break;
					}
					case M_NEW_SUPPORT:
					{
						if (m._mode != M_VIEW) m.mode= M_VIEW;
						//
						map.marker.circle.show();
						//
						m.btn.support.state('stop');
						//
						break;
					}
					case M_EDIT:
					case M_EDIT_PLUS:
					case M_EDIT_MINUS:
					{
						if (m._mode != M_VIEW) m.mode= M_VIEW;
						//
						map.marker.circle.show();
						//
						// разрешаем перемещение узлов
						m.fg.node.eachLayer(function(layer){
							if (layer instanceof L.Marker)
							{// если слой - маркер
								layer.dragging.enable();
							}
						});
						//
						// отображаем маркеры на ВОЛС
						m.fg.line.eachLayer(function(layer){
							if (layer instanceof L.Polyline)
							{// если слой - полилиния
								// создаем маркеры только на вершинах без узлов (муфт, колец, столбов итд)
								$.each(layer.getLatLngs(), function (i, v){
									if (v.node == undefined) {// добавляем маркер
										var marker= L.fibermarker(v, {
													line: layer,
													vertex: v,
												}).addTo(m.fg.marker);
										marker.on('movestart', m.handler.marker_movestart);
										marker.on('move', m.handler.marker_move);
										marker.on('moveend', m.handler.marker_moveend);
										if (mode == M_EDIT_MINUS) marker.on('click', m.handler.marker_click);
									}
								});
							}
						});
						//
						switch (mode) {
							case M_EDIT: m.btn.edit.state('stop'); 
								L.DomUtil.addClass(map._container,'mode-edit');
								break;
							case M_EDIT_PLUS: m.btn.edit_plus.state('stop'); 
								L.DomUtil.addClass(map._container,'mode-edit-plus');
								break;
							case M_EDIT_MINUS: m.btn.edit_minus.state('stop'); 
								L.DomUtil.addClass(map._container,'mode-edit-minus');
								break;
						}
						//
						break;
					}
					case M_SELECT:
					{
						if (m._mode != M_VIEW) m.mode= M_VIEW;
						//
						L.DomUtil.addClass(map._container,'crosshair-cursor-enabled');
						// запрещаем смещение карты мышкой
						m.dragging.disable();
						//
						m.btn.select.state('stop');
						//
						break;
					}
					case M_DELETE:
					{
						if (m._mode != M_VIEW) m.mode= M_VIEW;
						//
						L.DomUtil.addClass(map._container,'delete-cursor-enabled');
						//
						m.btn.delete.state('stop');
						//
						break;
					}
				};
				//
				m.options.parent.find('[name="map_menu"]').css('display', 
						(mode==M_NEW_CABLE || mode == M_DRAW_CABLE)?'':'none');
				m.options.parent.find('[name="map_menu"] select[name="line_type"]').prop('disabled', 
						mode==M_NEW_CABLE?false:true);
				//
				//
				//
				m._mode= mode;
				//
				//
				// убираем выделение линии ВОЛС
				if (m.selected.line != undefined)
				{
					m.selected.line.setStyle({color: m.selected.line.options._color}); 
					m.selected.line.options._color= undefined;
					m.selected.line= undefined;
				}
			},
  			get: function() { return this._mode; }
		});
		map.mode= M_VIEW;
		//
		// сохранение и изменение данных схемы ВОЛС из БД
		//
		// создать/обновить ВОЛС в БД
		map.save_line= function(line, options) {
			var m= this;
			// доп. проверка
			if (line.getLatLngs().length < 2) {
				line.removeFrom(m.fg.line);
			}
			//
			if (line.options.merge_line != undefined)
			{// добавляем/обновляем ВОЛС в БД (объединяем с существующей ВОЛС)
				m.merge_lines(line);
				return;
			}
			//
			if (line == undefined || line.options == undefined) return;
			//
			if (line.options.id == undefined) line.options.id= 0; // новая ВОЛС
			//
			var latlngs= [];
			var node_id= [];
			$.each(line.getLatLngs(), function(i, v){
				// добавляем координаты вершины в массив
				latlngs.push([v.lat, v.lng]);
				// добавляем ID узлов в массив
				if (v.node != undefined) node_id.push(v.node.options.id);
				// формируем связку вершин ВОЛС с ВОЛС (для новой ВОЛС)
				if (v.line == undefined) v.line= [line];
				else if (v.line.indexOf(line) == -1) v.line.push(line);
			});
			//
			if (options != undefined && options.update_latlngs_only && line.options.id != 0)
			{// обновляем только координаты
				var params= {
					'line': {
						'id': line.options.id,
						'latlngs': latlngs
					}
				};
				$.exec({ 'method':'bl_fiber.line.set', 'params': params,
					'success': function(request) {},
					'error': function() {},
					'show_error': false });
			}
			else
			{// обновляем/создаем ВОЛС				
				var params= {
					'line': {
						'id': line.options.id,
						'latlngs': latlngs,
						'map_id': m.options.map_id,
						'node_id': node_id,
						'line_type_id': line.options.line_type_id
					}
				};
				//
				$.exec({ 'method':'bl_fiber.line.set', 'params': params,
					'success': function(request) {
						var data= request.response.data;
						if (line.options.id == 0)
						{
							line.options.id= data.line.id;
							line.options.fiber_count= data.line.fiber_count;
						}
					},
					'error': function() {},
					'show_error': false });
			}
		}
		// создать/обновить узел в БД
		map.save_node= function(node, options) {
			var m= this;
			if (node == undefined || node.options == undefined || node.options.node_type_id == undefined) return;
			if (node.options.id == undefined) node.options.id= 0; // новый узел
			var new_node= node.options.id==0?true:false;
			//
			var latlng= node.getLatLng();
			latlng.node= node; // связываем с узлом (для нового узла)
			//
			if (options != undefined && options.update_latlngs_only && node.options.id)
			{// обновляем только координаты
				var params= {
					'node': {
						'id': node.options.id,
						'lat': latlng.lat,
						'lng': latlng.lng
					}
				};
				$.exec({ 'method':'bl_fiber.node.set', 'params': params,
					'success': function(request) {},
					'error': function() {},
					'show_error': false });
			}
			else
			{
				// формируем список ID ВОЛС с которыми связан узел
				var line_id= [];
				if (node.options.split_line == undefined)
				$.each(latlng.line, function(i, v){
					line_id.push(v.options.id);
				});
				var node_type_id= node.options.node_type_id;
				var params= {
					'node': {
						'id': node.options.id,
						'node_type_id': node_type_id,
						'map_id': m.options.map_id,
						'lat': latlng.lat,
						'lng': latlng.lng,
						'line_id': line_id
					}
				};
				//
				$.exec({ 'method':'bl_fiber.node.set', 'params': params,
					'success': function(request) {
						var data= request.response.data;
						if (data.errno == 0) {
							if (node.options.id == 0)
							{							
								node.options.id= data.node.id;
								node.options.num= data.node.num;
								node.setIcon(node.divIcon());
							}
							//
							if (node.options.split_line != undefined)
							{// добавляем/обновляем ВОЛС в БД (разделяем ВОЛС муфтой)
								m.split_line(node, node.options.split_line);
							}
						}
						else {
							if (node.options.id == 0) {
								latlng.node= undefined;
								node.removeFrom(m.fg.node);
							}
						}
						//
					},
					'error': function() {
					},
					'show_error': true });
				//
			}
			
		}
		// разделить ВОЛС муфтой (врезка кабельной муфты)
		map.split_line= function(node, _line) {
			var m= this;
			//
			var latlng= node.getLatLng();
			var params= {
				'line': {
					'id': _line.options.id,
					'latlng': [latlng.lat, latlng.lng],
					'node_id': node.options.id
				}
			};
			// разделяем ВОЛС муфтой в БД
			var data= $.exec({ 'method':'bl_fiber.line.split', 'params': params }).data;
			if (data.errno != 0) return;
			
			latlng.line= undefined; // стираем связку со старой ВОЛС

			var old_latlngs= _line.getLatLngs();
			var line_color= _line.options.color;
			var line_type_id= _line.options.line_type_id;
			var fiber_count= _line.options.fiber_count;
			// удаляем старую ВОЛС
			_line.removeFrom(m.fg.line);
			
			// добавляем новые ВОЛС на схему
			var lines= [];
			$.each(data.line, function(i, v){
				// добавляем новую ВОЛС на схему
				v.color= line_color; // задаем цвет линий ВОЛС
				v.line_type_id= line_type_id; // задаем тип кабеля
				v.fiber_count= fiber_count; // задаем число волокон
				lines.push(L.fiberline(v.latlngs, v).addTo(m.fg.line));
			});
			// привязываем узел к новым ВОЛС
			$.each(lines, function(i, line){
				var latlng= node.getLatLng();
				var closest= L.closest_end(latlng, {line: line}, m);
				if (closest != undefined){
					if (latlng.line == undefined) latlng.line= [];
					var n= latlng.line.indexOf(line); if (n == -1) latlng.line.push(line);
					line.getLatLngs()[closest.latlng_index]= latlng;
				}
			});
			// заменяем на latlng из старой ВОЛС
			$.each(old_latlngs, function(i, v){			
				if (v.line == undefined) v.line= [];
				var n= v.line.indexOf(_line); if (n >= 0) v.line.splice(n, 1);
				//
				var c0= L.closest_vertex(v, {line: lines[0]}, m);
				var c1= L.closest_vertex(v, {line: lines[1]}, m);
				if (c0.distance <= c1.distance) {
					lines[0].getLatLngs()[c0.latlng_index]= v;
					n= v.line.indexOf(lines[0]); if (n == -1) v.line.push(lines[0]);
				}
				if (c0.distance >= c1.distance) {
					lines[1].getLatLngs()[c1.latlng_index]= v;
					n= v.line.indexOf(lines[1]); if (n == -1) v.line.push(lines[1]);
				}
			});
		}
		// объединить ВОЛС в БД
		map.merge_lines= function(line) {
			var m= this;
			var line_id= line.options.id;
			var merge_line= line.options.merge_line;
			//
			// проверяем: нужно ли поменять порядок узлов для объединения ВОЛС
			// находим ближайшие вершины частей ВОЛС:
			var line0_latlngs= line.getLatLngs();
			var line1_latlngs= merge_line.getLatLngs();
			var c0= L.closest_end(line0_latlngs[0], {'line': merge_line}, m);
			var c1= L.closest_end(line0_latlngs[line0_latlngs.length-1], {'line': merge_line}, m);
			if (c0.distance < c1.distance)
			{
				line0_latlngs= line0_latlngs.reverse();
				c1= c0;
			}
			if (c1.latlng_index != 0) line1_latlngs= line1_latlngs.reverse();
			// если вершины совпадают, удаляем одну чтобы не было задвоения точек
			if (line0_latlngs.length > 1) 
				if (line0_latlngs[line0_latlngs.length-1].distanceTo(line1_latlngs[0]) == 0)
					line0_latlngs.splice(line0_latlngs.length-1, 1); 
			// объединяем
			line0_latlngs= line0_latlngs.concat(line1_latlngs);
			line.setLatLngs(line0_latlngs);
			//
			var latlngs= [];
			$.each(line.getLatLngs(), function(i, v){
				latlngs.push([v.lat, v.lng]);
				//
				if (v.line != undefined)
				{
					// удаляем связку со старой ВОЛС (если нужно)
					var k= v.line.indexOf(merge_line);
					if (k != -1) v.line.splice(k, 1);
					// добавляем связку с новой ВОЛС (если нужно)
					k= v.line.indexOf(line);
					if (k == -1) v.line.push(line);
				}
			});
			// удаляем "поглощаемую" часть ВОЛС со схемы
			merge_line.removeFrom(m.fg.line);
			line.options.merge_line= undefined;
			//
			var params= {
				'line': {
					'id': line_id,
					'merge_id': merge_line.options.id,
					'latlngs': latlngs
				}
			};
			//
			$.exec({ 'method':'bl_fiber.line.merge', 'params': params,
				'success': function(request) {
				},
				'error': function() {},
				'show_error': false });
		}
		// удалить ВОЛС в БД
		map.delete_line= function(line) {
			var m= this;
			//
			var params= {
				'line': {
					'id': line.options.id,
				}
			};
			//
			$.exec({ 'method':'bl_fiber.line.del', 'params': params,
				'success': function(request) {
					var data= request.response.data;
					if (data.errno == 0)
					{
						// удаляем связку с удаляемой ВОЛС из вершин
						$.each(line.getLatLngs(), function(i, v){
							if (v.line != undefined)
							{
								var k= v.line.indexOf(line);
								if (k != -1) v.line.splice(k, 1);
							}
						});
						// удаляем ВОЛС на схеме
						line.removeFrom(m.fg.line);
					}
				},
				'error': function() {
				},
				'show_error': true });
		}
		// удалить узел в БД
		map.delete_node= function(node) {
			//
			var node_class= (node.options.node_type_id / 100) | 0;
			var latlng= node.getLatLng();
			if (latlng.line != undefined && node.options != undefined && 
				node_class == NC_JOIN && 
				latlng.line.length > 2) return; // не удаляем муфту/узел с более чем 2 ВОЛС
			//
			var m= this;
			//
			var params= {
				'node': {
					'id': node.options.id,
				}
			};
			//
			$.exec({ 'method':'bl_fiber.node.del', 'params': params,
				'success': function(request) {
					var data= request.response.data;
					if (data.errno == 0)
					{
						// удаляем узел на схеме
						node.removeFrom(m.fg.node);
						// удаляем связку с узлом
						if (latlng.node == node) latlng.node= undefined;
						//
						//
						var node_type_id= node.options.node_type_id;
						var node_class= (node.options.node_type_id / 100) | 0;
						if (node_class == NC_JOIN && latlng.line != undefined)
						{
							if (latlng.line.length == 2)
							{// соединяем 2 части ВОЛС (TODO: проверка волоконности)
								latlng.line[0].options.merge_line= latlng.line[1];
								// объединяем части ВОЛС
								m.merge_lines(latlng.line[0]);
								return;
							}
						}
					}
				},
				'error': function() {},
				'show_error': true });
			
		}
		//
		// загрузка данных схемы ВОЛС из БД
		//
		map.load= function(options){
		/* 
		 *	связываем объекты на схеме через LatLng:
		 *	latlng-object: {line: [line-object], node: node-object}
		 *
		 *	line-object и node-object в options содержат копию данных загруженных из БД
		 *
		*/
			var m= this;
			if (options == undefined) options= {};
			//
			var div_data= wnd.find('[name="map_container"]').data("data");
			var checked_map= $.extend([], div_data.checked_map);
			if (checked_map == undefined || checked_map == null) checked_map= [];
			if (checked_map.indexOf(m.options.map_id) == -1) checked_map.push(m.options.map_id);
			//
			var data= $.exec({ 'method':'bl_fiber.map.map_page.get_data', 'params': {'map_id': checked_map} }).data;
			m.options.line_type= data.line_type;
			$.each(data.settings.line_color, function(i, v){
				m.options.line_color[v.total_fiber_count]= v.color;
			});
			m.options.map_settings= data.settings.map_settings;
			//
			if (options.reload && m.tile_layer != undefined) {
				// очищаем схему при перезагрузке
				m.tile_layer.remove();
				m.fg.node.clearLayers();
				m.fg.line.clearLayers();
			}
			// загружаем слой карты
			var old_crs= m.options.crs;
			if (data.map_source != undefined) {
				var map_source= data.map_source;
				if (map_source.options != undefined && map_source.options.crs == 'EPSG3395') m.options.crs = L.CRS.EPSG3395;
				else m.options.crs = L.CRS.EPSG3857; // "по умолчанию"
				m.tile_layer= L.tileLayer(
					map_source.tile_layer.url_template,
					map_source.tile_layer.options
				).addTo(m);
			}
			//
			if (!options.reload && (data.node == undefined || data.node.length == 0))
				m.setView([55.7514240725189, 37.61888265609742], 17);
			//
			// добавляем узлы
			var min_lat= undefined, max_lat= undefined, 
				min_lng= undefined, max_lng= undefined; // определяем размещение схемы ВОЛС (для fitBounds)
			var node_index= {}; // node_id -> node
			
			$.each(data.node, function(i, v){
				v.map_settings= m.options.map_settings;
				var node= L.fibernode([v.lat, v.lng], v).addTo(m.fg.node);				
				node_index[v.id]= node;
				// связываем latlng с узлами
				var latlng= node.getLatLng();
				latlng.node= node;
				//
				node.on('movestart', m.handler.node_movestart);
				node.on('move', m.handler.node_move);
				node.on('moveend', m.handler.node_moveend);
				//
				if (min_lat == undefined || latlng.lat < min_lat) min_lat= latlng.lat;
				if (min_lng == undefined || latlng.lng < min_lng) min_lng= latlng.lng;
				if (max_lat == undefined || latlng.lat > max_lat) max_lat= latlng.lat;
				if (max_lng == undefined || latlng.lng > max_lng) max_lng= latlng.lng;
			});
			//
			// добавляем линии
			var line_index= {}; // line_id -> line
			$.each(data.line, function(i, v){
				var line= L.fiberline(v.latlngs, v).addTo(m.fg.line);
				line_index[v.id]= line;
				// связываем вершины ВОЛС с ВОЛС (line-object)
				$.each(line.getLatLngs(), function(i, latlng){
					latlng.line= [line];
					// определяем размеры карты
					if (min_lat == undefined || latlng.lat < min_lat) min_lat= latlng.lat;
					if (min_lng == undefined || latlng.lng < min_lng) min_lng= latlng.lng;
					if (max_lat == undefined || latlng.lat > max_lat) max_lat= latlng.lat;
					if (max_lng == undefined || latlng.lng > max_lng) max_lng= latlng.lng;
				});
				// задаем цвет линий ВОЛС
				var line_color= m.options.line_color[v.fiber_count];
				if (line_color != undefined)
				{
					line.options.color= line_color;
					line.setStyle(line.options);
				}
				else
				{
					line.options.color= '#ff0000';
					line.options.dashArray= '5 10';
					line.options.dashOffset= '10';
					line.setStyle(line.options);
				}
				//
			});
			//
			//
			if (!options.reload || old_crs != m.options.crs) {
				if (min_lat != undefined)
						m.fitBounds([
							[min_lat, min_lng],
							[max_lat, max_lng]
						]);
				else map.btn.locate.button.click();
			}
			//
			// связываем узлы и линии через latlng-object
			$.each(data.bind, function(i, v){
				var node= node_index[v.node_id];
				var line= line_index[v.line_id];
				//
				if (node == undefined || line == undefined) return;
				//
				var latlng= node.getLatLng();
				if (latlng.node == undefined) latlng.node= node;
				if (latlng.line == undefined) latlng.line= [];
				//
				// ищем вершину ВОЛС связанную с узлом
				var closest= L.closest_vertex(latlng, {line: line}, m);
				if (closest != undefined)
				{
					line.getLatLngs()[closest.latlng_index]= latlng;
					$.merge(latlng.line, [line]);
				}
				
			});
			//
			// "раздвигаем" накладывающиеся линии (если есть)
			$.each(map.fg.line.getLayers(), function(k, layer){ // проходим по всем ВОЛС
				if (layer instanceof L.Polyline) {
					layer.options.offset_index= undefined;
					layer.redraw();
				}
			});
			//
			//
			if (m.options.map_settings.watch_location == 1)
			{
				// добавляем маркер текущей геолокации
				map.marker.geolocation.show();
				//
				map.locate({watch: true}); // геолокация
			}
			else
			{
				map.marker.geolocation.hide();
			}
			//
			
			$('#fiber_map').attr('map_zoom', map.getZoom()|0);
			//
			//
		}
		map.load();
		//
		// обновить схему ВОЛС (обновляем уровни сигналов и статусы узлов)
		map.update= function(options) {
			var m= map;
			//
			if (m.options.map_settings.get_connection_info == '0') return;
			//
			//console.log('start update signal levels');
			//
			var div_data= wnd.find('[name="map_container"]').data("data");
			//console.log(div_data.checked_map);
			var checked_map= $.extend([], div_data.checked_map);
			if (checked_map == undefined || checked_map == null) checked_map= [];
			if (checked_map.indexOf(m.options.map_id) == -1) checked_map.push(m.options.map_id);
			//
			$.exec({ method: 'bl_fiber.node.get',
				params: {node: {map_id: checked_map, get_connection_info: 1}},
				'success': function(request) {
					//
					//console.log('got signal levels DATA');
					//
					var data= request.response.data;
					var node= {};
					$.each(data.node, function(i, v){
						node[v.id]= v;
					});
					//
					m.fg.node.eachLayer(function(layer){
						if (layer instanceof L.Marker)
						{// если слой - маркер
							var n= node[layer.options.id];
							if (n != undefined) {
								if (n.connection_info != undefined) {
									layer.options.connection_info= n.connection_info;
									layer.setIcon(layer.divIcon());
								}
								else if (n.state != undefined) {
									layer.options.state= n.state;
									layer.setIcon(layer.divIcon());
								}
							}
							//
						}
					});
				},
				'error': function() {},
				'show_error': false });
			//
			//
		}
		//
		// обработчик обновления карты сети вызываемый извне
		div.bind('update_map', function(){
			//console.log('update_map - got EVENT');
			var now= Date.now();
			if (map.options.last_update + map.options.autoupdate_period < now) {
				map.options.last_update= Date.now();
				map.update(); 
			}
		});
		//
		// обработчик обновления узла вызываемый извне
		div.bind('update_node', function(event, node_data){
			//
			//console.log('update_node - got EVENT');
			//
			var m= map;
			var map_id= m.options.map_id;
			var node_id= node_data.id;
			//console.log('node_id= ' + node_id);
			if (node_id) {
				// ищем узел с данным ID на карте
				var node= L.get_node_by_id(node_id, {}, map);
				//console.log(node);
				if (node != undefined) {
					if (node_data.detach == true) {
						var line_id= node_data.line_id;
						var latlng= node.getLatLng();
						//
						//console.log('detach line. line_id: ' + line_id);
						//
						if (latlng.line != undefined)
						$.each(latlng.line, function(i, line){
							if (line.options.id == line_id) {// удаляем связку узла с ВОЛС
								latlng.line.splice(i, 1);
								var latlngs= line.getLatLngs();
								$.each(latlngs, function(i, ll){
									if (ll == latlng) {
										latlngs[i]= L.latLng(ll.lat, ll.lng);
										latlngs[i].line= [line];
									}
								});
								return false;
							}
						});
						//
					}
					else {
						// загружаем обновленные данные узла
						var params= {
							'node': {
								'id': node_id
							}
						};
						// получаем данные узла из БД
						var result= $.exec({ 'method':'bl_fiber.node.get', 'params': params }).data;
						if (result.errno == 0) {
							// обновляем узел на карте
							//
							var div_data= wnd.find('[name="map_container"]').data("data");
							var checked_map= $.extend([], div_data.checked_map);
							if (checked_map == undefined || checked_map == null) checked_map= [];
							if (checked_map.indexOf(m.options.map_id) == -1) checked_map.push(m.options.map_id);
							//
							//
							node.options.map_id= result.node.map_id;
							node.options.name= result.node.name;
							node.options.num= result.node.num;
							node.options.comment= result.node.comment;
							node.options.state= result.node.state;
							node.options.node_type_id= result.node.node_type_id;
							node.options.connection_id= result.node.connection_id;
							//node.options.connection_info= result.node.connection_info;
							node.setIcon(node.divIcon());
							// если тип узла "Абонент", ускоряем обновление схемы (уровни сигналов)
							if ((result.node.node_type_id/100) | 0 == NC_END) map.options.last_update= 0;
							//
							if (result.node.lat != node.options.lat || result.node.lng != node.options.lng) {
								// перемещаем узел в новую позицию
								var latlng= node.getLatLng();
								latlng.lat= result.node.lat-0;
								latlng.lng= result.node.lng-0;
								node.options.latlng= latlng;
								map.handler.node_moveend({target: node});
							}
							//
							//
							if (checked_map.indexOf(result.node.map_id) == -1)
							{// узел перемещен на карту не отображаемую в данный момент
								var latlng= node.getLatLng();
								if (latlng.line != undefined && latlng.line.length > 0) {
									// не удаляем узел на схеме, т.к. он связан с ВОЛС на данной схеме(схемах)
								}
								else {
									// удаляем узел на схеме
									node.removeFrom(m.fg.node);
									// удаляем связку с узлом
									if (latlng.node == node) latlng.node= undefined;
								}
							}
						}
					}
				}
			}
		});
		//
		// обработчик центрирования узла вызываемый извне
		div.bind('center_node', function(event, node_data){
			//
			//console.log('center_node - got EVENT');
			//
			//var map_id= map.options.map_id;
			var node_id= node_data.id;
			//console.log('node_id= ' + node_id);
			if (node_id) {
				// ищем узел с данным ID на карте
				var node= L.get_node_by_id(node_id, {}, map);
				//console.log(node);
				if (node != undefined) {
					map.setView(node.getLatLng(), map.tile_layer.options.maxZoom-1);
					//map.panTo(node.getLatLng());
					node._icon.classList.add('hovered'); // добавляем выделение
					setTimeout(() => { // убираем выделение чере 1 сек
  						node._icon.classList.remove('hovered');
					}, '1000');

				}
			}
		});
		//
		// обработчик обновления ВОЛС вызываемый извне
		div.bind('update_line', function(event, line_data){
			//
			//console.log('update_line - got EVENT');
			//
			var m= map;
			var map_id= m.options.map_id;
			var line_id= line_data.id;
			//console.log('line_id= ' + line_id);
			if (line_id) {
				// ищем линию с данным ID на карте
				var line= L.get_line_by_id(line_id, {}, map);
				//console.log(line);
				if (line != undefined) {
					// загружаем обновленные данные линии
					var params= {
						'line': {
							'id': line_id
						}
					};
					// получаем данные линии ВОЛС из БД
					var result= $.exec({ 'method':'bl_fiber.line.get', 'params': params }).data;
					if (result.errno == 0) {
						// обновляем линию на карте
						var res_line= result.line;
						//
						//
						var div_data= wnd.find('[name="map_container"]').data("data");
						var checked_map= $.extend([], div_data.checked_map);
						if (checked_map == undefined || checked_map == null) checked_map= [];
						if (checked_map.indexOf(m.options.map_id) == -1) checked_map.push(m.options.map_id);
						//
						// обновляем параметры линии ВОЛС на схеме
						line.options.map_id= res_line.map_id;
						line.options.line_type_id= res_line.line_type_id;
						line.options.fiber_count= res_line.fiber_count;
						//
						var line_color= map.options.line_color[line.options.fiber_count];
						if (line_color != undefined)
						{
							line.options.color= line_color;
							line.options._color= line_color;
							line.options.dashArray= undefined;
							line.options.dashOffset= undefined;
							line.setStyle(line.options);
						}
						else
						{
							line.options.color= '#ff0000';
							line.options._color= '#ff0000';
							line.options.dashArray= '5 10';
							line.options.dashOffset= '10';
							line.setStyle(line.options);
						}
						//
						//
						if (checked_map.indexOf(res_line.map_id) == -1) {
							// линия ВОЛС перемещена на карту не отображаемую в данный момент
							// удаляем связку с удаляемой ВОЛС из вершин
							$.each(line.getLatLngs(), function(i, v){
								if (v.line != undefined)
								{
									var k= v.line.indexOf(line);
									if (k != -1) v.line.splice(k, 1);
								}
							});
							// удаляем ВОЛС на схеме
							line.removeFrom(m.fg.line);
						}
					}
				}
			}
		});
		//
		div.bind('edit_selection', function(event, edit_data){
			//
			//console.log('edit_selection - got EVENT');
			//
			// получаем координаты выделенной области
			var sel= map.marker.select.getBounds();
			map.mode= M_VIEW;
			//
			if (edit_data.map_id != undefined) {
				var line_ids= []; // список ID перемещаемых линий
				var node_ids= []; // список ID перемещаемых узлов
				//
				map.fg.node.eachLayer(function(layer){
					if (layer instanceof L.Marker)
					{// если слой - маркер
						var id= layer.options.id;
						if (id) {
							if (sel.contains(layer.getLatLng())) {
								node_ids.push(id);
							}
						}
					}
				});
				//
				map.fg.line.eachLayer(function(layer){
					if (layer instanceof L.Polyline)
					{// если слой - полилиния
						var id= layer.options.id;
						if (id) {
							var ok= true;
							var latlngs= layer.getLatLngs();
							$.each(latlngs, function(i, v){
								if (!sel.contains(v)) {ok= false; return false;}
							});
							if (ok) line_ids.push(id);
						}
					}
				});
				//
				var params= {
					node_id: node_ids,
					line_id: line_ids,
					map_id: edit_data.map_id
				};
				$.exec({ 'method':'bl_fiber.map.map_selection_edit_form.set', 'params': params }).data;
				//
				map.load({reload: true});
				//
				//console.log('line_ids: ');
				//console.log(line_ids);
				//console.log('node_ids: ');
				//console.log(node_ids);
			}
		});
		//
		// обновляем уровни сигналов и статусы узлов сразу послезагрузки схемы ВОЛС
		map.update();
	}
	//
	//
}(jQuery);