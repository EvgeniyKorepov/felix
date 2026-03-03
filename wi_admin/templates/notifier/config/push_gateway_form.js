//
// редактирование конфигурации модуля "notifier" (параметры Push шлюза)
//

+function ($) {
	'use strict';

	$.ctl.notifier_push_gateway_form= function()
	{
		var wnd= $(this);
		var params= wnd.data("params");
		var push_gateway= params['push_gateway'];
		var index= params['index'];
		//
		// обработчик нажатия кнопки "Отменить/Закрыть"
		wnd.find('[name="btn_close"]').click( function() {
			wnd.wm('close', false);
		});
		//
		// обработчик нажатия кнопки "Добавить/OK"
		wnd.find('[name="btn_ok"]').click( function() {
			// сохраняем данные формы
			if (!wnd.validate()) return;
			//
			var push_gateway_= wnd.find('[name="fm_module_config"]').serializeObject()['push_gateway'];
			//
			if (+push_gateway_.default)
			{
				$.each(push_gateway, function(i, v){
					delete v.default;
				});
			}
			//
			if (index !== undefined)
			{
				push_gateway[index]= push_gateway_;
			}
			else
			{
				var max_index= 400;
				$.each(push_gateway, function(k, v){
					if (k > max_index) max_index= k;
				})
				push_gateway[++max_index]= push_gateway_;
			}
			
			//
			wnd.wm('close');
		});
		//
		// обработчик нажатия кнопки "Удалить"
		wnd.find('[name="btn_delete"]').click( function() {
			$.confirm($(this).attr('confirm'), function() {
				delete push_gateway[index];
				wnd.wm('close');
			});
		});

		wnd.find('[name="btn_load_from_file"]').click( function(){
			var el= wnd.find('input[name="json"]');
			el.click();
		});
		//
		//
		wnd.find('[name="push_gateway[oauth2_default]"]').change(function(){			
			wnd.find('[name="oauth2_custom"]').css('display', $(this).prop('checked')?'none':'');
		});
		
		//
		// обработчик загрузки данных из JSON файла
		wnd.on('change', '[name="json"]:file', function(event) {
			const file = event.target.files[0]; // Get the first selected file
			if (file) {
				const reader = new FileReader();
				reader.onload = function(e) {
        			console.log(e.target.result);
					if (e.target.result) {
        				var obj= JSON.parse(e.target.result);
						const a = ["project_id", "client_email", "token_uri", "private_key"];
						for (const n of a) {
							wnd.find('[name="push_gateway[fcm]['+n+']"]').val(obj[n]);
						}
					}
				};
				reader.readAsText(file);
			}
		});
		
		//
		//
	}

}(jQuery);