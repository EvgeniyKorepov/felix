{function name=admin_menu}

	{if $level == 0}
		{foreach $data as $item}
			{if $item.name == '-'}
				<li class="divider-vertical"></li>	
			{else if $item.id}
			<li>
				<a class="dropdown-toggle" data-toggle="dropdown">
					<span>{$item.name}</span> <b class="caret"></b>
				</a>
				{call name=admin_menu data=$item level=$level+1}
			</li>
			{/if}
		{/foreach}	
	{else}
		<ul class="dropdown-menu">
			{foreach $data.group as $item}
				{if isset($item.handler)}
					<li class="menu_handler{if $item.handler == ''} disabled{/if}" handler="{$item.handler}" menu_item_id="{$item.id|replace:'.':'_'}" >
						<a>{$item.name}</a>
					</li>
				{else if $item.name == '-'}
					<li class="divider"></li>			
				{else}
					{if $item.group}
					<li class="dropdown dropdown-submenu">
						<a class="dropdown-toggle" data-toggle="dropdown">{$item.name}</a>
						{call name=admin_menu data=$item level=$level+1}
					</li>
					{/if}
				{/if}
			{/foreach}		
		</ul>
	{/if}


{/function}


{if !$reload}
<nav class="navbar navbar-default navbar-static-top" style="position: fixed;width: 100%;min-width: 1000px;" >
	<div class="container-fluid">
		<div id="navbar" class="navbar-collapse collapse">
			<div class="navbar-inner">
				<div class="row admin_menu" name="admin_menu">
{/if}
					<ul class="nav navbar-nav">
						<ul class="nav navbar-nav top_menu">
							{call name=admin_menu data=$admin_menu level=0}
						</ul>
					</ul>
					<ul class="nav navbar-nav navbar-right admin_name">
						<li>
							<a class="dropdown-toggle" data-toggle="dropdown"><i class="fa fa-user"></i>
							<span class="admin_name_text">{if !empty($admin.name)}{$admin.name}{else}{$admin.login}{/if}</span> <b class="caret"></b></a>
							<ul class="dropdown-menu">
								<li name="logout"><a>Выход</a></li>
							</ul>
						</li>
					</ul>
{if !$reload}
				</div>
			</div>
		</div>
	</div>
</nav>

<div class="container-fluid container-fluid-noframe">
	<div id="window_caption_list"></div>
	<div id="window_container"></div>
</div>

<div id="success_message" class="success_message">
	<i class="fa fa-check fa-lg"></i>
	<span></span>
</div>

<!--div style="left:0;top:0;right:0;bottom:0;width:100%;height:100%;background: url('/templates/common/css/bg2.jpg'); opacity: 0.2; position: absolute;background-size: cover"></div-->

{if $admin_settings.hello.display == '1'}
<script>
	$(document).ready(function() {
		var result= $.exec({
				'method': 'bl_admin.hello.hello_form.get'
			});
		if (result !== undefined && (!result.data || (result.data && !result.data.errno)))
		{
			// открываем новое полноэкранное окно, загружаем в него данные
			$.fn.wm('open', {
				'content': result.html
			});
		}
	});
</script>
{/if}

{/if}