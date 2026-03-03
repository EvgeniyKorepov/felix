
<div name="account_service_frame" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="service_id" value="{$service_id}" >
	{if $tab}
    <ul name="account_service_tablist" class="nav nav-tabs">
		{foreach $tab as $tab_id => $t name=tab}		
        <li {if $smarty.foreach.tab.index == 0}class="active"{/if}><a data-toggle="tab" data-target="#{$win_id} [name=tab_{$tab_id}]">{$t.caption}</a></li>
		{/foreach}
		<li name="refresh_service_info" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
    </ul>

    <div class="tab-content">
		{foreach $tab as $tab_id => $t name=tab}
     	<div class="tab-pane {if $smarty.foreach.tab.index == 0}active{/if}" name="tab_{$tab_id}">
			<div class="row form-inner">
				<div class="col-md-6 col-sm-12">
					{if $t.element}
						{foreach $t.element as $e_id => $e}
							{if $e.type == 'table'}
							<table class="table table-frame table-info">
								{if $e.head}
								<thead>
									<tr>
										{foreach $e.head as $name}
										<td>{$name}</td>
										{/foreach}
									</tr>
								</thead>
								{/if}
								{if $e.body}
								<tbody>
									{foreach $e.body as $row}
									<tr>
										{foreach $row as $cell}
										<td>{$cell}</td>
										{/foreach}
									</tr>
									{/foreach}
								</tbody>
								{/if}
							</table>
							{/if}
						{/foreach}
					{/if}
				</div>
			</div>
		</div>
		{/foreach}
	</div>
	
	{/if}

</div>