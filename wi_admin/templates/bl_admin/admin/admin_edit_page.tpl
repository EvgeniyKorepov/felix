
{function name=admin_menu}
	{if $menu}
	{if !$top}<ul>{/if}
		{foreach $menu as $m}
		{if $m.name == '-'}{continue}{/if}
		<li data-id="{$m.id}" class="{if !isset($m.handler)}folder {/if}{if $m.available}selected{/if}">{$m.name}
			{call name=admin_menu menu=$m.group top=0}		
		</li>
		{/foreach}
	{if !$top}</ul>{/if}
	{/if}
{/function}

{function name=admin_priv}
	{if $priv}
	{if !$top}<ul>{/if}
		{foreach $priv as $p}
		<li data-id="{$p.id}" class="{if $p.group}folder {/if}{if $p.available}selected{/if}">{$p.name}
			{call name=admin_priv priv=$p.group top=0}		
		</li>
		{/foreach}
	{if !$top}</ul>{/if}
	{/if}
{/function}

{function name=admin_extra}
	{if $extra}
	{if !$top}<ul>{/if}
		{foreach $extra as $e}
		<li data-id="{$e.id}" class="folder"
			data-handler_get="{$e.handler.get}"
			data-handler_set="{$e.handler.set}"
			>{$e.name}
			{call name=admin_extra extra=$e.group top=0}		
		</li>
		{/foreach}
	{if !$top}</ul>{/if}
	{/if}
{/function}


