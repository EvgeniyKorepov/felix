{$win_id='5f7f0d10-7e4e-11ea-bc55-0242ac130003'}

{function name=snmp_device_card}
	{if $data}
	<ul>
		{foreach $data as $index => $d}
		<li data-index="{$index}" class="folder">{$d.name}</li>
		{/foreach}
	</ul>
	{/if}
{/function}


<form name="fm_snmp_profile" class="form-horizontal" id="{$win_id}" >
	<input name="snmp_profile[id]" type="hidden" value="{$snmp_profile.id}" />
	<input name="__trim_input" type="hidden" value="1"  />

	<div class="catalog-page-header">
		{if $snmp_profile.id}
			Профиль SNMP &laquo;<span name="label_snmp_profile_name">{$snmp_profile.name|escape}</span>&raquo;
		{else}
			Добавление нового профиля SNMP
		{/if}
	</div>

	<ul name="snmp_profile_tablist" class="nav nav-tabs">
		<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_connect]">Общие настройки</a></li>
		<!--li><a data-toggle="tab" data-target="#{$win_id} [name=tab_data]">Данные</a></li-->
	</ul>
	
	<div class="tab-content tab-content-frame">

		<!-- TAB_CONNECT -->
		<div class="tab-pane" name="tab_connect" style="padding-top:30px">
	
			<div class="form-group">
				<label class="col-xs-4 control-label">Название</label>
				<div class="col-xs-8">
					<input name="snmp_profile[name]" type="text" class="form-control" value="{$snmp_profile.name|escape}">
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Комментарий</label>
				<div class="col-xs-8">
					<input name="snmp_profile[comment]" type="text" class="form-control" value="{$snmp_profile.comment|escape}">
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Версия SNMP</label>
				<div class="col-xs-4">
					<select name="snmp_profile[data][snmp_version]" class="form-control" >
							<option value="0">-</option>
						{foreach $snmp_version as $id => $name}
							<option value="{$id}" {if $snmp_profile.data.snmp_version == $id}selected{/if}>{$name}</option>
						{/foreach}
					</select>
				</div>
			</div>

			{$v=$snmp_profile.data.snmp_version}

			<div class="form-group" snmp="1,2,3" {if !$v|in_array:[1,2,3]}style="display:none"{/if} >
				<label class="col-xs-4 control-label">Порт</label>
				<div class="col-xs-4">
					<input name="snmp_profile[data][port]" type="text" class="form-control" value="{$snmp_profile.data.port}" placeholder="161"
					validate="integer,max-value:65535,min-value:1"
					>
				</div>
			</div>

			<div class="form-group" snmp="1,2" {if !$v|in_array:[1,2]}style="display:none"{/if}>
				<label class="col-xs-4 control-label">Community RO (только чтение)</label>
				<div class="col-xs-4">
					<input name="snmp_profile[data][community]" type="text" class="form-control" value="{$snmp_profile.data.community}" placeholder="public">
				</div>
			</div>

			<div class="form-group" snmp="2,3" {if !$v|in_array:[2,3]}style="display:none"{/if}>
				<label class="col-xs-4 control-label">Метод опроса</label>
				<div class="col-xs-4">
					<select name="snmp_profile[data][get_method]" class="form-control">
						<option value="0">по умолчанию</option>
						<option value="1" {if $snmp_profile.data.get_method == 1}selected{/if}>GETNEXT</option>
						<option value="2" {if $snmp_profile.data.get_method == 2}selected{/if}>GETBULK</option>
					</select>
				</div>
			</div>
			
			<div snmp="3" {if !$v|in_array:[3]}style="display:none"{/if}>

				<div class="form-group" >
					<label class="col-xs-4 control-label">User Name</label>
					<div class="col-xs-4">
						<input name="snmp_profile[data][user_name]" type="text" class="form-control" value="{$snmp_profile.data.user_name}" placeholder="public">
					</div>
				</div>

				<div class="form-group" snmp="3" >
					<label class="col-xs-4 control-label">Схема безопасности</label>
					<div class="col-xs-4">
						<select name="snmp_profile[data][security]" class="form-control" >
								<option></option>
						</select>
					</div>
				</div>

			</div>
			
			<div class="form-group" snmp="1,2,3" {if !$v|in_array:[1,2,3]}style="display:none"{/if} >
				<label class="col-xs-4 control-label"></label>
				<div class="col-xs-8">
					<label class="checkbox" style="padding-left: 20px;">
					<input name="snmp_profile[data][writable]" type="hidden" value="0">
					<input name="snmp_profile[data][writable]" type="checkbox" value="1" {if $snmp_profile.data.writable == 1}checked{/if}>
					Разрешить изменение параметров оборудования по SNMP
					</label>
				</div>
			</div>
			
			<div name="community_rw" class="form-group" snmp="1,2" {if !$v|in_array:[1,2] || $snmp_profile.data.writable != 1}style="display:none"{/if}>
				<label class="col-xs-4 control-label">Community RW (чтение/запись)</label>
				<div class="col-xs-4">
					<input name="snmp_profile[data][community_rw]" type="text" class="form-control" value="{$snmp_profile.data.community_rw}" placeholder="private">
				</div>
			</div>



			<div class="form-group" style="height: 30px"></div>

			<div class="form-group" snmp="1,2,3" {if !$v|in_array:[1,2,3]}style="display:none"{/if} >
				<label class="col-xs-4 control-label">Таймаут [мс]</label>
				<div class="col-xs-4">
					<input name="snmp_profile[data][timeout]" type="text" class="form-control" value="{$snmp_profile.data.timeout}" placeholder="3000"
					validate="integer,positive"
					>
				</div>
			</div>

			<div class="form-group" snmp="1,2,3" {if !$v|in_array:[1,2,3]}style="display:none"{/if} >
				<label class="col-xs-4 control-label">Число попыток</label>
				<div class="col-xs-4">
					<input name="snmp_profile[data][retries]" type="text" class="form-control" value="{$snmp_profile.data.retries}" placeholder="3"
					validate="integer,positive"
					>
				</div>
			</div>
			
			<div class="form-group" style="height: 30px"></div>

			<div class="form-group" snmp="1,2,3" {if !$v|in_array:[1,2,3]}style="display:none"{/if} >
				<label class="col-xs-4 control-label">Период опроса счетчиков [сек]</label>
				<div class="col-xs-4">
					<input name="snmp_profile[data][poll_interval]" type="text" class="form-control" value="{$snmp_profile.data.poll_interval}" placeholder="5"
					validate="integer,positive"
					>
				</div>
			</div>
			
			<div class="form-group" snmp="2,3" {if !$v|in_array:[2,3]}style="display:none"{/if}>
				<label class="col-xs-4 control-label"></label>
				<div class="col-xs-6">
					<label class="checkbox" style="padding-left: 20px;">
					<input name="snmp_profile[data][counter64]" type="hidden" value="0">
					<input name="snmp_profile[data][counter64]" type="checkbox" value="1" {if $snmp_profile.data.counter64}checked{/if}>
					Использовать 64-битные счетчики
					</label>
				</div>
			</div>

		</div>		
		
		<!-- TAB_DATA -->
				<div class="tab-pane" name="tab_data" style="padding-top:30px;min-height: 50vh;">
					<div name="data_frame" style="min-height: 50vh; max-height: 50vh">
						<div class="form-horizontal form-inner-lrb col-xs-12" style="min-width:250px">
							<div class="row">
								<div class="form-group">
									<div name="tree_data">
										<ul id="treeData" style="display:none;">
											<li id="root-0" data-root_id="0" class="folder">Отображаемые данные
												<ul>
													<li id="device_card" data-index="-1" class="folder" >Карточка оборудования
														{call name=snmp_device_card data=$snmp_profile.data.data.device_card}
													</li>
												</ul>
											</li>
										</ul>
									</div>
								</div>
							</div>
						</div>
						<!-- splitter will be here -->
						<div>
							<div name="data_page_container" style="padding:30px">
							</div>
						</div>
					</div>
				</div>
	</div>
	
	<hr />

	<div class="form-group" >
		<div class="col-xs-offset-4 col-xs-8">
			{if $snmp_profile.id}
			<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
			{else}
			<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
			{/if}


			<a name="btn_delete" class="btn-delete {if !$snmp_profile.id}disabled{/if}"
				confirm="Вы действительно хотите удалить данный профиль SNMP ?" >
			<i class="fa fa-remove"></i>Удалить 
			</a>
		</div>
	</div>

</form>
	