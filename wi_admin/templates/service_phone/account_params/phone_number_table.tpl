

		<div class="col-lg-offset-1 col-sm-12">
	
			<div class="row">
				{$n= 0}
				{foreach $phone_number as $pn}
					{if ($n%10 == 0)}
					<div class="col-lg-1 col-md-2 col-sm-2">
						<table class="table table-frame">
							<thead>
								<tr>
									<td>Номер</td>
								</tr>
							</thead>
							<tbody>
					{/if}
					<tr {if $pn.status}style="color:#aaa"{/if}>
						<td>
							{if $pn.status}
							{$pn.phone_number}{if $pn.comment}<i class="comment">{$pn.comment}</i>{/if}
							{else}
							<a phone_number="{$pn.phone_number}">{$pn.phone_number}{if $pn.comment}<i class="comment">{$pn.comment}</i>{/if}</a>
							{/if}
						</td>
					</tr>
					{$n= $n+1}
					{if ($n%10 == 0)}
							</tbody>
						</table>
					</div>
					{/if}
				{/foreach}
	
				{if ($n%10 != 0)}
						</tbody>
					</table>
				</div>
				{/if}
	
			</div>
	
		</div>
