<div id="{$win_id}" class="window transparent" ctl="license_form">
	<div class="modal-dialog modal-md3">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Информация о текущей лицензии
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row">
					<div class="col-sm-12">

						<ul name="license_tablist" class="nav nav-tabs">
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_info]">Общая информация</a></li>
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_limits]">Состав лицензии</a></li>
							<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_module_buy]">Модули доступные для покупки</a></li>
						</ul>
						<div class="tab-content" style="margin-top:15px">
							<div class="tab-pane active form" name="tab_info">
								<table class="table table-bordered" style="margin-bottom:15px;margin-top:30px;">			
						
									<tr>
										<td width="300px">Идентификатор лицензии</td>
										<td>{$license.id}</td>
									</tr>
									{if $license.valid_from || $license.valid_thru}
									<tr>
										<td>Срок действия</td>
										<td>
											{if $license.valid_from}с {$license.valid_from}{/if}
											{if $license.valid_thru} до {$license.valid_thru}{/if}
										</td>
									</tr>
									{/if}
									{if $license.hdid}
									<tr>
										<td>Идентификатор оборудования</td>
										<td>{$license.hdid}</td>
									</tr>
									{/if}
									{if $license.serial_number}
									<tr>
										<td>Заводской номер</td>
										<td>{$license.serial_number}</td>
									</tr>
									<tr>
										<td>Сертификат соответствия</td>
										<td><a>ОС-1-СТ-0693</a></td>
									</tr>
									{/if}
		
								</table>
		
								<table class="table table-bordered" style="margin-bottom:15px;margin-top:15px;">
						
									<thead>
										<tr>
											<td colspan="2">Информация о лицензиате</td>
										</tr>
									</thead>
									{foreach $license.owner as $owner}
										<tr>
											<td width="300px">Владелец лицензии (лицензиат)</td>
											<td>{$owner.name}</td>
										</tr>
										{if $owner.address}
										<tr>
											<td>Адрес</td>
											<td>{$owner.address}</td>
										</tr>
										{/if}
										{if $owner.inn}
										<tr>
											<td>ИНН</td>
											<td>{$owner.inn}</td>
										</tr>
										{/if}
										{if $owner.email}
										<tr>
											<td>Email</td>
											<td>{$owner.email}</td>
										</tr>
										{/if}
										{if $owner.www}
										<tr>
											<td>Сайт</td>
											<td><a href="http://{$owner.www}" target="_blank">{$owner.www}</a></td>
										</tr>
										{/if}
										{if $owner.phone}
										<tr>
											<td>Телефон</td>
											<td>{$owner.phone}</td>
										</tr>
										{/if}
									{/foreach}
		
								</table>

								{$updates=$license.product[0].updates}
								{if $updates}
								<table class="table table-bordered" style="margin-bottom:15px;margin-top:15px;">
						
									<thead>
										<tr>
											<td colspan="2">Подписка на обновления</td>
										</tr>
									</thead>
									
									
										<tr>
											<td width="300px">Дата окончания</td>
											<td>{$updates[0].end_date}</td>
										</tr>
								</table>
								{/if}

							</div>
				
							<div class="tab-pane" name="tab_module_buy">

							{foreach $module as $name => $m}
								{$in_license=0}
								{foreach $license.product[0].module as $m2}
									{if $name == $m2.name}{$in_license=1}{break}{/if}
								{/foreach}
								{if !$in_license}
									{$module_group[$m.module_group].visible= 1}
								{/if}
							{/foreach}
								
							{foreach $module_group as $gid => $g}
								{if $g.visible != 1}{continue}{/if}
								<div class="form-section-name2">{$g.name|escape}</div>
								<table class="table table-bordered table-hover" style="margin-bottom:15px;">
						
									<thead>
										<tr>
											<td width="400px">Модуль</td><td>Описание</td>
										</tr>
									</thead>
									{foreach $module as $name => $m1}
										{if $m1.module_group != $gid}{continue}{/if}
										{$in_license=0}
										{foreach $license.product[0].module as $m2}
											{if $name == $m2.name}{$in_license=1}{break}{/if}
										{/foreach}
										{if !$in_license}
										<tr>
											<td>{$name|escape}<i class="comment">{$m1.name|escape}</i>
												<a info_link class="btn-link pull-right" href="https://wiki.felix-billing.ru/#/docs/module/{$name|escape}" target="_blank"><i class="fa fa-question-circle-o"></i></a>
											</td>
											<td>
											{$m1.description|escape}<a info_link class="btn-link pull-right" href="https://www.felix-billing.ru/costs" target="_blank"><i class="fa fa-shopping-cart"></i></a>
											</td>
										</tr>
										{/if}
									{/foreach}
								</table>
							{/foreach}
							</div>

							<div class="tab-pane" name="tab_limits">
								{*<pre>{$license|@print_r}</pre>*}
								<table class="table table-bordered table-hover table-license-limits" style="margin-bottom:15px;margin-top:30px;">
						
									<thead>
										<tr>
											<td width="400px">Модуль</td>
											<td style="min-width:17vw">Наименование ограничения</td>
											<td width="120px">Значение</td>
											<td width="120px">Использовано</td>
											<td width="120px">Остаток</td>
										</tr>
									</thead>
									<tbody>

									{foreach $module as $name => $m1}
										{$m=[]}
										{foreach $license.product[0].module as $lm}
											{if $lm.name == $name}{$m=$lm}{break}{/if}
										{/foreach}
										
										{if !$m}{continue}{/if}
											{$limits=[]}
											{foreach $m as $k => $v}
												{if $k != 'name' && $module_license_param[$m.name][$k]}
													{append var='limits' value=[
														'id' => $k,
														'name' => $module_license_param[$m.name][$k].name, 
														'value' => $v]}
												{/if}
											{/foreach}
											{if $limits|@count == 0}{continue}{/if}
										
										{$first_row=1}
										{foreach $limits as $lim}
										<tr {if $first_row}class="first_row"{/if}>
											{$remains=0}
											{if $m.current[$lim.id] != ''}
												{if $lim.value == 'unlimited'}
													{$remains='unlimited'}
												{else}
													{$remains=$lim.value-$m.current[$lim.id]}
												{/if}
											{/if}
											
											{$limit_state=0}
											{if $lim.value != 'unlimited'}
												{if $lim.value > 0}
													{if $remains*100/$lim.value <= 10}{$limit_state=1}{/if}
													{if $remains <= 0}{$limit_state=2}{/if}
												{/if}
											{/if}
											{if $m.current[$lim.id] == ''}
												{$limit_state=-1}
											{/if}
											

											{if $first_row}
											<td>{$m.name|escape}<i class="comment">{$module[$m.name].name|escape}</i>
											<a info_link class="btn-link pull-right" href="https://wiki.felix-billing.ru/#/docs/module/{$m.name|escape}" target="_blank"><i class="fa fa-question-circle-o"></i></a>
											</td>
											{else}
											<td></td>
											{/if}
											<td>{$lim.name}</td>
											<td>{$lim.value}</td>
											<td>{if $m.current[$lim.id] == ''}-{else}{$m.current[$lim.id]}{/if}</td>
											<td>{if $remains == 'unlimited'}
													{$remains}
												{else if $remains == ''}
													-
												{else}
													{if $remains < 0}0 ({$remains}){else}{$remains}{/if}
												{/if}
												<i state="{$limit_state}" class="fa fa-circle fa-limit-state pull-right"></i>
											</td>
										</tr>
											{$first_row=0}
										
										{/foreach}

									{/foreach}

											
									</tbody>
								</table>

							
								
								<table class="table table-bordered table-hover" style="margin-bottom:15px;margin-top:30px;">
						
									<thead>
										<tr>
											<td width="400px">Модуль</td>
											<td>Описание</td>
										</tr>
									</thead>
									<tbody>
									{foreach $module as $name => $m1}
										{$m=[]}
										{foreach $license.product[0].module as $lm}
											{if $lm.name == $name}{$m=$lm}{break}{/if}
										{/foreach}
										{if !$m}{continue}{/if}
										{$limits=[]}
										{foreach $m as $k => $v}
											{if $k != 'name' && $module_license_param[$m.name][$k]}
												{append var='limits' value=[
													'id' => $k,
													'name' => $module_license_param[$m.name][$k].name, 
													'value' => $v]}
											{/if}
										{/foreach}
										{if $limits|@count > 0}{continue}{/if}
										
										<tr>
											<td>{$name|escape}<i class="comment">{$m1.name|escape}</i>
												<a info_link class="btn-link pull-right" href="https://wiki.felix-billing.ru/#/docs/module/{$name|escape}" target="_blank"><i class="fa fa-question-circle-o"></i></a>
											</td>
											<td>
											{$m1.description|escape}
											</td>
										</tr>
										
									{/foreach}
											
									</tbody>
								</table>
								
								
							
							</div>

						</div>

					</div>
				</div>
			</div>	<!-- /modal-body -->
		
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_license_load" type="button" 
							class="btn btn-link" value="Загрузить новую лицензию" />
						</div>
						<div class="pull-left panel-std-btn">
							<input name="btn_license_hdid" type="button" 
							class="btn btn-link" value="Идентификатор оборудования" />
						</div>
						<div class="pull-right panel-std-btn">
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
