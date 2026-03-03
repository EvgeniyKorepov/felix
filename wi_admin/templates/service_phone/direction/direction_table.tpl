<div class="row">
	<div class="col-lg-6 col-md-8 col-sm-12">
		<div class="catalog-section-header2">Направления телефонных вызовов</div>
	</div>
</div>

<div class="row">
	<div class="col-sm-12">

		<div class="row">
			<div class="col-sm-12">
				<table class="table table-bordered table-striped">
					<thead>
						<tr>
							<td width="33%" style="text-align:left">Направление</td>
							<td width="17%" style="text-align:center">Зона</td>
							<td width="40%" style="text-align:center">Телефонный код</td>
							<td width="10%" style="text-align:right">Стоимость</td>
							<td>
							<!--a name="edit_directions" class="pull-right" style="padding:0 10px;"><i class="fa fa-pencil"></i></a-->
							</td>
						</tr>
					</thead>
					<tbody>
					{foreach $direction as $d}
						<tr>
							<td>{$d.name}</td>
							<td>{$d.zone.name}</td>
							<td style="text-align:right" numbers>{$d.numbers}</td>
							<td style="text-align:right">{$d.price}</td>
							<td><a name="edit_direction" direction_id="{$d.id}" class="pull-right" style="padding:0 10px;"><i class="fa fa-pencil"></i></a></td>
						</tr>
					{/foreach}
					</tbody>
				</table>
			</div>
		</div>

	</div>
</div>
