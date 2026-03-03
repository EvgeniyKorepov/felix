<table class="table table-frame table-hover">
	<thead>
		<tr>
			<td width="200px">Название заголовка</td><td>Значение</td><td width="1px"></td>
		</tr>
	</thead>
	<tbody>
		{foreach $sms_gateway.http_headers as $h}
		{if $h}
		<tr>
			<td>{$h.name|escape}</td>
			<td>
				{assign var="br" value=$h.value|strpos:"\n"}
				{if $br}
					{$h.value|substr:0:$br|escape}<span class="object-info-min">
						...
					</span><span class="object-info-more">
						ещё
					</span><span class="object-info-extra">{$h.value|substr:($br)|escape|nl2br}</span>
					<span class="object-info-less">
						свернуть
					</span>
				{else}
					{$h.value}
				{/if}											
			</td>
			<td><a name="edit_http_header" class="btn-link" index="{$id}"><i class="fa fa-pencil"></i></a></td>
		</tr>
		{/if}
		{/foreach}
	</tbody>
</table>
<div>
	<a name="add_http_header" class="btn-link">
		<i class="fa fa-plus fa-green"></i>Добавить HTTP заголовок
	</a>
</div>
