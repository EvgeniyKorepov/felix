<table class="table table-frame table-hover">
	<thead>
		<tr>
			<td width="200px">Название параметра</td><td>Значение</td><td width="1px"></td>
		</tr>
	</thead>
	<tbody>
		{foreach $sms_gateway.post_params as $p}
		{if $p}
		<tr>
			<td>{$p.name|escape}</td>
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
			<td><a name="edit_post_param" class="btn-link" index="{$id}"><i class="fa fa-pencil"></i></a></td>
		</tr>
		{/if}
		{/foreach}
	</tbody>
</table>
<div>
	<a name="add_post_param" class="btn-link">
		<i class="fa fa-plus fa-green"></i>Добавить параметр POST
	</a>
</div>
