{function name=subnet_tree}
	{if $group || $subnet}
	<ul>
		{foreach $group as $g}
		<li id="subnet_group_id-{$g.id}" data-subnet_group_id="{$g.id}" class="folder">
			{$g.name|escape}{if $g.comment} <i>{$g.comment}</i>{/if}
			{call name=subnet_tree group=$g.subnet_group subnet=$g.subnet}
		</li>
		{/foreach}
		{foreach $subnet as $s}
		<li id="subnet_id-{$s.id}" data-subnet_id="{$s.id}" data-ip="{$s.ip_hostlong}">
			{$s.ip}/{$s.prefix}{if $s.vlan} - vlan {$s.vlan}{/if}{if $s.comment} <i>{$s.comment}</i>{/if}
			{if $s.subnet}
			<ul>
				{foreach $s.subnet as $ss}
				<li id="subnet_id-{$ss.id}" data-subnet_id="{$ss.id}" data-ip="{$ss.ip_hostlong}">
					{$ss.ip}/{$ss.prefix}{if $ss.vlan} - vlan {$ss.vlan}{/if}{if $ss.comment} <i>{$ss.comment}</i>{/if}
				</li>
				{/foreach}
			</ul>
			{/if}
		</li>
		{/foreach}
	</ul>
	{/if}

{/function}

<div id="{$win_id}" class="window modal-fullscreen" ctl="subnet_catalog_form" >

	<div class="modal-dialog">
		<div class="modal-content">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Справочник подсетей</h4>
				
			</div>

			<div class="modal-body">
				<div class="form-horizontal" style="min-height:70vh">
					<div class="form-inline">
						<div class="input-group">
							<span class="input-group-addon">
								<i class="fa fa-search"></i>
							</span>						  
							<input name="search" type="text" class="form-control search-text">
							<span class="input-group-addon" name="reset_search">
								<i class="fa fa-trash-o"></i>
							</span>
						</div>
						<div class="btn-group btn-group-sm">
							<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" style="line-height:1.3;margin-left:10px;">
							  <span style="font-size:14px;"><i class="fa fa-plus fa-green"></i> Добавить </span>&nbsp;<span class="caret"></span>
							</button>
							<ul class="dropdown-menu">
							  <li name="add_subnet_group"><a>Добавить группу подсетей</a></li>
							  <li name="add_subnet"><a>Добавить подсеть</a></li>
							  <li name="add_alias"><a>Добавить подсеть алиасом к существующей</a></li>
							</ul>
						</div>
					</div>

					<div class="form-group">
						<div name="tree" class="fancytree-fullscreen-height">
							<ul id="treeData" style="display:none;">
								<li id="root-0" class="folder" data-subnet_group_id="0">Все подсети
								{call name=subnet_tree group=$subnet_group subnet=$subnet}
								</li>
								<!--li id="root-1" class="folder" data-ip_block_id="0">Блоки IP-адресов-->
							</ul>
						</div>
					</div>

				</div>

				<!-- splitter will be here -->

				<div name="edit_page_container">
				</div>
			</div>	<!-- /modal-body -->

		</div>  <!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
