
{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$limit_rows_
	limit_offset=$limit_offset_
	rows_count=$total.count

	assign=page_numbers
}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Выбранные соответствия адресов
</div>


<table class="table table-bordered table-striped table-sortable table-hover" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		<td>ID</td>
		<td>Подключение</td>
		<td>Адрес дома (Ufanet)</td>
		<td>Город</td>
		<td>Улица</td>
		<td>Дом</td>
		<td>Статус</td>
	</tr>
	</thead>
	<tbody>
	{foreach $address_match as $am}
		<tr>
			<td>{$am.id}</td>
			<td>{$ufanet_config[$am.ufanet_config_id].name}</td>
			<td>{$am.ufanet_string_view|escape}</td>
			<td>
				<span class="dropdown" id="{$am.id}" city_dropdown>
					<a class="btn-link dropdown-toggle" data-toggle="dropdown">
						{if $am.city_id}{$am.city_name|escape}{else}задать{/if}
						<span class="caret" style="margin-left: 8px;"></span>
					</a>
					<ul class="dropdown-menu" >
					</ul>
				</span>
			</td>
			<td>
				<span class="dropdown" id="{$am.id}" city_id="{$am.city_id}" street_dropdown>
					<a class="btn-link dropdown-toggle{if !$am.city_id} disabled{/if}" data-toggle="dropdown">
						{if $am.street_id}{$am.street_name|escape}{else}задать{/if}
						<span class="caret" style="margin-left: 8px;"></span>
					</a>
					<ul class="dropdown-menu" >
					</ul>
				</span>
			</td>
			<td>
				<span class="dropdown" id="{$am.id}" street_id="{$am.street_id}" building_dropdown>
					<a class="btn-link dropdown-toggle{if !$am.street_id} disabled{/if}" data-toggle="dropdown">
						{if $am.building_id}{$am.building_name|escape}{else}задать{/if}
						<span class="caret" style="margin-left: 8px;"></span>
					</a>
					<ul class="dropdown-menu" >
					</ul>
				</span>
			</td>
			<td><i class="fa fa-circle account-block-{if $am.building_id}0{else}1{/if}"></i></td>

		</tr>
	{/foreach}
	</tbody>
</table>





<div class="row">
	<div class="col-sm-3" style="margin-top:20px;">
			<label class="control-label" style="margin-right:20px;">
				Найдено адресов: <b>{$total.count-0}</b>
			</label>
		</div>
	<div class="col-sm-9">
		{if $page_numbers.pages_count > 1}
		{if $page_numbers.first_page > 1}{$begin_offset= 2}{else}{$begin_offset= 0}{/if}
		{if $page_numbers.last_page < $page_numbers.pages_count}{$end_offset= 2}{else}{$end_offset= 0}{/if}
	
		<nav class="pull-right" style="margin-left: 60px;" name="pagination">
			<ul class="pagination pagination-sm">
				<li {if $page_numbers.prev_page}page="{$page_numbers.prev_page}"{else}class="disabled"{/if}>
					<a><span aria-hidden="true">Предыдущая</span></a>
				</li>

				{if $begin_offset}
					<li page="1"><a>1</a></li>
					<li class="disabled"><a><b>&hellip;</b></a></li>
				{/if}

				{for $i=($page_numbers.first_page+$begin_offset) to ($page_numbers.last_page-$end_offset)}
					<li {if $i == $page_numbers.active_page}class="active"{else}page="{$i}"{/if}><a>{$i}</a></li>
				{/for}

				{if $end_offset}
					<li class="disabled"><a><b>&hellip;</b></a></li>
					<li page="{$page_numbers.pages_count}"><a>{$page_numbers.pages_count}</a></li>
				{/if}
				
				<li {if $page_numbers.next_page}page="{$page_numbers.next_page}"{else}class="disabled"{/if}>
					<a><span aria-hidden="true">Следующая</span></a>
				</li>
			</ul>
		</nav>
		{/if}
		<div class="pull-right limit_rows">
			<div class="form-group" style="padding: 20px 0;">
				<div class="input-group col-xs-12">
					<span class="input-group-addon" style="background-color: transparent; border: none;">
						<label class="control-label" style="margin-top:2px;" >Записей на странице</label>
					</span>
					<select
						name="address_match[limit_rows]" class="form-control">
						{foreach array(10,20,100,200,500) as $i}
							<option value="{$i}"{if $limit_rows_ == $i}selected{/if}>{if $i}{$i}{else}все записи{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>

