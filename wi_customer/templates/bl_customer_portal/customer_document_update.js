

+(function($) {

	// обработка нажатия кнопки "Назад"
	//
	$('[name="btn_back"]').click(function(){
		$('[name="fm_customer_document_update"] [name="action_id"]').val($(this).attr('document_update_action'));
		$('[name="fm_customer_document_update"]').submit();
	});

	// обработка нажатия кнопки "Отправить на проверку"
	//
	$('[name="btn_new_document"]').click(function(){
		$('[name="progress"]').css('display','');
		setTimeout(() => {
			$('[name="fm_customer_document_update"] [name="method"]').val('new_document');
			$('[name="fm_customer_document_update"]').submit();
		}, "100");
	});
	// обработка выбора "Документ удостоверяющий личность"
	//
	$('[name="cd[customer_document_type]"]').change(function(){
		$('[name="fm_customer_document_update"] [name="method"]').val('customer_document_type');
		$('[name="fm_customer_document_update"]').submit();
	});
	//
	//
	$('div.attach-file-frame.not-attached').click(function(){
		var id= $(this).attr('attach_file');
		$('input[customer_document_file="'+id+'"]').click();
		//
	});
	$('div.cancel-file-link a').click(function(e){
		var div= $(this).parents('div.attach-file-frame');
		div.removeClass('attached').addClass('not-attached');
		//
		e.stopPropagation();
	});
	$(':file').on('change', function(e) {
		var div= $(this).siblings('div.attach-file-frame');
		$('div.cancel-file-link [filename]', div).text(this.files[0].name);
		div.removeClass('not-attached').addClass('attached');
	});
	//
	// задаем маску ввода (если есть)
	$('[maskedinput]').each(function(){
		var el= $(this);
		el.mask(el.attr('maskedinput'));
	});


}(jQuery));