<form name="fm_admin" class="form-horizontal" style="max-width: 900px;" >
	<input name="admin_id" type="hidden" value="{$admin_id}" />
	<input name="admin[id]" type="hidden" value="{$admin.id}" />
	<input name="admin_priv[0]" type="hidden" value="" />
	<input name="admin_priv[1]" type="hidden" value="" />
	<input name="__trim_input" type="hidden" value="1" />

	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-page-header">
				{if $admin.id}
					Администратор &laquo;<span name="label_admin_name">{$admin.name|escape}</span>&raquo;
					{if $admin.id == -1}
					<div style="font-size: 14px;color: #aaa;font-style: italic;position: absolute;">Полные административные привилегии</div>
					{/if}
				{else}
					Добавление нового администратора
				{/if}
			</div>
		</div>
	</div>

	<div class="row">
		<div class="col-sm-12">

			<ul name="admin_tablist" class="nav nav-tabs">
				<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_common]">Общее</a></li>
				<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_menu]">Пункты меню</a></li>
				<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_priv]">Доступные операции</a></li>
				<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_extra]">Дополнительно</a></li>
			</ul>
		
			<div class="tab-content">
			
				<div class="tab-pane" name="tab_common" style="max-width: 700px">		
					<div class="form-horizontal form-inner col-sm-12">
						<div class="row">
							<div class="form-group">
								<label class="col-xs-4 control-label">Группа администраторов</label>
								<div class="col-xs-8">
									<select name="admin[admin_group_id]" class="form-control">
										<option value="0">&nbsp;</option>
										{foreach $admin_group as $sg}
										<option value="{$sg.id}" {if $admin.admin_group_id == $sg.id}selected{/if}>{$sg.name}</option>
										{/foreach}
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">ФИО администратора</label>
								<div class="col-xs-8">
									<input name="admin[name]" type="text" class="form-control" value="{$admin.name}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Логин</label>
								<div class="col-xs-8">
									<!-- disables autocomplete --><input type="password" style="display:none">
									<input name="admin[login]" type="text" class="form-control" value="{$admin.login}" >
								</div>
							</div>
							{if !$admin.id}
							<div class="form-group">
								<label class="col-xs-4 control-label">Пароль</label>
								<div class="col-xs-8">
									<!-- disables autocomplete --><input type="password" style="display:none">
									<input name="admin[password]" type="password" class="form-control" value="">
								</div>
							</div>
							{/if}
							{if $admin.id}
							<div class="form-group">
								<label class="col-xs-4 control-label"></label>
								<div class="col-xs-8">
									<a name="btn_change_password"><i class="fa fa-lock fa-lg" style="margin-right:8px;padding:8px 0"></i>Сменить пароль</a>
								</div>
							</div>
							{/if}
							<div class="form-group">
								<label class="col-xs-4 control-label">Доступ</label>
								<div class="col-xs-8">
									<select name="admin[active]" class="form-control" class_="form-control admin-active-">
										<option value="0" {if $admin.active == 0}selected{/if} {if $admin_id == $admin.id}disabled{/if}>Доступ запрещён</option>
										<option value="1" {if $admin.active == 1}selected{/if}>Доступ разрешен</option>
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Разрешенные IP адреса</label>
								<div class="col-xs-8">
									<input name="admin[allow_from]" type="text" class="form-control" value="{$admin.allow_from}" placeholder="любые"
									validate="ip-ranges"
									>
								</div>
							</div>
							{if $module.notifier}
							<div class="form-group">
								<label class="col-xs-4 control-label">Доп. аутентификация</label>
								<div class="col-xs-8">
									<select name="admin[ext_auth]" class="form-control">
										<option>-</option>
										{foreach $ext_auth as $id => $a}
										<option {if $id == $admin.ext_auth}selected{/if} value="{$id}" number_format="{$a.number_format|escape}">{$a.name}</option>
										{/foreach}
									</select>
								</div>
							</div>
							<div class="form-group" ext_auth="1" style="display:hidden">
								<label class="col-xs-4 control-label">Номер телефона для пин-кода</label>
								<div class="col-xs-8">
									<input name="admin[ext_auth_number]" type="text" class="form-control" value="{$admin.ext_auth_number}" >
								</div>
							</div>
							{/if}

							<div class="form-group">
								<label class="col-xs-4 control-label">Комментарий</label>
								<div class="col-xs-8">
									<textarea name="admin[comment]" type="text" class="form-control">{$admin.comment}</textarea>
								</div>
							</div>
						</div>
					</div>
				</div>
		
		
				<div class="tab-pane" name="tab_menu">
					<div class="form-horizontal form-inner col-xs-12">
						<div class="row">
							<div class="form-group">
								<div name="tree_menu">
									<ul id="treeData" style="display:none;">
										{call name=admin_menu menu=$admin_menu top=1}
									</ul>
								</div>
							</div>
						</div>
					</div>
				</div>
		
		
				<div class="tab-pane" name="tab_priv">
					<div class="form-horizontal form-inner col-xs-12">
						<div class="row">
							<div class="form-group">
								<div name="tree_priv">
									<ul id="treeData" style="display:none;">
										{call name=admin_priv priv=$admin_priv top=1}
									</ul>
								</div>
							</div>
						</div>
					</div>
				</div>

				<div class="tab-pane" name="tab_extra" style="padding-top:30px;min-height: 50vh;">
					<div name="admin_extra_frame" style="min-height: 50vh; max-height: 50vh">
						<div class="form-horizontal form-inner-lrb col-xs-12" style="min-width:250px;min-height: 50vh; max-height: 50vh;">
							<div class="row">
								<div class="form-group">
									<div name="tree_extra">
										<ul id="treeData" style="display:none;">
											<li id="root-0" data-root_id="0" class="folder">Дополнительные параметры
											{call name=admin_extra extra=$admin_extra top=0}
											</li>
										</ul>
									</div>
								</div>
							</div>
						</div>
						<!-- splitter will be here -->
						<div style="min-height: 50vh; max-height: 50vh;overflow-y: auto;">
							<div name="admin_extra_page_container" style="padding:30px;min-height: 50vh; max-height: 50vh;">
							</div>
						</div>
					</div>
				</div>
		
			</div>

		</div>
	</div>

	<hr />

	<div class="row">
				<div class="col-sm-12" >
					<div class="form-horizontal col-sm-12" style="max-width: 700px" >
						<div class="row">
							<div class="form-group">
								<div class="col-xs-4"></div>
								<div class="col-xs-4" style="margin-bottom: 30px;padding-left: 20px;">
									<nobr>
									{if $admin.id}
									<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
									{else}
									<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
									{/if}


									<a name="btn_delete" class="btn-delete {if !$admin.id || $admin.id == $admin_id}disabled{/if}"
										confirm="Вы действительно хотите удалить данного администратора ?" >
									<i class="fa fa-remove"></i>Удалить 
									</a>
									</nobr>
								</div>
								<div class="col-md-offset-0 col-md-2 col-sm-8 pull-right">
									<a name="btn_copy" type="button" login_copy_suffix="_1" name_copy_suffix=" (1)" confirm="Вы действительно хотите добавить копию данного администратора ?" class="btn btn-link {if !$admin.id || $admin.id == -1}disabled{/if}"><i class="fa fa-copy" style="margin-right: 8px"></i>Добавить копию администратора</a>
								</div>
							</div>
						</div>
					</div>
				</div>		
	</div>
</form>

	