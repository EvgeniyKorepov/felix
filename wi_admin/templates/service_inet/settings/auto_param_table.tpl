{if !$auto_params}{$auto_params=[]}{/if}
<table class="table table-frame table-hover" auto_params_type="{$auto_params_type}">
	<thead>
		<tr>
			<td width="200px">Параметр подключения</td><td width="1px">=</td><td>Выражение</td><td width="1px"></td>
		</tr>
	</thead>
	<tbody>
		{foreach $auto_params as $p}
		{if $p}{$index=$p@index}
		<tr>
			{if $auto_params_type == 'from_guest_session'}
				<input type="hidden" param_name name="settings[data][from_guest_session][{$index}][name]" value="{$p.name|escape}">
				<input type="hidden" param_value name="settings[data][from_guest_session][{$index}][value]" value="{$p.value|escape}">
			{else if $auto_params_type == 'from_guest_lease'}
				<input type="hidden" param_name name="settings[data][from_guest_lease][{$index}][name]" value="{$p.name|escape}">
				<input type="hidden" param_value name="settings[data][from_guest_lease][{$index}][value]" value="{$p.value|escape}">
			{/if}
			<td>{$p.name|escape}</td>
			<td>=</td>
			<td>
				{assign var="br" value=$p.value|strpos:"\n"}
				{if $br}
					{$p.value|substr:0:$br|escape}<span class="object-info-min">
						...
					</span><span class="object-info-more">
						ещё
					</span><span class="object-info-extra">{$p.value|substr:($br)|escape|nl2br}</span>
					<span class="object-info-less">
						свернуть
					</span>
				{else}
					{$p.value}
				{/if}											
			</td>
			<td><a name="edit_auto_param" auto_params_type="{$auto_params_type}" class="btn-link" index="{$index}"><i class="fa fa-pencil"></i></a></td>
		</tr>
		{/if}
		{/foreach}
	</tbody>
</table>
<div>	<a name="add_auto_param" auto_params_type="{$auto_params_type}" class="btn-link">
		<i class="fa fa-plus fa-green"></i>Добавить параметр подключения
	</a>
</div>
