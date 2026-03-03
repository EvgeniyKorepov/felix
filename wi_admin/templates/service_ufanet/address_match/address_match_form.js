//
// форма выборки соответствия адресов для услугу SERVICE_UFANET
//

+function ($) {
	'use strict';

	$.ctl.service_ufanet_address_match_form= function()
	{
		var wnd= $(this);
		var fm= wnd.find('[name="fm_address_match"]');
		var select_result= wnd.find('[name="select_result"]');
		//
		// обработчик нажатия кнопки "Закрыть"
		wnd.find('[name="btn_close"]').click( function() {
			wnd.wm('close');
		});
		//
		// обработчик нажатия кнопки "Выбрать"
		wnd.find('[name="btn_select"]').click( function() {
			wnd.find('[name="address_match[limit_offset]"]').val(0);
			do_report();
		});
		//
		// ф-я формирования отчета
		function do_report() {
			//
			var fm= wnd.find('[name="fm_address_match"]');
			$.exec({method:'service_ufanet.address_match_form.select',
				'form':fm,
				'target':select_result});
			//
			// обработчик выбора страницы
			wnd.find('ul.pagination li[page]').click( function() {
				var page= $(this).attr('page');
				if (page > 0) page--;
				//
				wnd.find('[name="address_match[limit_offset]"]').val(
					wnd.find('select[name="address_match[limit_rows]"]').val() * page
				);
				//
				do_report();
			});
			// обработчик выбора числа записей на странице
			select_result.find('select[name="address_match[limit_rows]"]').change( function() {
				wnd.find('[name="address_match[limit_offset]"]').val(0);
				do_report();
			});
			//
			select_result.find('[city_dropdown]').click(function(){
				var data= $.exec({'method':'cat_address.address.select'}).data;
				var city_list= data['city'];
				var id= $(this).attr('id');
				var ul= $('ul', this);
				ul.empty();
				city_list.push({id: 0, name: 'не задан'});
				for (const city of city_list) {
					var li = $('<li id="'+id+'" city_id="'+ city.id +'"><a class="dropdown-item">'+city.name+'</a></li>')
					.click(function(){
						var el= $(this);
						$.exec({'method':'service_ufanet.address_match_form.set', params: {
							address_match: {
								id: el.attr('id'),
								city_id: el.attr('city_id')
							}
						}});
						do_report();
					});
					ul.append(li);
				}
			});
			//
			select_result.find('[street_dropdown]').click(function(){
				var city_id= $(this).attr('city_id');
				var data= $.exec({'method':'cat_address.address.select', params: {city_id: city_id}}).data;
				var street_list= data['street'];
				var id= $(this).attr('id');
				var ul= $('ul', this);
				ul.empty();
				street_list.push({id: 0, name: 'не задана'});
				for (const street of street_list) {
					var li = $('<li id="'+id+'" street_id="'+ street.id +'"><a class="dropdown-item">'+street.name+'</a></li>')
					.click(function(){
						var el= $(this);
						$.exec({'method':'service_ufanet.address_match_form.set', params: {
							address_match: {
								id: el.attr('id'),
								street_id: el.attr('street_id')
							}
						}});
						do_report();
					});
					ul.append(li);
				}
			});
			//
			select_result.find('[building_dropdown]').click(function(){
				var street_id= $(this).attr('street_id');
				var data= $.exec({'method':'cat_address.address.select', params: {street_id: street_id}}).data;
				var building_list= data['building'];
				var id= $(this).attr('id');
				var ul= $('ul', this);
				ul.empty();
				building_list.push({id: 0, name: 'не задан'});
				for (const building of building_list) {
					var li = $('<li id="'+id+'" building_id="'+ building.id +'"><a class="dropdown-item">'+building.name+'</a></li>')
					.click(function(){
						var el= $(this);
						$.exec({'method':'service_ufanet.address_match_form.set', params: {
							address_match: {
								id: el.attr('id'),
								building_id: el.attr('building_id')
							}
						}});
						do_report();
					});
					ul.append(li);
				}
			});
		}
		//
		// обработчик выбора "Дополнительные параметры"
		wnd.find('.collapse-ctl a').click(function(){
			var ctl= $(this).parent();
			if (ctl.attr('expanded') == 1)
			{// сворачиваем
				wnd.find('.collapse-data').slideUp('fast');
				ctl.attr('expanded', 0);
				ctl.find('.fa').attr('class', 'fa fa-chevron-down');
			}
			else
			{// разворачиваем
				wnd.find('.collapse-data').slideDown('fast')
				ctl.attr('expanded', 1);
				ctl.find('.fa').attr('class', 'fa fa-chevron-up');
			}
		});
		// 
	}

}(jQuery);