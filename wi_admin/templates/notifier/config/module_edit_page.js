//
// редактирование конфигурации модуля "notifier"
//

+function ($) {
	'use strict';

	$.ctl.notifier_module_edit_page= function()
	{
		var div= $(this);
		var wnd= div.closest('.window');
		//
		//
		$.each(['sms', 'push', 'email', 'telegram'], function(i, v){
			//
			var vv= v+'_gateway';
			//
			// редактирование/удаление шлюза для рассылки уведомлений
			div.find('[name="edit_'+vv+'"]').click(function(){
				// открываем новое окно, загружаем в него данные
				var module_confg_data= wnd.find('[module_config_data]');
				var mc= module_confg_data.data('module_config');
				var index= $(this).attr('index');
				var gateway= mc[vv];
				//
				wnd.wm('open', {
					'params': {'wnd_id': 'module_config', [vv]: gateway, 'index': index },
					'content':$.exec({
						'method': 'notifier.config.get',
						'params': {[vv]: gateway[index]}
					}).html
				});
			});
			//
			// добавление шлюза для рассылки уведомлений
			div.find('[name="add_'+vv+'"]').click(function(){
				// открываем новое окно, загружаем в него данные
				var module_confg_data= wnd.find('[module_config_data]');
				var mc= module_confg_data.data('module_config');
				if (mc[vv] == undefined) mc[vv]= {};
				var gateway= mc[vv];
				//
				wnd.wm('open', {
					'params':{'wnd_id': 'module_config', [vv]: gateway },
					'content':$.exec({
						'method': 'notifier.config.get',
						'params': {
							'daemon_name': wnd.find('[name="daemon_name"]').val(),
							'module_name': wnd.find('[name="module_name"]').val(),
							[vv]: ''
						}
					}).html
				});
			});
			//
			//
		});
	}
}(jQuery);