//
// форма просмотра данных оборудования
//

+function ($) {
	'use strict';

	$.ctl.device_card_form= function()
	{
		var wnd= $(this);
		var fm= wnd.find('[name="fm_device"]');
		var data= wnd.data("data");
		var params= wnd.data("params");
		var oid_match= params.oid_match; // получаем список OID соответствующий данному оборудованию (по sysObjectID) : name -> OID
		var settings= params.settings;
		var snmp_profile= params.snmp_profile;
		var customer_connection= params.customer_connection;
		var device_link= params.device_link;
		var device_id= wnd.find('[name="device[id]"]').val();
		var sys_object_id= wnd.find('[name="device[sys_object_id]"]').val();
		//
		if (data != undefined)
		{
			oid_match= data.oid_match;
			settings= data.settings;
			snmp_profile= data.snmp_profile;
			customer_connection= data.customer_connection;
			device_link= data.device_link;
		}
		//
		var name_group= {
			'common': [
				'sys_descr', 'sys_object_id', 'sys_uptime', 'model_name', 'hardware_rev', 'firmware_rev', 'serial_number',
				'cpu_usage_5sec', 'cpu_usage_1min', 'cpu_usage_5min', 'cpu_usage',
				'temperature'
			],
			'vlan': [
				'vlan_name', 'vlan_egress', 'vlan_untagged', 'if_name'
			],
			'fdb': [
				 'fdb_table', 'if_name'
			],
			'arp': [
				 'arp_table', 'if_name'
			],
			'ip': [
				 'ip_interface', 'ip_netmask', 'if_name'
			],
			'route': [
				 'route_interface', 'route_netmask', 'route_nexthop', 'if_name'
			],
		
			'interface_common':
			[
				'if_descr', 'if_mtu'
			],
			'interface_status':
			[
				'if_oper_status', 'if_admin_status', 'if_speed', 'if_alias'
			],
			'interface_in_octets':
			[
				snmp_profile.data.counter64?'if_in_octets_64':'if_in_octets'
			],
			'interface_out_octets':
			[
				snmp_profile.data.counter64?'if_out_octets_64':'if_out_octets'
			],
		
		};
		var interface_stage= 0; // первоначальая стадия отображения таблицы интерфейсов
		var interface_stage_handle= 0;
		var snmp_data_update_period= { // период обновления данных соотв. групп по SNMP (в миллисекундах)
			'common': 5000,
			'vlan': 7000,
			'fdb': 15000,
			'arp': 10000,
			'ip': 9000,
			'route': 9000,
			
			'interface_common': 5000,
			'interface_status': 5000,
			'interface_in_octets': +snmp_profile.data.poll_interval?+snmp_profile.data.poll_interval*1000:5000,
			'interface_out_octets': +snmp_profile.data.poll_interval?+snmp_profile.data.poll_interval*1000:5000
		};
		var snmp_request_count= {}; // число SNMP запросов сделанное для каждой группы : group -> count
		var oid_group= {}; // список OID соответствующий оборудованию по группам (name_group)
		var oid_name= {}; // обратное соответствие: OID -> name (например: ".1.3.6.1.2.1.1.1.0" -> "sys_descr")
		//
		var if_table_data= {}; // данные таблицы интерфейсов (ключ - индекс интерфейса)
		var if_rate_data= {}; // данные для расчета скорости на интерфейсах : 
								// if_index -> {'if_in_octets', 'if_out_octets'} -> {'rate_prev', 'octets_prev', 'ts_perv'}
		var autoupdate_snmp_timer= undefined; // таймер автоматического обновления данных SNMP в карточке оборудования
		var autoupdate_sensor_timer= undefined; // таймер автоматического обновления сенсоров в карточке оборудования
		var snmp_data_busy= {}; // флаги активной передачи данных по SNMP для групп (name_group -> 0/1)
		var snmp_data_timestamp= {}; // временная метка (браузера) в миллисекундах последних SNMP данных для групп (name_group -> timestamp)
		var snmp_main_data= {}; // флаги готовности "основной" информации
		//
		// инициализация SNMP данных
		function init_snmp_data(){
			//
			// формируем соответствие OID			
			//
			$.each(name_group, function(group, v) {
				oid_group[group]= '';
				$.each(v, function(j, name) {
					var oid= oid_match[name];
					if (oid) {oid_group[group]+= oid + ' ';}
				});
			});
			//
			// формируем обратное соответствие: OID -> name
			//
			$.each(oid_match, function(i, v) {
				oid_name[v]= i;
			});
		}
		init_snmp_data();
		//
		// получить данные соединения по SNMP индексу интерфейса
		function get_connection(snmp_index) {
			var conn= '';
			var address_type= settings.address_type;
			var building_id= data.building_id;
			//
			$.each(customer_connection, function(i, v){
				var if_index= v.connection_if_index; // используем вычисленный индекс интерфейса (если задан)
				if (if_index == undefined) if_index= v.data2.value;
				//
				if (if_index == snmp_index) {
					conn= '<a customer_id="'+v.customer_id+'"><i class="fa fa-address-card-o" style="margin-right:8px;"></i>';
					if (building_id == v.address.building_id)
					{
						if (v.address.address_type-0 > 0) {
							var at= address_type[v.address.address_type];
							if (at != undefined && v.address.number != '') {
								conn+= address_type[v.address.address_type].short_name + ' ' + v.address.number;							
								// TODO: сделать формирование строки из ресурсов
								var s= '';	
								if (v.address.entrance.length) s+= 'подъезд ' + v.address.entrance;
								if (v.address.floor != 0) s+= (s.length?', ':'') + 'этаж ' + v.address.floor;
								if (s.length) conn+= ' ( ' + s + ' )';
							}
							else {
								conn+= v.address.name;
							}
						}
						else {
							conn+= v.address.name;
						}
					}
					else {
						conn+= v.address.name;
					}
					//
					conn+=	'</a>';
					return false;
				}
			});
			//
			$.each(device_link, function(i, v){
				//
				var p_device_id= undefined;
				var p_device_name;
				var p_device_ip;
				var p_device_port;
				//
				if (v.p0_device_id == device_id && v.p0_index == snmp_index)
				{
					p_device_id= v.p1_device_id;
					p_device_name= v.p1_device.name;
					p_device_ip= v.p1_device.ip;
					p_device_port= v.p1_name;
				}
				else if (v.p1_device_id == device_id && v.p1_index == snmp_index)
				{
					p_device_id= v.p0_device_id;
					p_device_name= v.p0_device.name;
					p_device_ip= v.p0_device.ip;
					p_device_port= v.p0_name;
				}
				//
				if (p_device_id != undefined)
				{
					if (conn.length) conn+= '<br>';
					conn+= '<a device_id="'+p_device_id+'"><i class="fa fa-server" style="margin-right:8px;"></i>';
					conn+= (p_device_name.length?p_device_name:p_device_ip) + ' : ' + p_device_port;
					conn+=	'</a>';
					return false;
				}
			});
			//
			return conn;
		}
		//
		// выборка по MAC в таблице FDB
		function filter_fdb_table() {
			var vlan= wnd.find('[name="fdb_select_vlan"]').val();
			var if_index= wnd.find('[name="fdb_select_interface"]').val();
			var mac= wnd.find('[name="fdb_mac_filter"]').val().replace(/\W/g, '').toUpperCase();
			//
			// скрываем/отображаем строки таблицы в соответствии с заданными параметрами
			var mac_count= 0;
			wnd.find('[name="tab_fdb"] table tbody tr').each(function(){
				var visible= true;
				if (visible && vlan && $(this).attr('vlan') != vlan) visible= false;
				if (visible && if_index && $(this).attr('if_index') != if_index) visible= false;
				//
				if (visible && mac.length)
				{
					var got_substring= false;
					var mac_= $(this).attr('mac')
					if (mac_.indexOf(mac) !== -1) {got_substring= true;}
					if (!got_substring) visible= false;
				}
				//
				$(this).css('display', (visible?'':'none'));
				if (visible) mac_count+= 1;
			});
			//
			wnd.find('[name="mac_count"]').text(mac_count);
		}
		//
		// обработчик выбора VLAN (выборка по FDB)
		wnd.find('[name="fdb_select_vlan"]').change(filter_fdb_table);
		// обработчик выбора порта (выборка по FDB)
		wnd.find('[name="fdb_select_interface"]').change(filter_fdb_table);
		//
		// выборка по IP/MAC в таблице ARP
		function filter_arp_table() {
			var if_index= wnd.find('[name="arp_select_interface"]').val();
			var mac= wnd.find('[name="arp_mac_filter"]').val().replace(/\W/g, '').toUpperCase();
			var ip= wnd.find('[name="arp_ip_filter"]').val().replace(/\s/g, '');
			//
			// скрываем/отображаем строки таблицы в соответствии с заданными параметрами
			var arp_count= 0;
			wnd.find('[name="tab_arp"] table tbody tr').each(function(){
				var visible= true;
				if (visible && if_index && $(this).attr('if_index') != if_index) visible= false;
				//
				if (visible && mac.length)
				{
					var got_substring= false;
					var mac_= $(this).attr('mac')
					if (mac_.indexOf(mac) !== -1) {got_substring= true;}
					if (!got_substring) visible= false;
				}
				if (visible && ip.length)
				{
					var got_substring= false;
					var ip_= $(this).attr('ip')
					if (ip_.indexOf(ip) !== -1) {got_substring= true;}
					if (!got_substring) visible= false;
				}
				//
				$(this).css('display', (visible?'':'none'));
				if (visible) arp_count+= 1;
			});
			//
			wnd.find('[name="arp_count"]').text(arp_count);
		}
		// обработчик выбора интерфейса (выборка ARP по IP/MAC)
		wnd.find('[name="arp_select_interface"]').change(filter_arp_table);
		//
		// выборка по IP в таблице IP
		function filter_ip_table() {
			var if_index= wnd.find('[name="ip_select_interface"]').val();
			var ip= wnd.find('[name="ip_ip_filter"]').val().replace(/\s/g, '');
			//
			// скрываем/отображаем строки таблицы в соответствии с заданными параметрами
			var ip_count= 0;
			wnd.find('[name="tab_ip"] table tbody tr').each(function(){
				var visible= true;
				if (visible && if_index && $(this).attr('if_index') != if_index) visible= false;
				//
				if (visible && ip.length)
				{
					var got_substring= false;
					var ip_= $(this).attr('ip')
					if (ip_.indexOf(ip) !== -1) {got_substring= true;}
					if (!got_substring) visible= false;
				}
				//
				$(this).css('display', (visible?'':'none'));
				if (visible) ip_count+= 1;
			});
			//
			wnd.find('[name="ip_count"]').text(ip_count);
		}
		// обработчик выбора интерфейса (выборка IP)
		wnd.find('[name="ip_select_interface"]').change(filter_ip_table);
		//
		// выборка по IP в таблице маршрутов
		function filter_route_table() {
			var if_index= wnd.find('[name="route_select_interface"]').val();
			var route= wnd.find('[name="route_ip_filter"]').val().replace(/\s/g, '');
			//
			// скрываем/отображаем строки таблицы в соответствии с заданными параметрами
			var route_count= 0;
			wnd.find('[name="tab_route"] table tbody tr').each(function(){
				var visible= true;
				if (visible && if_index && $(this).attr('if_index') != if_index) visible= false;
				//
				if (visible && route.length)
				{
					var got_substring= false;
					var route_= $(this).attr('route')
					if (route_.indexOf(route) !== -1) {got_substring= true;}
					if (!got_substring) visible= false;
				}
				//
				$(this).css('display', (visible?'':'none'));
				if (visible) route_count+= 1;
			});
			//
			wnd.find('[name="route_count"]').text(route_count);
		}
		// обработчик выбора интерфейса (выборка IP)
		wnd.find('[name="route_select_interface"]').change(filter_route_table);

		//
		// запускаем таймеры автообновлений
		function start_timer()
		{
			// запускаем таймер для автообновлений (SNMP)
			autoupdate_snmp_timer= setTimeout(function run() {
				get_snmp_data({'snmp_cache': 0});
				autoupdate_snmp_timer= setTimeout(run, 100);
			}, 0);//
			//
			// запускаем таймер для автообновлений сенсоров
			autoupdate_sensor_timer= setTimeout(function run() {
				get_sensor_data();
				autoupdate_sensor_timer= setTimeout(run, 2000);
			}, 2000);//
		}
		//
		// останавливаем таймеры автообновлений
		function stop_timer()
		{
			// останавливаем автообновление
			if (autoupdate_snmp_timer != undefined)
			{
				clearTimeout(autoupdate_snmp_timer);
				autoupdate_snmp_timer= undefined;
			}
			// останавливаем автообновление
			if (autoupdate_sensor_timer != undefined)
			{
				clearTimeout(autoupdate_sensor_timer);
				autoupdate_sensor_timer= undefined;
			}
		}
		
		// обработчик нажатия кнопки "Закрыть"
		wnd.find('[name="btn_close"]').click( function() {
			
			//
			stop_timer();
			
			//
			wnd.wm('close', true);
		});
		//
		// переключение в режим "Редактирование оборудования" (перезагрузка формы)
		wnd.find('[name="btn_edit"]').click(function(){
			var device_id= wnd.find('[name="device[id]"]').val();
			//
			// останавливаем автообновление
			if (autoupdate_snmp_timer != undefined)
			{
				clearTimeout(autoupdate_snmp_timer);
				autoupdate_snmp_timer= undefined;
			}
			// останавливаем автообновление
			if (autoupdate_sensor_timer != undefined)
			{
				clearTimeout(autoupdate_sensor_timer);
				autoupdate_sensor_timer= undefined;
			}
			//
			if (device_id)
				wnd.wm('reload', {'content':$.exec({
					'method':'bl_nms.device.device_edit_form.get',
					'params':{'device':{'id': device_id}}}).html});
		});
		//
		// обработчик ссылки редактирования комментария
		wnd.find('[name="edit_comment"]').click(function(){
			// открываем новое окно, загружаем данные
			wnd.wm('open', {
					'params': {'wnd_id': 'edit_comment'},
					'content':$.exec({'method':'bl_nms.device.device_comment_form.get',
						'params':{
							'device': {'id': wnd.find('[name="device[id]"]').val() }
						}}).html
			});
		});
		//
		// обработчик ввода в поле "Поиск по MAC" (FDB)
		wnd.find('[name="fdb_mac_filter"]').on('input', function(){
			filter_fdb_table();
		});
		//
		// обработчик кнопки очистки поля "Поиск по MAC" (FDB)
		wnd.find('[name="clear_fdb_mac_filter"]').click(function(){
			wnd.find('[name="fdb_mac_filter"]').val('');
			filter_fdb_table();
		});
		//
		// обработчик ввода в поле "Поиск по MAC" (ARP)
		wnd.find('[name="arp_mac_filter"]').on('input', function(){
			filter_arp_table();
		});
		//
		// обработчик кнопки очистки поля "Поиск по MAC" (ARP)
		wnd.find('[name="clear_arp_mac_filter"]').click(function(){
			wnd.find('[name="arp_mac_filter"]').val('');
			filter_arp_table();
		});
		//
		// обработчик ввода в поле "Поиск по IP" (ARP)
		wnd.find('[name="arp_ip_filter"]').on('input', function(){
			filter_arp_table();
		});
		//
		// обработчик кнопки очистки поля "Поиск по IP" (ARP)
		wnd.find('[name="clear_arp_ip_filter"]').click(function(){
			wnd.find('[name="arp_ip_filter"]').val('');
			filter_arp_table();
		});
		//
		// обработчик ввода в поле "Поиск по IP" (IP)
		wnd.find('[name="ip_ip_filter"]').on('input', function(){
			filter_ip_table();
		});
		//
		// обработчик кнопки очистки поля "Поиск по IP" (IP)
		wnd.find('[name="clear_ip_ip_filter"]').click(function(){
			wnd.find('[name="ip_ip_filter"]').val('');
			filter_ip_table();
		});
		//
		// обработчик ввода в поле "Поиск по IP" (маршруты)
		wnd.find('[name="route_ip_filter"]').on('input', function(){
			filter_route_table();
		});
		//
		// обработчик кнопки очистки поля "Поиск по IP" (маршруты)
		wnd.find('[name="clear_route_ip_filter"]').click(function(){
			wnd.find('[name="route_ip_filter"]').val('');
			filter_route_table();
		});
		//
		// обработчик кнопки "Карточка абонента"
		function open_customer(customer_id) {
			// проверяем что пользователь ещё не открыт
			var win_id= 'CUSTOMER' + '-' + customer_id;
			if ($('#' + win_id).length != 0)
			{
				// выводим окно на передний план
				$('#' + win_id).wm('show');
			}
			else
			{
				// открываем новое окно, загружаем в него данные
				$.fn.wm('open', {
					content:$.exec({
						'method':'bl_billing.customer.customer_card_form.get',
						'params':{
							'customer': { 'id': customer_id },
							'win_id': win_id
						}
					}).html
				});
			}
		}
		//
		// обработчик кнопки "Карточка оборудования"
		function open_device(device_id) {
			
			//
			stop_timer();
			
			// открываем новое окно, загружаем в него данные
			wnd.wm('open', {
				'params':{'wnd_id':'device_card'},
				'content':$.exec({'method':'bl_nms.device.device_card_form.get', target: null,
					'params':{'device':{'id': device_id}}})
			});
		}
		//
		// обаботчик ссылки "Карточка порта оборудования"
		function open_device_port(if_index) {
			var device_id= wnd.find('[name="device[id]"]').val();
			// открываем новое окно, загружаем в него данные
			wnd.wm('open', {
				'params':{'wnd_id':'device_port'},
				'content':$.exec({'method':'bl_nms.device.device_port_form.get', target: null,
					'params':{'connection':{'device_id': device_id, 'if_index': if_index}}})
			});
		}
		//
		// отображаем нужную страницу
		wnd.find('[name="device_tablist"] [data-toggle="tab"]:eq(0)').tab('show');
		//
		// отображаем/скрываем данные сенсоров
		wnd.find('[name="sensor_visibility_ctl"]').click(function(){
			var sensor_visibility= $(this).attr('sensor_visibility');
			var sensor_list= wnd.find('[name="sensor_list"]');
			//
			sensor_visibility= +sensor_visibility?0:1;
			//
			$(this).find('.fa').attr('class', sensor_visibility?'fa fa-chevron-up':'fa fa-chevron-down');
			sensor_list.css('display', sensor_visibility?'':'none');
			$(this).attr('sensor_visibility', sensor_visibility);
		});
		//
		// открываем карточку ТМЦ
		wnd.find('[name="inv_item_card"]').click(function(){
			// открываем новое окно, загружаем в него данные
			wnd.wm('open', {
				'params':{'wnd_id':'inv_item_card'},
				'content':$.exec({'method':'bl_inventory.inv_item.inv_item_form.get_by_sn', target: null,
					'params':{'serial_number': $(this).attr('serial_number')}
				})
			});
		});
		//
		// Конфигурация портов: обработчик меню "Добавить вручную"
		wnd.find('[name="port_config_add_manual"]').click(function() {
			// открываем новое окно, загружаем в него данные
			wnd.wm('open', {
				'params':{'wnd_id':'port_config_add_form'},
				'content':$.exec({'method':'bl_nms.device.device_port_config.get_add_form', target: null,
					'params':{'device_id': device_id}
				})
			});
		});
		//
		// Конфигурация портов: обработчик меню "Удалить выбранные порты"
		wnd.find('[name="port_config_del"]').click(function() {
			// определяем номера удаляемых строк
			var indexes= [];
			wnd.find('[name="port_config_data"] table tbody tr input[name="cb_port"]').each(function(index, element){
				if ($(this).prop('checked')) indexes.push(index);
			});
			//
			if (indexes.length) {
				//
				var device_id= wnd.find('[name="device[id]"]').val();
				//
				var result= $.exec({ 'method':'bl_nms.device.device_port_config.del', 
									'params': {'device_id': device_id, 'port_index': indexes}}).data;
				if (result && result.errno == 0) {
					// обновляем таблицу конфигурации портов
					get_port_config_data();
				}
			}

		});
		//
		// Конфигурация портов: выбор вкладки "Конфигурация портов"
		wnd.find('[name="device_tablist"] a[data-toggle="tab"]').on('shown.bs.tab', function (e) {
			wnd.find('[name="port_config_menu"]').css('display', ($(e.target).attr("port_config") == '1')?'':'none');
		});
		//
		// Конфигурация портов: выбор Tag/Untag
		wnd.find('[vlan_type].dropdown-menu a').click(function(){
			wnd.find('[name="btn_vlan_type"] [name="vlan_type"]').html($(this).html());
		});
		//
		// Конфигурация портов: выбор VLAN/QinQ
		wnd.find('[add_mode].dropdown-menu a').click(function(){
			var mode= $(this).html();
			wnd.find('[name="btn_add_mode"] [name="add_mode"]').html(mode);
			if (mode == 'VLAN') {
				wnd.find('[name="group_qinq"]').css('display', 'none');
				wnd.find('[name="group_vlan"]').css('display', '');
			} else {
				wnd.find('[name="group_vlan"]').css('display', 'none');
				wnd.find('[name="group_qinq"]').css('display', '');
			}
		});
		//
		// Конфигурация портов: внутренний номер VLAN в отображаемую строку
		function vlan_to_str(v) {
			//
			v+= '';
			//
			if (v.indexOf('-') == -1 && v.indexOf(':') == -1 && v.indexOf('u') == -1) {
				v+= 't';
			} else if (v.indexOf('-') != -1 && v.indexOf(':') == -1 && v.indexOf('u') == -1) {
				v+= 't';
			} else if (v.indexOf(':') != -1) {
				v= '['+v+']';
			}
			return v;
		}
		//
		// Конфигурация портов: обновить список VLAN на удаление
		function update_vlan_del_port_config() {
			var frame_vlan_to_remove= wnd.find('[name="vlan_to_remove"]');
			var html= '';
			var g_vlan_arr= [];
			//
			wnd.find('[name="port_config_data"] input[name="cb_port"]').each(function(){
				if (!$(this).prop('checked')) return true;
				//
				var vlan_el= $(this).parents('tr').find('td[name="vlan"]');
				var vlan_json= vlan_el.attr('vlan');
				var vlan_arr= JSON.parse(vlan_json);
				if (vlan_arr == undefined) vlan_arr= [];
				$.each(vlan_arr, function(k, v){
					if (!g_vlan_arr.includes(v)) {
						g_vlan_arr.push(v);
					}
				});
				//
			});
			//
			$.each(g_vlan_arr, function(k, v){
				html+= '<label><input name="cb_vlan" type="checkbox" vlan="'+v+'">'+vlan_to_str(v)+'</label>';
			});
			//
			frame_vlan_to_remove.html(html); 
			//
			wnd.find('button[name="btn_del_vlan"]').css('visibility', (g_vlan_arr.length == 0)?'hidden':'');
		}
		update_vlan_del_port_config();
		//
		// Конфигурация портов: обновить имена интерфейсов
		function update_port_config_ifnames() {
			//
			if (wnd.find('[name="port_config_data"] tbody tr').length > 0) {
				// загружаем список интерфейсов оборудования
				$.exec({'method': 'bl_nms.device.snmp.get',
						'params': {'device': {'id': device_id, 'name': 'port_list'}},
						'success': handle_port_list,
						'show_error': false
					   });
			}
		}
		//
		// Установка обработчиков для конфигурации портов
		function bind_port_config() {
			//
			// Конфигурация портов: обработчик чекбокса выбрать/снять_выбор всех портов
			wnd.find('[name="all_ports"][type="checkbox"]').change(function(){
				var checked= $(this).prop('checked');
				wnd.find('[name="port_config_data"] table tbody tr input[name="cb_port"]').prop('checked', checked);
				update_vlan_del_port_config();
			});
			//
			// Конфигурация портов: обработчик смены назначения порта
			wnd.find('[name="port_config_data"] table tbody tr select[name="usage"]').on('change', function (e) {
				//
				var v= $(this).val();
				//
				wnd.find('[name="port_config_data"] input[name="cb_port"]').each(function(){
					if (!$(this).prop('checked')) return true;
					var el= $(this).parents('tr').find('select[name="usage"]');
					el.val(v);
				});
				//
				save_port_config();
			});
			//
			// Конфигурация портов: редактирование номера порта
			wnd.find('a[edit_port]').click(function(){
				var td= $(this).parents('tr').find('td[name="number"]');
				var usage= $(this).parents('tr').find('select').val();
				//
				// открываем новое окно, загружаем в него данные
				wnd.wm('open', {
					'params':{'wnd_id':'port_number_edit_form', 'index': td.parent().index()},
					'content':$.exec({'method':'bl_nms.device.device_port_config.get_port_number_edit_form', target: null,
						'params':{port: {device_id: device_id, number: td.attr('number'), if_index: td.attr('if_index'), usage: usage, pon_rack: td.attr('pon_rack'), pon_slot: td.attr('pon_slot'), pon_port: td.attr('pon_port'), pon_onu_vlan: td.attr('pon_onu_vlan')}}
					})
				});
			});
			//
			update_port_config_ifnames();
		}
		bind_port_config();
		//
		// Конфигурация портов: сохранить таблицу конфигурации
		function save_port_config() {
			//
			var port_config= []; // port_config
			//
			wnd.find('[name="port_config_data"] tbody tr').each(function(){
				var tr= $(this);
				//
				var pc= {};
				pc.number= tr.find('td[name="number"]').attr('number').trim();
				pc.if_index= tr.find('td[name="number"]').attr('if_index').trim();
				pc.usage= tr.find('select[name="usage"]').val();
				pc.pon_rack= tr.find('td[name="number"]').attr('pon_rack').trim();
				pc.pon_slot= tr.find('td[name="number"]').attr('pon_slot').trim();
				pc.pon_port= tr.find('td[name="number"]').attr('pon_port').trim();
				pc.pon_onu_vlan= tr.find('td[name="number"]').attr('pon_onu_vlan').trim();
				//
				if (pc.pon_rack == '') delete pc.pon_rack;
				if (pc.pon_slot == '') delete pc.pon_slot;
				if (pc.pon_port == '') delete pc.pon_port;
				if (pc.pon_onu_vlan == '') delete pc.pon_onu_vlan;
				//
				pc.vlan= JSON.parse(tr.find('td[name="vlan"]').attr('vlan'));
				if (pc.vlan == undefined || pc.vlan == '') pc.vlan= [];
				//
				port_config.push(pc);
			});
			//
			var params= {
				device: {
					id: device_id,
					port_config: port_config
				}
			};													
			//
			$.exec({ 'method':'bl_nms.device.device_port_config.set', 'params': params });
		}
		//
		// Конфигурация портов: обновить представление таблицы (на основании данных JSON)
		function update_port_config_table() {
			wnd.find('[name="port_config_data"] tbody tr').each(function(){
				var tr= $(this);
				//
				var vlan_arr= JSON.parse(tr.find('td[name="vlan"]').attr('vlan'));
				var vlan_str= '';
				$.each(vlan_arr, function(k, v){
					if (vlan_str.length > 0) vlan_str+= ', ';
					vlan_str+= vlan_to_str(v);
				});
				//
				tr.find('td[name="vlan"]').html(vlan_str);
			});
		}
		update_port_config_table();
		
		//
		// Конфигурация портов: обработчик выбора порта
		wnd.find('[name="port_config_data"] table tbody tr input[name="cb_port"]').on('change', function (e) {
			update_vlan_del_port_config();
		});
		//
		// Конфигурация портов: добавить VLAN
		wnd.find('input[name="btn_add_vlan"]').click(function(){
			//
			var add_vlan_incremental= false;
			var vlan= undefined;
			//
			var vlan_type= wnd.find('span[name="vlan_type"]').html();
			var mode= wnd.find('[name="btn_add_mode"] [name="add_mode"]').html();
			if (mode == 'VLAN') {
				vlan= wnd.find('input[name="vlan_number"]').val();
				if (vlan.length == 0) return;
				// разбираем ввод
				if (vlan.indexOf('-') != -1) { // диапазон VLAN
					if (vlan_type != 'Tag') return;
					var a= vlan.split('-');
					if (a.length != 2) return;
					var v1= parseInt(a[0]);
					var v2= parseInt(a[1]);
					//
					if (v1 <= 0 || v1 >= 4096) return;
					if (v2 <= 0 || v2 >= 4096) return;
					if (v1 >= v2) return ;
					//
					vlan= v1 + '-' + v2;
				}
				else {
					if (vlan.substr(vlan.length - 1) == '+') add_vlan_incremental= true; // инкрементальное добавление
					//
					vlan= parseInt(vlan);
					if (vlan <= 0 || vlan >= 4096) return;
					//
					if (vlan_type == 'Untag') vlan= vlan + 'u';
					else vlan+= '';
				}
				//
			} else { // QinQ
				var s_vlan= wnd.find('input[name="s_vlan_number"]').val();
				if (s_vlan.length == 0) return;
				s_vlan= parseInt(s_vlan);
				if (s_vlan <= 0 || s_vlan >= 4096) return;
				//
				var c_vlan= wnd.find('input[name="c_vlan_number"]').val();
				if (c_vlan.length > 0) {
					if (c_vlan.indexOf('-') != -1) { // диапазон VLAN
						var a= c_vlan.split('-');
						if (a.length != 2) return;
						var v1= parseInt(a[0]);
						var v2= parseInt(a[1]);
						//
						if (v1 <= 0 || v1 >= 4096) return;
						if (v2 <= 0 || v2 >= 4096) return;
						if (v1 >= v2) return;
						//
						c_vlan= v1 + '-' + v2;
					}
					else {
						c_vlan= parseInt(c_vlan);
						if (c_vlan <= 0 || c_vlan >= 4096) return;
					}
				}
				//
				vlan= s_vlan + ':' + c_vlan;
			}
			//
			if (vlan == undefined ) return;
			//
			wnd.find('[name="port_config_data"] input[name="cb_port"]').each(function(){
				if (!$(this).prop('checked')) return true;
				var vlan_el= $(this).parents('tr').find('td[name="vlan"]');
				var vlan_json= vlan_el.attr('vlan');
				var vlan_arr= JSON.parse(vlan_json);
				if (vlan_arr == undefined || vlan_arr == '') vlan_arr= [];
				if (!vlan_arr.includes(vlan)) {
					vlan_arr.push(vlan);
				}
				//
				vlan_json= JSON.stringify(vlan_arr);
				vlan_el.attr('vlan', vlan_json);
				//
				if (add_vlan_incremental) {
					var untag= false;
					var vlan_s= vlan + '';
					if (vlan_s.substr(vlan_s.length - 1) == 'u') untag= true;
					vlan= parseInt(vlan_s);
					vlan++;
					if (untag) vlan+= 'u';
					vlan+='';
				}				
			});
			//
			update_port_config_table();
			update_vlan_del_port_config();
			save_port_config();
		});
		//
		// Конфигурация портов: удалить VLAN
		wnd.find('button[name="btn_del_vlan"]').click(function(){
			//
			var vlan_to_remove= [];
			wnd.find('[name="vlan_to_remove"] input[name="cb_vlan"]').each(function(){
				if (!$(this).prop('checked')) return true;
				var vlan= $(this).attr('vlan');
				if (!vlan_to_remove.includes(vlan)) {
					vlan_to_remove.push(vlan);
				}
			});
			//
			wnd.find('[name="port_config_data"] input[name="cb_port"]').each(function(){
				if (!$(this).prop('checked')) return true;
				var vlan_el= $(this).parents('tr').find('td[name="vlan"]');
				var vlan_json= vlan_el.attr('vlan');
				var vlan_arr= JSON.parse(vlan_json);
				if (vlan_arr == undefined) vlan_arr= [];
				//
				$.each(vlan_to_remove, function(k, v){
					var index= vlan_arr.indexOf(v);
					if (index == -1) index= vlan_arr.indexOf(parseInt(v));
					if (index !== -1) {
  						vlan_arr.splice(index, 1);
					}
				});
				//
				vlan_json= JSON.stringify(vlan_arr);
				vlan_el.attr('vlan', vlan_json);
				//
			});
			//
			update_port_config_table();
			update_vlan_del_port_config();
			save_port_config();
		});
		//
		//
		
												   
		// IP(unsigned long) в строку
		function inet_ntoa(ip) {
			//return ( (ip>>>24) +'.' + (ip>>16 & 255) +'.' + (ip>>8 & 255) +'.' + (ip & 255) );
			return ( (ip & 255) + '.' + (ip>>8 & 255) + '.' +  (ip>>16 & 255) + '.' + (ip>>>24) );
		}		
		//
		// Netmask(unsigned long) в строку (CIDR)
		function inet_ntoc(ip) {
			var n= 0;
			while (+ip)
			{
				n++;
				ip>>>=1;
			}
			return n;
		}
		//
		// возвращает строку (при необходимости конвертирует массив чисел в строку) + поддержка UTF-8
		function data_to_string(data) {
			if (Array.isArray(data)) {
				const extraByteMap = [1, 1, 1, 1, 2, 2, 3, 0];
				var count = data.length;
				var str = '';
				for (var index = 0; index < count;) {
					var ch = data[index++];
					if (ch & 0x80) {
						var extra = extraByteMap[(ch >> 3) & 0x07];
						if (!(ch & 0x40) || !extra || ((index + extra) > count))
							return null;

						ch = ch & (0x3F >> extra);
						for (; extra > 0; extra -= 1) {
							var chx = data[index++];
							if ((chx & 0xC0) != 0x80)
								return null;

							ch = (ch << 6) | (chx & 0x3F);
						}
					}
					str+= String.fromCharCode(ch);
				}
				return str;
			}
			return data;
		}		
		
		
		//
		// перевести значение скорости передачи данных в текстовый вид удобный для восприятия
		function get_rate_text(rate)
		{
			var text= '';
			//
			if (rate != undefined)
			{
				if (rate >= 1000000000) text= (rate/1000000000).toFixed(2) + ' Гбит/с';
				else if (rate >= 1000000) text= (rate/1000000).toFixed(2) + ' Мбит/с';
				else if (rate >= 1000) text+= (rate/1000).toFixed(2) + ' Кбит/с';
				else text+= rate.toFixed(0) + ' бит/с';
			}
			//
			return text;
		}
		//
		// обновление карточки оборудования (общая информация)
		function update_common_data(request) {
			//
			var result= request.response.data;
			if (result && result.errno == 0)
			{	
				// console.log('got common data');
				var oid_data= result.oid_data;
				//
				$.each(oid_data, function(oid, value){
					var name= oid_name[oid];
					if (!name) return true;
					value= data_to_string(value);
					//
					var el= wnd.find('[snmp="common.'+name+'"]');
					if (el)
					{
						switch (name)
						{
							case 'sys_object_id':
								sys_object_id= value;
								break;
							case 'sys_descr':
								value= value.replace(/\n/g, '<br>');
								el.html(value);
								break;
							case 'sys_uptime':
								var t= +value / 100;
								var sys_uptime= '';
								var d= t / 86400 | 0;
								var h= (t - d*86400) / 3600 | 0;
								var m= (t - d*86400 - h * 3600) / 60 | 0;
								var s= (t - d*86400 - h * 3600 - m * 60) | 0;
								value= (d?(d+' д. '):'') + (h?(h+' ч. '):'') + (m?(m+' мин. '):'') + (s?(s+' сек. '):'');
								el.text(value);
								break;
							case 'cpu_usage_5sec':
								el.text('5 сек: ' + value + '%');
								break;
							case 'cpu_usage_1min':
								el.text('1 мин: ' + value + '%');
								break;
							case 'cpu_usage_5min':
								el.text('5 мин: ' + value + '%');
								break;
							case 'cpu_usage':
								el.text(value + '%');
								break;
							case 'temperature':
								el.html(value + ' &deg;C');
								break;
							default:
								el.text(value);
						};

					}
				});
			}
		}
		//
		// обновление таблицы карточки оборудования (список интерфейсов) на основе if_table_data
		function update_interface_table()
		{
			var tbody= wnd.find('[name="tab_interfaces"] table tbody');
			var html= '';
			//
			Object.keys(if_table_data).sort(function(a, b){return a - b;}).forEach(function(index){
				var row= if_table_data[index];
				//
				var if_alias= '';
				if (row.if_alias != undefined) {
					if_alias= '<i class="comment">'+row.if_alias+'</i>';
				}
				//
				html+= '<tr>'+
					'<td>'+row.if_descr+if_alias+'</td>'+
					'<td>'+row.connection+'</td>'+
					'<td class="if-state">'+row.if_speed+'</td>'+
					'<td>'+row.if_mtu+'</td>'+
					'<td>'+row.if_out_octets+'</td>'+
					'<td>'+row.if_in_octets+'</td>'+
//					'<td>'+row.if_errors+'</td>'+
					'</tr>';
			});
			tbody.html(html);
			tbody.find('a[customer_id]').click(function(){open_customer($(this).attr('customer_id'));});
			tbody.find('a[interface_index]').click(function(){open_device_port($(this).attr('interface_index'));});
			tbody.find('a[device_id]').click(function(){open_device($(this).attr('device_id'));});
		}
		//
		// обновление данных карточки оборудования (список интерфейсов)
		function update_interface_data(request, group) {
			// индекс интерфейса из номера OID
			function if_index(oid) {return oid.substring(oid.lastIndexOf('.')+1);}
			//
			var result= request.response.data;
			if (result && result.errno == 0)
			{
				// console.log('got interface data ('+group+')');
				//
				var oid_data= result.oid_data;
				var oid_ts= result.oid_timestamp; // временные метки OID
				var data= {}; // объединенные данные
				//
				// объединяем данные полученные по SNMP в один массив (индекс - номер интерфейса)
				$.each(oid_data, function(oid, table){
					var name= oid_name[oid];
					if (!name) return true;
					//
					$.each(table, function(oid, value){
						if (!data[if_index(oid)]) data[if_index(oid)]= {};
						data[if_index(oid)][name]= value;
					});
				});
				$.each(oid_ts, function(oid, table){
					var name= oid_name[oid];
					if (!name) return true;
					//
					$.each(table, function(oid, ts){
						if (!data[if_index(oid)]) data[if_index(oid)]= {};
						data[if_index(oid)][name+'_ts']= ts[0]*1000 + ts[1]/1000000; // переводим в миллисекунды
					});
				});
				//
				// пустая строка данных таблицы
				var empty_row= {
					'if_descr': '',
					'if_alias': '',
					'if_speed': '',
					'if_mtu': '',
					'if_out_octets': '',
					'if_in_octets': '',
					'if_errors': '',
					'connection': ''
				};
				$.each(data, function(index, snmp){
					//
					if (if_table_data[index] == undefined) //if_table_data[index]= { ...empty_row}; // добавляем пустую строку
											if_table_data[index]= Object.assign({}, empty_row); // для совместимости с Microsoft Edge
					var row= if_table_data[index];
					//
					$.each(row, function(i, v){
						switch (i)
						{
							case 'if_descr':
								if (snmp.if_descr == undefined) break;
								//
								row[i]= '<a interface_index="'+index+'" style="color:black">'+data_to_string(snmp.if_descr)+'</a>';
								//
								break;
							case 'if_alias':
								//
								if (snmp.if_alias == undefined) break;
								//
								row[i]= data_to_string(snmp.if_alias);
								break;
							case 'if_speed':
								if (snmp.if_oper_status == undefined || snmp.if_speed == undefined) break;
								//
								var oper_status= +snmp.if_oper_status;
								var admin_status= +snmp.if_admin_status;
								var if_status= (oper_status == 1)?1:0;
								//
								if (!if_status)
								{
									if (snmp.if_speed == undefined) {v= '-';}
									else v= 'down';
									//
									if (admin_status == 2) {
										v= 'admin off';
									}
								}
								else
								{
									var speed= +snmp.if_speed;
									if (snmp.if_speed == undefined) {v= '-';}
									else if (speed == 0) {v= '-';}
									else if (speed >= 4294967295) {v= '10 Гбит/с';}
									else if (speed % 1000000000 == 0) {v= (speed / 1000000000) + ' Гбит/с';}
									else if (speed % 1000000 == 0) {v= (speed / 1000000) + ' Мбит/с';}
									else if (speed % 1000 == 0) {v= (speed / 1000) + ' Кбит/с';}
									else {v= speed + ' бит/с';}
								}
								//
								//
								if (snmp.if_speed == undefined) {
									row[i]= '<div>'+v+'</div>';
								}
								else if (!if_status) {
									if (admin_status == 2)
										row[i]= '<div class="if-state-admin-off">'+v+'</div>';
									else
										row[i]= '<div class="if-state-off">'+v+'</div>';
								}
								else
								{
									row[i]= '<div class="if-state-on">'+v+'</div>';
								}
								//
								break;
							case 'if_mtu':
								if (snmp.if_mtu == undefined) break;
								//
								if (snmp.if_mtu == 0) {row[i]= '-';}
								else row[i]= snmp.if_mtu;
								break;
							case 'if_out_octets':
							case 'if_in_octets':
								if (if_rate_data[index] == undefined) if_rate_data[index]= {};
								if (if_rate_data[index][i] == undefined) if_rate_data[index][i]= {'rate_prev': undefined, 'rate_recheck': 0};
								var rate_data= if_rate_data[index][i];
								var rate_prev= rate_data.rate_prev;
								var rate_recheck= rate_data.rate_recheck;
								var octets_prev= rate_data.octets_prev;
								var ts_prev= rate_data.ts_prev;
								var name_= i + (snmp_profile.data.counter64?'_64':'');
								var octets= snmp[name_];
								var ts= snmp[name_+'_ts'];
								//
								if (octets == undefined) {row[i]= get_rate_text(rate_prev);break;}
								//
								// console.log('octets['+name_+']= '+octets);
								//
								if (octets_prev != undefined && ts_prev != undefined && octets != undefined && ts != undefined
									&& octets > octets_prev && ts > ts_prev
								   )
								{
									var delta_octets= octets - octets_prev;
									var delta_ms= ts - ts_prev;
									//
									var rate= (delta_octets * 8 * 1000 / delta_ms) | 0;
									// проверяем рассчитанное значение скорости на корректность
									/*if (rate_recheck < 1 && rate_prev > 0 && (rate > rate_prev*1.3 || rate < rate_prev*0.7))
									{// отличие больше 30% -> перепроверяем
										//
										row[i]= get_rate_text(rate_prev);
										//
										rate_data.rate_recheck+= 1;
									}
									else */if (rate >= 0)
									{
										//
										row[i]= get_rate_text(rate);
										//
										rate_data.rate_prev= rate;
										rate_data.rate_recheck= 0;
									}
									// сохраняем значения счетчиков трафика и временную метку
									rate_data.octets_prev= octets;
									rate_data.ts_prev= ts;
								}
								else
								{
									row[i]= get_rate_text(rate_prev);
								}
								//
								// сохраняем значения счетчиков трафика и временную метку (в начале измерений)
								if (octets_prev == undefined && octets != undefined) rate_data.octets_prev= octets;
								if (ts_prev == undefined && octets != undefined) rate_data.ts_prev= ts;
								//
								break;
							case 'if_errors':
								break;
							case 'connection':
								row[i]= get_connection(index);
								break;
						}
					});
					//
				});
				//
				// обновляем таблицу
				update_interface_table();
				//
			}
		}
		//
		// обновление карточки VLAN (конфигурация VLAN)
		function update_vlan_data(request) {
			// номер VLAN из номера OID
			function vlan_number(oid) {return oid.substring(oid.lastIndexOf('.')+1);}
			// индекс интерфейса из номера OID
			function if_index(oid) {return oid.substring(oid.lastIndexOf('.')+1);}
			//
			var result= request.response.data;
			if (result && result.errno == 0)
			{
				// console.log('got vlan data');
				//
				var tbody= wnd.find('[name="tab_vlans"] table tbody');
				var oid_data= result.oid_data;
				var data= {}; // объединенные данные vlan
				var if_names= {}; // имена интерфейсов
				var html= '';
				//
				// объединяем данные полученные по SNMP в один массив (таблицу)
				$.each(oid_data, function(oid, table){
					var name= oid_name[oid];
					if (!name) return true;
					//
					$.each(table, function(oid, value){
						if (name == 'if_name')
						{
							var if_name= data_to_string(value);
							if_name= if_name.replace(/([a-zA-Z]{2})[a-zA-Z]*/, '$1');
							if_names[if_index(oid)]= if_name;
						}
						else
						{
							if (!data[vlan_number(oid)]) data[vlan_number(oid)]= {};
							data[vlan_number(oid)][name]= value;
						}
					});
				});
				//
				// столбцы таблицы
				var col= {
					'vlan_name': '',
					'vlan_ports': ''
				};
				$.each(data, function(vlan_number, snmp){

					// 'vlan_name', 'vlan_egress', 'vlan_untagged', 'if_name'
					//
					var if_list= {}; // результирующий список портов
					//
					$.each(col, function(i, v){
						col[i]= '';
						//
						switch (i)
						{
							case 'vlan_name':
								col[i]= 'Vlan '+ vlan_number + ' <i class="comment">'+data_to_string(snmp.vlan_name)+'</i>';
								break;
							case 'vlan_ports':
								// вычисляем номера портов из битовой последовательности
								['vlan_egress', 'vlan_untagged'].forEach(function(v){
									//
									var if_index= 1;
									//
									for (var b= 0; b < snmp[v].length; b++)
									{
										var byte= snmp[v][b];
										var mask= 128;
										for (var j= 0; j < 8; j++)
										{
											if (mask & byte) {
												if (v == 'vlan_egress')
													if_list[if_index]= {'if_name': if_names[if_index], 'untag': false};
												else
													if_list[if_index]['untag']= true;
											}
											mask>>=1;
											if_index++;
										}
									}
								});
								//
								for (var v of Object.values(if_list)){
									if (v.if_name == undefined) continue;
									if (col[i] != '') col[i]+= ', ';
									col[i]+= '<nobr>'+v.if_name + ' ' + (v.untag?'(U)':'(T)') + '</nobr>';
								}
								//
								break;
						}
					});
					//
					html+= '<tr>'+
						'<td>'+col.vlan_name+'</td>'+
						'<td>'+col.vlan_ports+'</td>'+
						'</tr>';
				});
				tbody.html(html);
			}
		}
		//
		// обновление таблицы FDB
		function update_fdb_data(request) {
			// индекс интерфейса из номера OID
			function if_index(oid) {return oid.substring(oid.lastIndexOf('.')+1);}
			//
			var result= request.response.data;
			if (result && result.errno == 0)
			{
				// console.log('got fdb data');
				//
				var tbody= wnd.find('[name="tab_fdb"] table tbody').first();
				var vlan_select= wnd.find('[name="fdb_select_vlan"]');
				var interface_select= wnd.find('[name="fdb_select_interface"]');
				var oid_data= result.oid_data;
				var data= []; // объединенные данные fdb
				var if_names= {}; // имена интерфейсов
				var vlan_list= {}; // номера вланов 'номер VLAN' -> 'число MAC'
				var if_index_list= {}; // номера индексов интерфейсов 'индекс интерфейса' -> 'число MAC'
				var html= '';
				//
				$.each(oid_data, function(oid, table){
					var name= oid_name[oid];
					if (!name) return true;
					//
					$.each(table, function(oid, value){ // .1.3.6.1.2.1.17.7.1.2.2.1.2.1.204.45.224.17.136.231 = INTEGER: 26
						if (name == 'if_name')
						{
							var if_name= data_to_string(value);
							if_names[if_index(oid)]= if_name;
						}
						else if (name == 'fdb_table')
						{
							// преобразовываем строку в массив
							var a_oid= oid.split('.');
							if (a_oid.length < 8) return;
							// берем с конца 6 цифр - это MAC
							var mac= '';
							for (var i= a_oid.length - 6; i < a_oid.length; i++)
							{
								if (mac.length) mac+= ':';
								mac+= ('0'+(a_oid[i]-0).toString(16)).slice(-2);
							}
							mac= mac.toUpperCase();
							// берем 7ю цифру - это номер VLAN
							var vlan= a_oid[a_oid.length - 7];
							//
							if (vlan_list[vlan] == undefined) vlan_list[vlan]= 1;
							else vlan_list[vlan]+= 1;
							if (if_index_list[value] == undefined) if_index_list[value]= 1;
							else if_index_list[value]+= 1;
						
							// добавляем данные в массив
							data.push(
								{
									'mac': mac,
									'vlan': vlan,
									'if_index': value // значение OID - индекс порта(интерфейса)
								}
							);
						}
					});
				});
				//
				//
				// столбцы таблицы
				var col= {
					'mac': '',
					'vlan': '',
					'if_name': ''
				};
				$.each(data, function(index, snmp){
					//
					$.each(col, function(i, v){
						col[i]= '';
						//
						switch (i)
						{
							case 'mac':
								col[i]= snmp.mac;
								break;
							case 'vlan':
								col[i]= 'Vlan '+snmp.vlan;
								break;
							case 'if_name':
								// получаем имя порта(интерфейса)
								var if_name= (snmp.if_index != 0)?if_names[snmp.if_index]:'CPU';
								if (if_name == undefined) if_name= '';
								col[i]= if_name;
								break;
						}
					});
					//
					var mac_= col.mac.replace(/:/g, '');
					html+= '<tr mac="'+mac_+'" vlan="'+snmp.vlan+'" if_index="'+snmp.if_index+'">'+
						'<td>'+col.mac+'</td>'+
						'<td>'+col.vlan+'</td>'+
						'<td>'+col.if_name+'</td>'+
						'</tr>';
				});
				tbody.html(html);
				//
				// обновляем выпадающий список VLAN
				var selected_vlan= vlan_select.val();
				vlan_select.find('option').not('[value=""]').remove(); // удаляем VLANы из списка
				$.each(vlan_list, function(i, v){
					vlan_select.append('<option value="'+i+'" '+(selected_vlan==i?'selected':'')+'>'+i+'  ( '+v+' MAC )</option>');
				});
				//
				// обновляем выпадающий список интерфейсов
				var selected_interface= interface_select.val();
				interface_select.find('option').not('[value=""]').remove(); // удаляем интерфейсы из списка
				$.each(if_index_list, function(i, v){
					// получаем имя порта(интерфейса)
					var if_name= (i != 0)?if_names[i]:'CPU';
					interface_select.append('<option value="'+i+'" '+(selected_interface==i?'selected':'')+'>'+if_name+'  ( '+v+' MAC )</option>');
				});
				//
				// обновляем выборку
				filter_fdb_table();
				//
				//
			}
		}
		//
		// обновление таблицы ARP
		function update_arp_data(request) {
			// индекс интерфейса из номера OID
			function if_index(oid) {return oid.substring(oid.lastIndexOf('.')+1);}
			//
			var result= request.response.data;
			if (result && result.errno == 0)
			{
				// console.log('got arp data');
				//
				var tbody= wnd.find('[name="tab_arp"] table tbody');
				var interface_select= wnd.find('[name="arp_select_interface"]');
				//var type_select= wnd.find('[name="arp_select_type"]');
				var oid_data= result.oid_data;
				var data= []; // объединенные данные arp
				var if_names= {}; // имена интерфейсов
				var if_index_list= {}; // номера индексов интерфейсов 'индекс интерфейса' -> 'число ARP'
				var html= '';
				//
				$.each(oid_data, function(oid, table){
					var name= oid_name[oid];
					if (!name) return true;
					//
					$.each(table, function(oid, value){
						if (name == 'if_name')
						{
							var if_name= data_to_string(value);
							if_names[if_index(oid)]= if_name;
						}
						else if (name == 'arp_table')
						{ // .1.3.6.1.2.1.4.22.1.2.11011.10.11.0.1 = Hex-STRING: 90 E2 BA F1 31 45 
							// преобразовываем строку в массив
							var a_oid= oid.split('.');
							if (a_oid.length < 5) return;
							// берем с конца 4 цифры - это IP
							var ip= '';
							for (var i= a_oid.length - 4; i < a_oid.length; i++)
							{
								if (ip.length) ip+= '.';
								ip+= a_oid[i];
							}
							// берем 5ю цифру - это номер интерфейса
							let if_index= a_oid[a_oid.length - 5];
							// преобразовываем массив чисел (MAC) в строку
							var mac= '';
							value.forEach(function(v){
								if (mac.length) mac+= ':';
								mac+= ('0'+(v-0).toString(16)).slice(-2);
							});
							mac= mac.toUpperCase();
							//
							if (if_index_list[if_index] == undefined) if_index_list[if_index]= 1;
							else if_index_list[if_index]+= 1;
						
							// добавляем данные в массив
							data.push(
								{
									'ip': ip,
									'mac': mac,
									'if_index': if_index
								}
							);
						}
					});
				});
				//
				//
				// столбцы таблицы
				var col= {
					'ip': '',
					'mac': '',
					'if_name': ''
				};
				$.each(data, function(index, snmp){
					//
					$.each(col, function(i, v){
						col[i]= '';
						//
						switch (i)
						{
							case 'ip':
								col[i]= snmp.ip;
								break;
							case 'mac':
								col[i]= snmp.mac;
								break;
							case 'if_name':
								// получаем имя интерфейса
								var if_name= if_names[snmp.if_index];
								if (if_name == undefined) if_name= '-';
								col[i]= if_name;
								break;
						}
					});
					//
					var mac_= col.mac.replace(/:/g, '');
					html+= '<tr mac="'+mac_+'" ip="'+snmp.ip+'" if_index="'+snmp.if_index+'">'+
						'<td>'+col.ip+'</td>'+
						'<td>'+col.mac+'</td>'+
						'<td>'+col.if_name+'</td>'+
						'</tr>';
				});
				tbody.html(html);
				//
				// обновляем выпадающий список интерфейсов
				var selected_interface= interface_select.val();
				interface_select.find('option').not('[value=""]').remove(); // удаляем интерфейсы из списка
				$.each(if_index_list, function(i, v){
					// получаем имя интерфейса
					var if_name= if_names[i];
					if (if_name == undefined) if_name= '-';
					interface_select.append('<option value="'+i+'" '+(selected_interface==i?'selected':'')+'>'+if_name+'  ( '+v+' ARP )</option>');

				});
				//
				// обновляем выборку
				filter_arp_table();
				//
				//
			}
		}
		//
		// обновление таблицы IP
		function update_ip_data(request) {
			// индекс интерфейса из номера OID
			function if_index(oid) {return oid.substring(oid.lastIndexOf('.')+1);}
			//
			var result= request.response.data;
			if (result && result.errno == 0)
			{
				// console.log('got ip data');
				//
				var tbody= wnd.find('[name="tab_ip"] table tbody');
				var interface_select= wnd.find('[name="ip_select_interface"]');
				var oid_data= result.oid_data;
				var data= {}; // объединенные данные ip
				var if_names= {}; // имена интерфейсов
				var if_index_list= {}; // номера индексов интерфейсов 'индекс интерфейса' -> 'число IP'
				var html= '';
				//
				$.each(oid_data, function(oid, table){
					var name= oid_name[oid];
					if (!name) return true;
					//
					$.each(table, function(oid, value){
						if (name == 'if_name')
						{
							var if_name= data_to_string(value);
							if_names[if_index(oid)]= if_name;
						}
						else
						{ // .1.3.6.1.2.1.4.20.1.2.10.11.1.1 = INTEGER: 5121
							// преобразовываем строку в массив
							var a_oid= oid.split('.');
							if (a_oid.length < 4) return;
							// берем с конца 4 цифры - это IP
							var ip= '';
							for (var i= a_oid.length - 4; i < a_oid.length; i++)
							{
								if (ip.length) ip+= '.';
								ip+= a_oid[i];
							}
							if (data[ip] == undefined) data[ip]= {};
							//
							if (name == 'ip_interface')
							{
								//
								if (if_index_list[value] == undefined) if_index_list[value]= 1;
								else if_index_list[value]+= 1;
							}
							//
							data[ip][name]= value;
						}
					});
				});
				//
				//
				// столбцы таблицы
				var col= {
					'ip': '',
					'if_name': '',
					'netmask': ''
				};
				$.each(data, function(ip, snmp){
					//
					$.each(col, function(i, v){
						col[i]= '';
						//
						switch (i)
						{
							case 'ip':
								col[i]= ip;
								break;
							case 'if_name':
								// получаем имя интерфейса
								var if_name= if_names[snmp.ip_interface];
								if (if_name == undefined) if_name= '-';
								col[i]= if_name;
								break;
							case 'netmask':
								col[i]= inet_ntoa(snmp.ip_netmask);
								break;

						}
					});
					//
					html+= '<tr ip="'+ip+'" if_index="'+snmp.ip_interface+'">'+
						'<td>'+col.ip+'</td>'+
						'<td>'+col.netmask+'</td>'+
						'<td>'+col.if_name+'</td>'+
						'</tr>';
				});
				tbody.html(html);
				//
				// обновляем выпадающий список интерфейсов
				var selected_interface= interface_select.val();
				interface_select.find('option').not('[value=""]').remove(); // удаляем интерфейсы из списка
				$.each(if_index_list, function(i, v){
					// получаем имя интерфейса
					var if_name= if_names[i];
					if (if_name == undefined) if_name= '-';
					interface_select.append('<option value="'+i+'" '+(selected_interface==i?'selected':'')+'>'+if_name+'  ( '+v+' IP )</option>');

				});
				//
				// обновляем выборку
				filter_ip_table();
				//
				//
			}
		}
		//
		// обновление таблицы маршрутов
		function update_route_data(request) {
			// индекс интерфейса из номера OID
			function if_index(oid) {return oid.substring(oid.lastIndexOf('.')+1);}
			//
			var result= request.response.data;
			if (result && result.errno == 0)
			{
				// console.log('got route data');
				//
				var tbody= wnd.find('[name="tab_route"] table tbody');
				var interface_select= wnd.find('[name="route_select_interface"]');
				var oid_data= result.oid_data;
				var data= {}; // объединенные данные ip
				var if_names= {}; // имена интерфейсов
				var if_index_list= {}; // номера индексов интерфейсов 'индекс интерфейса' -> 'число маршрутов'
				var html= '';
				//
				$.each(oid_data, function(oid, table){
					var name= oid_name[oid];
					if (!name) return true;
					//
					$.each(table, function(oid, value){
						if (name == 'if_name')
						{
							var if_name= data_to_string(value);
							if_names[if_index(oid)]= if_name;
						}
						else
						{ // .1.3.6.1.2.1.4.21.1.2.0.0.0.0 = INTEGER: 5121
							// преобразовываем строку в массив
							var a_oid= oid.split('.');
							if (a_oid.length < 4) return;
							// берем с конца 4 цифры - это подсеть
							var ip= '';
							for (var i= a_oid.length - 4; i < a_oid.length; i++)
							{
								if (ip.length) ip+= '.';
								ip+= a_oid[i];
							}
							if (data[ip] == undefined) data[ip]= {};
							//
							if (name == 'route_interface')
							{
								//
								if (if_index_list[value] == undefined) if_index_list[value]= 1;
								else if_index_list[value]+= 1;
							}
							//
							data[ip][name]= value;
						}
					});
				});
				//
				//
				// столбцы таблицы
				var col= {
					'network': '',
					'gateway': '',
					'if_name': ''
				};
				$.each(data, function(ip, snmp){
					//
					$.each(col, function(i, v){
						col[i]= '';
						//
						switch (i)
						{
							case 'network':
								col[i]= ip + '/'+inet_ntoc(snmp.route_netmask);
								break;
							case 'gateway':
								col[i]= +snmp.route_nexthop?inet_ntoa(snmp.route_nexthop):'-';
								break;
							case 'if_name':
								// получаем имя интерфейса
								var if_name= if_names[snmp.route_interface];
								if (if_name == undefined) if_name= '-';
								col[i]= if_name;
								break;

						}
					});
					//
					html+= '<tr route="'+col.network+'" if_index="'+snmp.route_interface+'">'+
						'<td>'+col.network+'</td>'+
						'<td>'+col.gateway+'</td>'+
						'<td>'+col.if_name+'</td>'+
						'</tr>';
				});
				tbody.html(html);
				//
				// обновляем выпадающий список интерфейсов
				var selected_interface= interface_select.val();
				interface_select.find('option').not('[value=""]').remove(); // удаляем интерфейсы из списка
				$.each(if_index_list, function(i, v){
					// получаем имя интерфейса
					var if_name= if_names[i];
					if (if_name == undefined) if_name= '-';
					interface_select.append('<option value="'+i+'" '+(selected_interface==i?'selected':'')+'>'+if_name+'  ( маршрутов: '+v+' )</option>');

				});
				//
				// обновляем выборку
				filter_route_table();
				//
				//
			}
		}
		//
		// обновление информации по сенсорам (и общему статусу оборудования)
		function update_sensor_data(request){
			//
			// console.log('got sensor data');
			//
			var sensor_list= wnd.find('[name="sensor_list"] > td');
			sensor_list.html(request.response.html);
			//
			var t= sensor_list.find('table[device_state]');
			// обновляем статус оборудования
			var device_state= wnd.find('[name="device_state"]');
			device_state.find('[state]').attr('state', t.attr('device_state'));
			device_state.find('span[state_name]').text(t.attr('device_state_name'));
		}
		//
		// обновление таблицы конфигурации портов
		function update_port_config_data(request) {
			//
			// console.log('got port_config data');
			//
			var port_config_data= wnd.find('[name="port_config_data"]');
			port_config_data.html(request.response.html);
			//
			bind_port_config();
			//
			update_port_config_table();
			update_vlan_del_port_config();
		}
		//
		// обновление имен интерфейсов в таблице конфигурации портов
		function handle_port_list(request){
			var device_id= request.params.device.id;
			var result= request.response.data;
			if (result.errno == 0)
			{
				wnd.find('[name="port_config_data"] tbody tr td[name="number"]').each(function(){
					var td= $(this);
					//
					var ok= false;
					var if_index= td.attr('if_index');
					$.each(result.port, function(i, v){
						if (v.index == if_index) {
							$('i.comment', td).text(v.name);
							ok= true;
							return false;
						}
					});
					if (!ok) $('i.comment', td).text('');
					//
				});
			}
		}
		
		//
		// запрашиваем данные (SNMP)
		function get_snmp_data(params)
		{
			var snmp_cache= params.snmp_cache?1:0;
			//var device_id= wnd.find('[name="device[id]"]').val();
			var timestamp= Date.now();
			//
			//
			//
			['common', 'interface_common', 'interface_status', 'interface_in_octets', 'interface_out_octets', 'vlan', 'fdb', 'arp', 'ip', 'route'].forEach(function(group){
			//['common', 'vlan'].forEach(function(group){
				if (!snmp_data_busy[group] &&  (snmp_data_timestamp[group] == undefined || +snmp_data_timestamp[group]+snmp_data_update_period[group] < timestamp))
				{
					if (group != 'common' && group != 'interface_common' && group != 'interface_status') {
						if (!snmp_main_data['common'] || !snmp_main_data['interface_common'] || !snmp_main_data['interface_status']) return false;
					}
					//
					// console.log('send SNMP request for data ('+group+'), snmp_data_busy: ' + snmp_data_busy[group]);
					//
					snmp_data_busy[group]= true;
					//snmp_data_timestamp[group]= snmp_cache?0:timestamp;
					snmp_data_timestamp[group]= timestamp;
					var oid_timestamp= 0; // флаг необходимости добавлять временные метки к возвращаемым данным
					var fn_update_data= undefined; // ф-я обновления данных соотв. группы
					//
					if (snmp_request_count[group] == undefined) snmp_request_count[group]= 0;
					//
					switch (group)
					{
						case 'common': 
							snmp_data_timestamp[group]= snmp_cache?0:(snmp_request_count[group] < 1)?(timestamp - snmp_data_update_period[group] + 2000):timestamp;
							fn_update_data= update_common_data; break;
						case 'interface_in_octets': 
						case 'interface_out_octets': oid_timestamp= 1; 
							if (snmp_request_count[group] < 1) snmp_data_timestamp[group]= 0;
							else if (snmp_request_count[group] < 3) snmp_data_timestamp[group]= timestamp - snmp_data_update_period[group] + 500;
							fn_update_data= update_interface_data; break;
						case 'interface_common': 
						case 'interface_status': 
							snmp_data_timestamp[group]= snmp_cache?0:timestamp;
							fn_update_data= update_interface_data; break;
						case 'vlan': fn_update_data= update_vlan_data; break;
						case 'fdb': fn_update_data= update_fdb_data;
							snmp_data_timestamp[group]= snmp_cache?0:(snmp_request_count[group] < 2)?(timestamp - snmp_data_update_period[group] + 5000):timestamp;
							break;
						case 'arp': fn_update_data= update_arp_data;
							snmp_data_timestamp[group]= snmp_cache?0:(snmp_request_count[group] < 2)?(timestamp - snmp_data_update_period[group] + 5000):timestamp;
							break;
						case 'ip': fn_update_data= update_ip_data;
							snmp_data_timestamp[group]= snmp_cache?0:(snmp_request_count[group] < 2)?(timestamp - snmp_data_update_period[group] + 5000):timestamp;
							break;
						case 'route': fn_update_data= update_route_data;
							snmp_data_timestamp[group]= snmp_cache?0:(snmp_request_count[group] < 2)?(timestamp - snmp_data_update_period[group] + 5000):timestamp;
							break;
						default:
							return;
					}
					//
					$.exec({'method': 'bl_nms.device.snmp.get',
							'params': {'device': {'id': device_id, 'oid': oid_group[group], 'snmp_cache': snmp_cache, 'oid_timestamp': oid_timestamp}},
							'success': function(request) {
								snmp_data_busy[group]= false;
								//
								// console.log('got SNMP request data ('+group+'), snmp_data_busy: ' + snmp_data_busy[group]);
								//
								if (group=='interface_status') {
									if(!snmp_cache) snmp_main_data[group]= true;
								}
								else snmp_main_data[group]= true;
								//
								fn_update_data(request, group);
							},
							'error': function() {snmp_data_busy[group]= false;},
							'show_error': false
						   });
					//
					if (!snmp_cache) snmp_request_count[group]++;
					//
				}
			});
		}
		//
		// запрашиваем список сенсоров (состояния сенсоров)
		function get_sensor_data(params)
		{
			var device_id= wnd.find('[name="device[id]"]').val();
			//
			$.exec({'method': 'bl_nms.device.device_card_form.get',
					'params': {'device': {'id': device_id}, 'component': 'device_sensor'},
					'success': update_sensor_data,
					'show_error': false
				   });
		}
		//
		// запрашиваем конфигурацию портов оборудования
		function get_port_config_data(params)
		{
			var device_id= wnd.find('[name="device[id]"]').val();
			//
			$.exec({'method': 'bl_nms.device.device_card_form.get',
					'params': {'device': {'id': device_id}, 'component': 'port_config'},
					'success': update_port_config_data,
					'show_error': false
				   });
		}
		//
		// WM обработчик
		wnd.bind('WM_HANDLER', function(event, params){
			switch (params.msg_id)
			{
				//case 'WM_NOTIFY_CHILD_CHANGE':
				case 'WM_NOTIFY_CHILD_CLOSE':
				{
					switch (params.wnd_id)
					{
						case 'edit_comment':
						{
							// обновляем комментарий
							params.comment= params.comment.replace(/\n/g, '<br>');
							if (params.comment != '') wnd.find('[name="edit_comment"] span').html('');
							wnd.find('[name="device_comment"]').html(params.comment);
							//
							break;
						}
						case 'device_card':
						{
							//
							start_timer();
							//
							break;
						}
						case 'port_config_add_form':
						{// обновляем таблицу конфигурации портов
							get_port_config_data();
							break;
						}
						case 'port_number_edit_form':
						{
							wnd.find('[name="port_config_data"] tbody tr td[name="number"][if_index="'+params.if_index+'"]').attr('if_index', 0);
							// обновляем номер порта и номер интерфейса
							var td= wnd.find('[name="port_config_data"] tbody tr').eq(params.index).find('td[name="number"]');
							if (td.length) {
								td.attr('number', params.number);
								td.attr('if_index', params.if_index);
								td.attr('pon_rack', params.pon_rack);
								td.attr('pon_slot', params.pon_slot);
								td.attr('pon_port', params.pon_port);
								td.attr('pon_onu_vlan', params.pon_onu_vlan);
								$('span', td).text(params.number);
								//
								save_port_config();
								update_port_config_ifnames();
							}
							//
							break;
						}
					}
					break;
				}
			}
		});
//
		//
		// GO!
		get_snmp_data({'snmp_cache': 1});
		start_timer();
		//
		//
	}
}(jQuery);