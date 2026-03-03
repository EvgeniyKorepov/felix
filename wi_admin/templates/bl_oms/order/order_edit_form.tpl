<div id="{$win_id}" class="window {if !$order.id || $new_order}transparent{/if}" ctl="order_edit_form" {if $order.id && !$new_order}style="visibility: hidden"{/if} >
	<div class="modal-dialog modal-md4">
		<div class="modal-content">
		<form name="fm_order">
			<input name="order[id]" type="hidden" value="{$order.id}" />
			<input name="order[customer_id]" type="hidden" value="{$order.customer_id}" />
			<input name="address_building_id" type="hidden" value="{$order.address.building_id}" />
			<input name="admin_id" type="hidden" value="{$admin_id}" />
			<input name="new_order" type="hidden" value="{$new_order}" />
			<input name="ignore_duplicates" type="hidden" value="0" />
			<input name="__trim_input" type="hidden" value="1" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $order.id}
				Редактирование заявки № {$order.id}
				{else}
				Новая заявка
				{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal" style="padding:30px 0 15px 0">
				
				<div class="row">
					<div class="col-md-6 col-sm-12 form-section">
						<div class="form-group">
							<label class="col-xs-4 control-label">Тип заявки</label>
							<div class="col-xs-8">
								<select name="order[order_type_id]" class="form-control" {*if $order.id}disabled{/if*}>
									<option value="0"></option>
									
									{foreach $order_type as $ot}
										{if (!$order.customer_id && !$ot.params.customer_card) ||
											($order.customer_id && $ot.params.customer_card) || $order.id}
										<option value="{$ot.id}" {if $order.order_type_id == $ot.id}selected{/if}
										worker_id="{$ot.params.worker_id}"
										check_duplicates="{$ot.params.check_duplicates}"
										>{$ot.name}</option>
										{/if}
									{/foreach}

									{foreach $order_type_group as $otg}
										{$ok=0}
										{foreach $otg.order_type as $ot}
											{if (!$order.customer_id && !$ot.params.customer_card) ||
											($order.customer_id && $ot.params.customer_card) || $order.id}
											{$ok=1}{break}
											{/if}
										{/foreach}
										{if $ok}
										<optgroup label="{$otg.name}">
										{foreach $otg.order_type as $ot}
											{if (!$order.customer_id && !$ot.params.customer_card) ||
											($order.customer_id && $ot.params.customer_card) || $order.id}
											<option value="{$ot.id}" {if $order.order_type_id == $ot.id}selected{/if}
											worker_id="{$ot.params.worker_id}"
											check_duplicates="{$ot.params.check_duplicates}"
											>{$ot.name}</option>
											{/if}
										{/foreach}
										</optgroup>
										{/if}
									{/foreach}
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-4 control-label">Статус</label>
							<div class="col-xs-8">
								<select name="order[order_status_id]" class="form-control" disabled>
									{foreach $order_status as $os}
										<option value="{$os.id}" {if $order.order_status_id == $os.id}selected{/if}>{$os.name}</option>
									{/foreach}
								</select>
							</div>
						</div>
					</div>
					
					<div class="col-md-6 col-sm-12 form-section">
						<div class="form-group">
							<label class="col-xs-4 control-label">Постановщик</label>
							<div class="col-xs-8">
								<select name="order[admin_id]" class="form-control" disabled>
									<option value="0"></option>
									{foreach $admin as $a}
										{if $order.id != 0}
											{$selected=$order.admin_id == $a.id}
										{else}
											{$selected=$admin_id == $a.id}
										{/if}
										<option value="{$a.id}" {if $selected}selected{/if}>
											{if !empty($a.name)}{$a.name}{else}{$a.login}{/if}
										</option>
									{/foreach}
									{foreach $admin_group as $ag}
										<optgroup label="{$ag.name}">
										{foreach $ag.admin as $a}
											{if $order.id != 0}
												{$selected=$order.admin_id == $a.id}
											{else}
												{$selected=$admin_id == $a.id}
											{/if}
											<option value="{$a.id}" {if $selected}selected{/if}>
												{if !empty($a.name)}{$a.name}{else}{$a.login}{/if}
											</option>
										{/foreach}
										</optgroup>
									{/foreach}
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-4 control-label">Ответственный</label>
							<div class="col-xs-8">
								<select name="order[worker_id]" class="form-control">
									<option value="0"></option>
									{foreach $worker as $w}
										<option admin_id="{$w.params.admin_id}" value="{$w.id}" {if $order.worker_id == $w.id}selected{/if}>{$w.name}{if $w.comment} ({$w.comment}){/if}</option>
									{/foreach}

									{foreach $worker_group as $wg}
										<optgroup label="{$wg.name}">
										{foreach $wg.worker as $w}
											<option admin_id="{$w.params.admin_id}" value="{$w.id}" {if $order.worker_id == $w.id}selected{/if}>{$w.name}{if $w.comment} ({$w.comment}){/if}</option>
										{/foreach}
										</optgroup>
									{/foreach}
								</select>
							</div>
						</div>
					</div>

				</div>

				<div class="row">

				
					<div class="col-md-6 col-sm-12 form-section" >
						<div class="form-section-name2">Контактное лицо</div>
						{$oct=$order.contact.customer_type}
						
						<div class="form-group">
							<label class="col-xs-4 control-label">Тип</label>
							<div class="col-xs-8">
								<select name="order[contact][customer_type]" class="form-control" >
									
									{foreach $customer_type as $id => $ct}
										{$selected= $oct == $id || ($order.id == 0 && $ct.default)}
										{if $ct.active || $selected}
											<option value="{$id}" {if $selected}selected{/if}>{$ct.name}</option>
										{/if}
									{/foreach}									
								</select>
							</div>
						</div>

						<!-- физическое лицо -->
						<div class="page" name="page_customer_type_1" {if $oct == 1}style="display: block"{/if}>

							<div class="form-group">
								<label class="col-xs-4 control-label">Фамилия</label>
								<div class="col-xs-8">
									<input name="order[contact][data][last_name]" name_position="0" type="text" class="form-control" value="{$order.contact.data.last_name|escape}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Имя</label>
								<div class="col-xs-8">
									<input name="order[contact][data][first_name]" name_position="1" type="text" class="form-control" value="{$order.contact.data.first_name|escape}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Отчество</label>
								<div class="col-xs-8">
									<input name="order[contact][data][patronymic]" name_position="2" type="text" class="form-control" value="{$order.contact.data.patronymic|escape}">
								</div>
							</div>
						</div>

						<!-- юридическое лицо -->

						<div class="page" name="page_customer_type_2" {if $oct == 2}style="display: block"{/if}>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">Название организации</label>
                                <div class="col-xs-8">
                                    <input name="order[contact][name]" type="text" class="form-control" value="{$order.contact.name|escape}">
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">ОГРН</label>
                                <div class="col-xs-8">
                                    <input name="order[contact][data][ogrn]" type="text" class="form-control" value="{$order.contact.data.ogrn|escape}">
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">ИНН</label>
                                <div class="col-xs-8">
                                    <input name="order[contact][data][inn]" type="text" class="form-control" value="{$order.contact.data.inn|escape}">
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">КПП</label>
                                <div class="col-xs-8">
                                    <input name="order[contact][data][kpp]" type="text" class="form-control" value="{$order.contact.data.kpp|escape}">
                                </div>
                            </div>
                            <!--div class="form-group">
                                <label class="col-xs-4 control-label">Юридический адрес</label>
                                <div class="col-xs-8">
                                    <input name="order[contact][data][ur_address]" type="text" class="form-control" value="{$order.contact.data.ur_address|escape}">
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">Почтовый адрес</label>
                                <div class="col-xs-8">
                                    <input name="order[contact][data][post_address]" type="text" class="form-control" value="{$order.contact.data.post_address|escape}">
                                </div>
                            </div-->
						</div>

						<!-- индивидуальный предприниматель -->
						<div class="page" name="page_customer_type_3" {if $oct == 3}style="display: block"{/if}>                  
                            <div class="form-group">
                                <label class="col-xs-4 control-label">Фамилия</label>
                                <div class="col-xs-8">
                                    <input name="order[contact][data][last_name]" name_position="0" type="text" class="form-control" value="{$order.contact.data.last_name|escape}">
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">Имя</label>
                                <div class="col-xs-8">
                                    <input name="order[contact][data][first_name]" name_position="1" type="text" class="form-control" value="{$order.contact.data.first_name|escape}">
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">Отчество</label>
                                <div class="col-xs-8">
                                    <input name="order[contact][data][patronymic]" name_position="2" type="text" class="form-control" value="{$order.contact.data.patronymic|escape}">
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">ОГРНИП</label>
                                <div class="col-xs-8">
                                    <input name="order[contact][data][ogrnip]" type="text" class="form-control" value="{$order.contact.data.ogrnip|escape}">
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">ИНН</label>
                                <div class="col-xs-8">
                                    <input name="order[contact][data][inn]" type="text" class="form-control" value="{$order.contact.data.inn|escape}">
                                </div>
                            </div>
                            <!--div class="form-group">
                                <label class="col-xs-4 control-label">Юридический адрес</label>
                                <div class="col-xs-8">
                                    <input name="order[contact][data][ur_address]" type="text" class="form-control" value="{$order.contact.data.ur_address|escape}">
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">Почтовый адрес</label>
                                <div class="col-xs-8">
                                    <input name="order[contact][data][post_address]" type="text" class="form-control" value="{$order.contact.data.post_address|escape}">
                                </div>
                            </div-->
						</div>

						<div name="order_contact_template" class="form-group" style="display: none">
							{$default_order_contact_type=11}
							<label class="col-xs-4 control-label">{$order_contact_type[{$default_order_contact_type}].name}</label>
							<div class="col-lg-5 col-md-8 col-xs-4">
								<input disabled name="order[contact][number][][order_contact_type]" type="hidden" value="{$default_order_contact_type}" >
								<input disabled name="order[contact][number][][num]" type="text" class="form-control" value="" format="{$order_contact_type[{$default_order_contact_type}].format}" >
								<input type="hidden" name="order[contact][number][][comment]" value="" comment>
							</div>
							<div class="col-lg-3 col-md-12 col-xs-4" style="padding-top: 5px;text-align: right;padding-left:0">
								<span comment></span>
								<a name="edit_comment"><span>Комментарий</span><i class="fa fa-pencil" style="margin-left: 8px"></i></a>
							</div>
						</div>
																													
						<div name="contact_number_list">
						{if $order.contact.number}
							{foreach $order.contact.number as $i => $n}
							{*$i=$n@iteration-1*}
							<div class="form-group" index="{$i}">
								<label class="col-xs-4 control-label">{if $i==0}<a name="add_number"><i class="fa fa-plus fa-green"></i></a>{else}<a name="del_number"><i class="fa fa-minus fa-gray"></i></a>{/if}{$order_contact_type[$n.order_contact_type].name}</label>
								<div class="col-lg-5 col-md-8 col-xs-4">
									<input name="order[contact][number][{$i}][order_contact_type]" type="hidden" value="{$n.order_contact_type}" >
									<input name="order[contact][number][{$i}][num]" type="text" class="form-control" value="{$order.contact.number[{$i}].num}" format="{$order_contact_type[$n.order_contact_type].format}" >
									<input type="hidden" name="order[contact][number][{$i}][comment]" value="{$n.comment|escape}" comment>
								</div>
								<div class="col-lg-3 col-md-12 col-xs-4" style="padding-top: 5px;text-align: right;padding-left:0">
									<span comment>{if $n.comment != ''}{$n.comment|escape}{/if}</span>
									<a name="edit_comment"><span>{if $n.comment == ''}Комментарий{/if}</span><i class="fa fa-pencil" style="margin-left: 8px"></i></a>
								</div>
							</div>
							{/foreach}
						{else}
							<div class="form-group">
								<div class="col-xs-12">
									<a class="pull-right" name="add_number"><i class="fa fa-plus fa-green"></i>Добавить номер</a>
								</div>
							</div>
						{/if}
						</div>
					</div>

					<div class="col-md-6 col-sm-12 form-section">
						<div class="form-section-name2">
							<a name="search_address" class="btn-link" style="margin-right:8px;"><i class="fa fa-search"></i></a>
							Адрес проведения работ
						</div>
						{if $order.customer_id}
						<div class="form-group">
							<div class="col-xs-12">
								<select name="order[address_id]" class="form-control">
									{foreach $connection as $c}
									<option value="{$c.address.id}" {if $order.address_id == $c.address.id}selected{/if}>
										{$c.address.name}
									</option>
									{/foreach}
								</select>
							</div>
						</div>
						{else}
						<div class="form-group">
							<label class="col-xs-4 control-label">Город</label>
							<div class="col-xs-8">
								<select address="city" class="form-control addresspicker">
									<option value="0"></option>
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-4 control-label">Улица</label>
							<div class="col-xs-8">
								<select address="street" class="form-control addresspicker">
									<option value="0"></option>
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-4 control-label"><a name="add_building"><i class="fa fa-plus fa-green"></i></a>Дом</label>
							<div class="col-xs-8">
								<select name="order[address][building_id]" address="building" class="form-control addresspicker">
									<option value="0"></option>
								</select>
							</div>
						</div>
						<div class="form-group">					
							<div class="col-xs-offset-4 col-xs-4">
								<select name="order[address][address_type]" class="form-control">
									<option>&nbsp;</option>
									{foreach $address_type as $id => $at}
										{$selected= $order.address.address_type == $id || ($order.id == 0 && $at.default)}
										{if $at.active || $selected}
										<option value="{$id}" {if $selected}selected{/if}>{$at.name}</option>
										{/if}
									{/foreach}
								</select>
							</div>
							<div class="col-xs-4">
								<input name="order[address][number]" type="text" class="form-control" value="{$order.address.number}">

							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-4 control-label"></label>
							<div class="col-xs-8">
								<div class="row">
									<label class="col-sm-3 col-md-6 col-lg-3 control-label">Подъезд</label>
									<div class="col-sm-3 col-md-6 col-lg-3">
										<input name="order[address][entrance]" type="text" class="form-control" value="{$order.address.entrance}">
									</div>
									<div class="col-md-12 visible-md-block" style="height:15px;"></div>
									<label class="col-sm-3 col-md-6 col-lg-3 control-label">Этаж</label>
									<div class="col-sm-3 col-md-6 col-lg-3">
										<input name="order[address][floor]" type="text" class="form-control" value="{if $order.address.floor}{$order.address.floor}{/if}">
									</div>
								</div>
							</div>
						</div>
						<div name="address_info" style="display: none; background-color: #feffea;border: 1px dashed #f5cd7a;padding: 20px;">
							<i class="fa fa-info-circle" style="color: #2996ff;margin-right: 8px;"></i>
							<span name="text"></span>
						</div>
						{/if}
					</div>

				
			
			
				
					<div class="col-md-12 form-section">
						<div class="form-section-name2">Дополнительная информация</div>

						<div class="form-group">

							<div class="col-md-12 col-xs-12">
								<textarea type="text" name="order[descr]" class="form-control" style="height: 110px;" >{$order.descr|escape}</textarea>
							</div>

						</div>
					</div>
					
					<div class="col-md-6 col-sm-12 form-section" >
					
						<div class="form-group">
							<label class="col-xs-4 control-label">Откуда узнали о нас</label>
							<div class="col-xs-8">
								<select name="order[order_ad_id]" class="form-control" >
									<option value="0"></option>
									{foreach $order_ad as $oa}
										{if $oa.id != -1}
										{$selected= $oa.id == $order.order_ad.id}
										<option value="{$oa.id}" {if $selected}selected{/if}>{$oa.name}</option>
										{/if}
									{/foreach}
									<option disabled></option>
									{foreach $order_ad as $oa}
										{if $oa.id == -1}
										{$selected= $oa.id == $order.order_ad.id}
										<option value="{$oa.id}" {if $selected}selected{/if}>{$oa.name}</option>
										{/if}
									{/foreach}
								</select>
							</div>
						</div>
						
						<div name="order_ad_descr" class="form-group" {if $order.order_ad.id != -1}style="display:none"{/if}>
							<label class="col-xs-4 control-label">Другое</label>
							<div class="col-xs-8">
								<input name="order[order_ad_descr]" type="text" class="form-control" value="{$order.order_ad_descr|escape}">
							</div>
						</div>
						
					</div>
					
					


				</div>
				
				




			</div>

		</form>
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left">
							{if $order.id}
								{$OS_CANCELLED= 3}  {* Заявка отменена *}
								{$OS_FIN_OK= 2}  	{* Заявка выполнена *}
								{if $order.order_status_id != $OS_CANCELLED}
									{if $order.order_status_id != $OS_FIN_OK}
										<a style="padding-top:8px;display: inline-block;" name="btn_cancel_order" 
										confirm="Вы действительно хотите отменить данную заявку ?" 
										class="btn-delete"><i class="fa fa-remove"></i>Отменить заявку</a>
									{/if}
									{if !$order_task}
										{if $order.order_status_id != $OS_FIN_OK}
											<input name="btn_order_done" type="button" class="btn btn-success" value="Заявка выполнена" style="margin-left:16px" />
										{else}
											<input name="btn_renew_order" type="button" class="btn btn-success" 
											confirm="Вы действительно хотите возобновить данную заявку ?"
											value="Возобновить заявку" style="margin-left:16px" />
										{/if}
									{/if}
								{else}
									<input name="btn_renew_order" type="button" class="btn btn-success" 
									confirm="Вы действительно хотите возобновить данную заявку ?"
									value="Возобновить заявку" style="margin-left:16px" />
								{/if}
							{/if}
						</div>
						<div class="pull-right panel-std-btn">

							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
							<input name="btn_save" type="button" class="btn btn-save2" value="Записать" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>