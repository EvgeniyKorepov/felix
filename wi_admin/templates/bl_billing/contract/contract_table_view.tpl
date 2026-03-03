{include file="common/i18n/i18n.tpl"}

{if $contract}
<table class="table table-frame">
	<thead>
	<tr>
		<td>Базовый договор</td><td>Номер</td><td>Статус</td><td></td>
	</tr>
	</thead>

	{foreach $contract as $c}
	<tr>
		<td>
			{$c.basic_contract.num}
			{$bc=$c.basic_contract}
			
			{$contract_template_count=$bc.data.contract_template|@count}
			{if $contract_template_count == 0 || $contract_template_count == 1}
			{foreach $bc.data.contract_template as $id => $v}
				{$contract_template_id=$id}
				{if $id == 0}{$contract_template_id=$v}{/if}
			{/foreach}

			<a {if $contract_template_count > 0}name="download_contract"{/if} contract_id="{$c.id}" contract_template_id="{$contract_template_id}" style="margin-left:20px;" class="{if $contract_template_count == 0}disabled {/if}pull-right"><i class="fa fa-download"></i></a>
			{else}
			<span class="dropdown">
				<a class="btn btn-link dropdown-toggle pull-right" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" style="padding: 0;margin-left: 20px;margin-top: -4px;height: 19px;">
				<i class="fa fa-download"></i><span class="caret" style="margin-left: 8px;"></span>
				</a>

				<ul class="dropdown-menu" >
					{foreach $bc.data.contract_template as $id => $v}
					<li><a class="dropdown-item" name="download_contract" contract_id="{$c.id}" contract_template_id="{$id}">{$contract_template[$id].name}</a></li>
					{/foreach}
				</ul>
			</span>
			{/if}
		</td>
		<td>
			{$c.num}{if $c.comment}<i class="comment">{$c.comment}</i>{/if}
		</td>
		<td>
			<i class="fa fa-circle contract-status-{$c.contract_status}"></i>{$contract_status[$c.contract_status]}
		</td>
		<td>
			<a name="edit_contract" contract_id="{$c.id}" class="pull-right"><i class="fa fa-pencil-square-o"></i></a>
		</td>
	</tr>
	{/foreach}
</table>
{/if}
