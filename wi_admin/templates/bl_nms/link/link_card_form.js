//
// форма редактирования данных соединения
//

+function ($) {
	'use strict';

	$.ctl.link_card_form= function()
	{
		var wnd= $(this);
		var fm= wnd.find('[name="fm_link"]');
		var params= wnd.data("params");
		var data= wnd.data("data");
		//
		var chart_list= []; // графики
		//
		var chart_timer= []; // таймеры обновления графиков
		//
		// сбрасываем все таймеры
		function clear_timers()
		{
			$.each(chart_timer, function(i,v){clearInterval(v);});
		}
		//
		// обработчик нажатия кнопки "Закрыть"
		wnd.find('[name="btn_close"]').click( function() {
			wnd.wm('close', false);
			//
			clear_timers();
		});
		//
		// переключение в режим "Редактирование соединения" (перезагрузка формы)
		wnd.find('[name="btn_edit"]').click(function(){
			var link_id= wnd.find('[name="link[id]"]').val();
			//
			if (link_id)
			{
				clear_timers();
				//
				wnd.wm('reload', {
					'params':{'wnd_id':'link_edit'},
					'content':$.exec({'method':'bl_nms.link.link_edit_form.get', target: null,
						'params':{'link':{'id': link_id}}})
				});
			}
		});
		//
		// устанавливаем название соединения в заголовке
//		wnd.find('[name="link_descr"]').html(
//			'&laquo;'+
//			data.link.p0_device.ip + ' : ' +  data.link.p0_name + ' - ' + data.link.p1_device.ip + ' : ' + data.link.p1_name
//			+ '&raquo;'
//		);
		//
		// выводим графики 
		var nav_tabs= wnd.find('.modal-body .nav.nav-tabs');
		var tab_content= wnd.find('.modal-body .tab-content');
		//
		$.each(data.graph, function(index, graph){
			var graph_type= data.graph_type[graph.graph_type];
			if (graph_type == undefined) return;
			var graph_name= (graph.name.length != 0)?graph.name:graph_type.name;
			// добавляем вкладку для графика
			nav_tabs.append('<li><a data-toggle="tab" data-target="#'+wnd.attr('id')+' [graph='+graph.id+']">'+graph_name+'</a></li>');
			tab_content.append('<div class="tab-pane" graph="'+graph.id+'">'+
							   '<div class="period"><select class="form-control"></select></div>'+
							   '<div class="chart" id="link_graph_'+graph.id+'"></div></div>');
			if (index == 0) nav_tabs.find('[data-toggle="tab"]:eq(0)').tab('show');
			// настраиваем параметры графика
			var chart_options= {
				'credits': { 'enabled': false }, 'title': { 'text': '' }, 'subtitle': { 'text': '' },
				'xAxis': {'type': 'datetime'}, 'yAxis': {'title': false}, 'tooltip': {'enabled': false},
				'plotOptions': {'series': {
						'marker': {'enabled': false, 'states': {'hover': {'enabled': false }}},
						'states': {'hover': {'enabled': false}}
					}},
				/*'chart': {
					'scrollablePlotArea': {
						'minWidth': 3000,
						'scrollPositionX': 1
					}
				},*/
				'series': graph_type.series
			};
			// настраиваем оси графика (X)
			chart_options.xAxis.labels= {'formatter': function(){
				switch(graph_type.axis.x.type)
				{
					case 'time':
						var ts= new Date(this.value * 1000);
						var text= ('0'+ts.getHours()).substr(-2)+':'+('0'+ts.getMinutes()).substr(-2);
						if (graph.period <= 300) text+= ':'+('0'+ts.getSeconds()).substr(-2)
						return text;
				};
				return this.value;
			}};
			// настраиваем оси графика (Y)
			chart_options.yAxis.labels= {'formatter': function(){
				var n;
				switch(graph_type.axis.y.type)
				{
					case 'bit_rate':
						var rate= this.value;
						var text= '';
						if (rate >= 1000000000) {
							n= rate/1000000000;
							if (rate%1000000000) text+= n.toFixed(1);
							else text+= n.toFixed(0);
							text+= ' Gbps';
						}
						else if (rate >= 1000000) {
							n= rate/1000000;
							if (rate%1000000) text+= n.toFixed(1);
							else text+= n.toFixed(0);
							text+= ' Mbps';
						}
						else if (rate >= 1000) {
							n= rate/1000;
							if (rate%1000) text+= n.toFixed(1);
							else text+= n.toFixed(0);
							text+= ' kbps';
						}
						else if (rate == 0) text+= rate;
						else text+= rate + ' bps';
						return text;
				};
				return this.value;
			}};
			// добавляем данные
			$.each(graph.rrd, function(i, rrd){
				chart_options.series[i].data= rrd.data.map(e => e.map(x => +x)).reverse();
			});
		
			// периоды отображения данных
			var period_select= tab_content.find('[graph="'+graph.id+'"].tab-pane > div.period > select');
			// добавляем периоды в селектор
			var period_list= [
				[30, '00:00:30', 5],
				[60, '00:01:00', 5],
				[60*2, '00:02:00', 10],
				[60*3, '00:03:00', 30],
				[60*4, '00:04:00', 30],
				[60*5, '00:05:00', 30],
				[60*10, '00:10:00', 60],
				[60*15, '00:15:00', 60],
				[60*20, '00:20:00', 120],
				[60*30, '00:30:00', 180],
				[60*45, '00:45:00', 270],
				[3600, '01:00:00', 300],
				[3600*2, '02:00:00', 600],
				[3600*3, '03:00:00', 900],
				[3600*6, '06:00:00', 1800],
				[3600*12, '12:00:00', 3600],
				[3600*24, '24:00:00', 3600],
				[86400*2, '2 дня', 3600*6],
				[86400*3, '3 дня', 3600*12],
				[86400*7, '7 дней', 86400],
				[86400*14, '14 дней', 86400],
				[86400*30, '30 дней', 86400*2],
				[86400*180, '180 дней', 86400*12],
				[86400*365, '1 год', 86400*30]
			];
			$.each(period_list, function(i, p){
				var selected= p[0] == graph.period?' selected':'';
				period_select.append('<option value="'+p[0]+'"'+selected+'>'+p[1]+'</option>');
			});
			// корректировка интервала меток на оси времени (X)
			function set_tick_interval()
			{
				var chart= chart_list[graph.id];
				$.each(period_list, function(i, p){
					if (p[0] == graph.period)
					{
						if (chart != undefined)
							chart.xAxis[0].options.tickInterval= p[2];
						else
							chart_options.xAxis.options= {'tickInterval': p[2] };
					}
				});
			}
			set_tick_interval();

			// добавляем график
			chart_list[graph.id]= new Highcharts.chart('link_graph_'+graph.id, chart_options);
			
			// обработчик смены периода графика
			period_select.change(function(){
				graph.period= $(this).val();
				//
				// console.log('new graph period: ' + period);	
				//
				$.exec({'method': 'bl_nms.link.link_card_form.get_rrd',
						'params': {'rrd': {'graph_id': graph.id, 'period': graph.period}},
						'success': function(request){
							//
							var result= request.response.data;
							if (result && result.errno == 0)
							{
								// console.log('got RRD data');
								//
								var chart= chart_list[graph.id];
								$.each(result.rrd, function(i, rrd) {
									chart.series[i].setData(rrd.data.map(e => e.map(x => +x)).reverse(), false);
								});
								//
								set_tick_interval();
								//
								chart.redraw(true);
								//
								// console.log('rrd[0] elements count: ' + result.rrd[0].data.length);
								//
							}
						},
						'show_error': false
					   });
			});
			
			// динамическое обновление данных
			var period= 5000;
			chart_timer.push(
				setInterval(function () {
					//
					$.exec({'method': 'bl_nms.link.link_card_form.get_rrd',
							'params': {'rrd': {'graph_id': graph.id, 'period': graph.period}},
							'success': function(request){
								//
								var result= request.response.data;
								if (result && result.errno == 0)
								{
									// console.log('got RRD data');
									//
									var chart= chart_list[graph.id];
									$.each(result.rrd, function(i, rrd) {
										chart.series[i].setData(rrd.data.map(e => e.map(x => +x)).reverse(), false);
									});
									//
									set_tick_interval();
									//
									chart.redraw(true);
									//
									// console.log('rrd[0] elements count: ' + result.rrd[0].data.length);
									//
								}
							},
							'show_error': false
						   });
					
					
				}, period )
			);
		});
		//
		// обновляем список графиков доступных для добавления
		function update_graph_menu()
		{
			var graph_menu= wnd.find('li[name="add_graph"] ul.dropdown-menu');
			graph_menu.html('');
			//
			$.each(data.graph_type, function(graph_type_id, graph_type){ // graph_owner_type = 1 (link)
				var used= false;
				$.each(data.graph, function(j, graph){
					if (graph_type_id == graph.graph_type) {used= true; return false;}
				});
				//
				graph_menu.append('<li graph_type_id="'+graph_type_id+'"'+(used?' class="disabled"':'')+'><a>'+graph_type.name+'</a></li>');
			});
		}
		update_graph_menu();
		//
		// обработчик добавления графика
		wnd.find('li[name="add_graph"] ul.dropdown-menu [graph_type_id]:not(.disabled)').on('click', function(){
			//
			var graph_type_id= $(this).attr('graph_type_id');
			var rrd= data.graph_type[graph_type_id].rrd;
			$.each(rrd, function(i, d){
				d.ds_id= data.link.id;
			});
			//
			$.exec({'method': 'bl_nms.link.link_card_form.set_graph',
					'params': {'graph': {'id': 0,
						'graph_type': graph_type_id, 
						'graph_owner_type': 1, 
						'graph_owner_id': data.link.id,
						'rrd': rrd
					}},
					'success': function(request){
						//
						var result= request.response.data;
						if (result && result.errno == 0)
						{
							// console.log('graph added');
							// перезагружаем форму
							wnd.wm('reload', {
								'params':{'wnd_id':'link_card'},
								'content':$.exec({'method':'bl_nms.link.link_card_form.get', 'target': null,
									'params':{'link':{'id': data.link.id}}})
							});
							//
						}
					},
					'show_error': false
				   });
		});
		//
		//
	}
}(jQuery);