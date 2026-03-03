

<div class="row">
	<div class="col-sm-12">
		<div class="catalog-section-header">Телефонные номера
			<div class="pull-right" style="font-size:14px">
			<a name="del_phone_numbers" class="btn-delete {if $phone_number_group.id && $phone_number}{else}disabled{/if}"
				confirm="Вы действительно хотите удалить <b>ВСЕ</b> телефонные номера из данной группы ?" >
			<i class="fa fa-remove"></i>Удалить все номера
			</a>
			</div>
		</div>
	</div>
</div>

<div class="row">
	<div class="col-sm-12">

		<div class="row">
			{$n= 0}
			{foreach $phone_number as $pn}
				{if ($n%10 == 0)}
				<div class="col-lg-3 col-md-6 col-sm-12">
					<table class="table table-frame">
						<thead>
							<tr>
								<td>Номер</td><td>Статус</td><td></td>
							</tr>
						</thead>
						<tbody name="phone_number_container">
				{/if}
				<tr {if $pn.status}style="color:#aaa"{/if}>
					<td>{$pn.phone_number}{if $pn.comment}<i class="comment">{$pn.comment}</i>{/if}</td>
					<td>{if $pn.status}Используется{else}Свободен{/if}</td>
					<td>
						<a name="edit_phone_number" phone_number_id="{$pn.id}" >
							<i class="fa fa-pencil"></i>
						</a>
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
</div>
