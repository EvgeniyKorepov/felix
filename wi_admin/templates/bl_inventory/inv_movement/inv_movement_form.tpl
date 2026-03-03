{include file="common/i18n/i18n.tpl"}

{function name=inv_location}
		<div class="form-group" location_type="1" {if $movement_type != 'incoming'}style="display: none"{/if}>
			<label class="col-xs-5 control-label">Склад</label>
			<div class="col-xs-7">
				<select name="inv_movement[{$direction}_location_id]" class="form-control"
				{if $inv_movement.id && $direction=='src'}disabled{/if}>
					{foreach $inv_store as $s}
						{$selected= 0}
						{if $direction=='src'}
							{if $inv_movement.src_location_id == $s.id}{$selected= 1}{/if}
						{else}
							{if $inv_movement.dst_location_id == $s.id}{$selected= 1}{/if}
						{/if}
						<option value="{$s.id}" {if $selected}selected{/if}>{$s.name} {if $s.comment}( {$s.comment} ){/if}
						</option>
					{/foreach}
				</select>
			</div>
		</div>

		<div class="form-group" location_type="2" style="display: none">
			<label class="col-xs-5 control-label">Сотрудник</label>
			<div class="col-xs-7">
				
				<select name="inv_movement[{$direction}_location_id]" class="form-control"
				{if $inv_movement.id && $direction=='src'}disabled{/if}>
					<option value="0"></option>
					{foreach $admin as $a}
						{$selected= 0}
						{if $direction=='src'}
							{if $inv_movement.src_location_id == $a.id}{$selected= 1}{/if}
						{else}
							{if $inv_movement.dst_location_id == $a.id}{$selected= 1}{/if}
						{/if}

						<option value="{$a.id}" {if $selected}selected{/if}>
							{if !empty($a.name)}{$a.name}{else}{$a.login}{/if}
						</option>
					{/foreach}
					{foreach $admin_group as $ag}
						<optgroup label="{$ag.name}">
						{foreach $ag.admin as $a}
							{$selected= 0}
							{if $direction=='src'}
								{if $inv_movement.src_location_id == $a.id}{$selected= 1}{/if}
							{else}
								{if $inv_movement.dst_location_id == $a.id}{$selected= 1}{/if}
							{/if}
						
							<option value="{$a.id}" {if $selected}selected{/if}>
								{if !empty($a.name)}{$a.name}{else}{$a.login}{/if}
							</option>
						{/foreach}
						</optgroup>
					{/foreach}
				</select>				
				
			</div>
		</div>

		<div location_type="11" style="display: none">
			
			<div class="form-group">
				<label class="col-xs-5 control-label">Город</label>
				<div class="col-xs-7">
					<select address="city" class="form-control addresspicker" {if $inv_movement.id && $direction=='src'}disabled{/if}>
						<option value="0"></option>
					</select>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-5 control-label">Улица</label>
				<div class="col-xs-7">
					<select address="street" class="form-control addresspicker" {if $inv_movement.id && $direction=='src'}disabled{/if}>
						<option value="0"></option>
					</select>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-5 control-label"><a name="search_{$direction}_address" class="btn-link" style="margin-right:8px;"><i class="fa fa-search"></i></a>Дом</label>
				<div class="col-xs-7">
					<select address="building" class="form-control addresspicker" {if $inv_movement.id && $direction=='src'}disabled{/if}>
						<option value="0"></option>
					</select>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-5 control-label" style="padding-left:0;"><nobr>
					<a name="add_{$direction}_mountpoint"><i class="fa fa-plus fa-green"></i></a>Точка монтажа оборудования</nobr></label>
				<div class="col-xs-7">
					<input type="hidden" name="inv_movement[{$direction}_location_id]" 
						value="{if $direction=='src' && $inv_movement.src_location_type == 11}{$inv_movement.src_location_id}{else if $direction=='dst' && $inv_movement.dst_location_type == 11}{$inv_movement.dst_location_id}{/if}"/>
					<select name="inv_movement[{$direction}_location_id]" address="address" class="form-control addresspicker" {if $inv_movement.id && $direction=='src'}disabled{/if}>
						<option value="0"></option>
					</select>
				</div>
			</div>
			
		</div>

		<div class="form-group" location_type="12" style="display: none">
			<label class="col-xs-5 control-label">Абонент</label>
			<div class="col-xs-7">
				<div class="input-group">
					<input type="hidden" name="inv_movement[{$direction}_location_id]" 
						value="{if $direction=='src' && $inv_movement.src_location_type == 12}{$inv_movement.src_location_id}{else if $inv_movement.dst_location_type == 12}{$inv_movement.dst_location_id}{/if}"/>
					<input type="text" name="inv_movement_{$direction}_location_name"
						value="{if $direction=='src' && $inv_movement.src_location_type == 12}{$inv_movement.src_location.name}{else if $direction=='dst' && $inv_movement.dst_location_type == 12}{$inv_movement.dst_location.name}{/if}"
						class="form-control readonly" {if $inv_movement.id && $direction=='src'}disabled{else}readonly{/if} />
					<span class="input-group-addon" style="cursor: pointer" {if !($inv_movement.id && $direction=='src')}name="select_{$direction}_customer"{/if}  >
						<i class="fa fa-ellipsis-h"></i>
					</span>
				</div>
			</div>
		</div>

{/function}



<div id="{$win_id}" class="window {if !$inv_movement.id && !$inv_movement.dst_location_id && !$inv_movement.src_location_id && !$inv_item_id}transparent{/if}" ctl="inv_movement_form" {if $inv_movement.id || $inv_item_id}style="visibility: hidden"{/if}
>
	<div class="modal-dialog modal-md4">
		<div class="modal-content">
		<form name="fm_inv_movement" >
			<input type="hidden" name="inv_movement[id]" value="{$inv_movement.id}">
			{if !$inv_movement.id}
			<input type="hidden" name="inv_item_id" value="{$inv_item_id}"> {* inv_item_id передается при создании перемещения из карточки ТМЦ *}
			{/if}
			<input name="sn_type" type="hidden" value='{$sn_type|@json_encode nofilter}'>
			<input name="movement_type" type="hidden" value="{$movement_type}" >
 			<input name="__trim_input" type="hidden" value="1" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if !$inv_movement.id}
					{if $movement_type == 'incoming'}
					Новое поступление ТМЦ
					{else}
					Новое перемещение ТМЦ
					{/if}
				{else}
					{if $movement_type == 'incoming'}
					Редактирование поступления ТМЦ № {$inv_movement.id} от {$inv_movement.date_add|date_format:$i18n.date_format.date}
					{else}
					Редактирование перемещения ТМЦ № {$inv_movement.id} от {$inv_movement.date_add|date_format:$i18n.date_format.date}
					{/if}
				{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal" style="padding:30px 0 15px 0">
			
			{if $movement_type == 'incoming'}
				<div class="row">
					<div class="col-md-6 col-sm-12 form-section" dst_location>
						<input type="hidden" name="inv_movement[src_location_type]" value="0">
						<input type="hidden" name="inv_movement[src_location_id]" value="0">

						<div class="form-group">
							<label class="col-xs-5 control-label">Тип размещения</label>
							<div class="col-xs-7">
								<select name="inv_movement[dst_location_type]" class="form-control"	>
									{foreach $location_type as $id => $lt}
									{$selected= 0}
									{if !$inv_movement.id && $id == 1}{$selected= 1}{/if}
									{if $inv_movement.id && $id == $inv_movement.dst_location_type}{$selected= 1}{/if}
									{if $id > 0}
									<option value="{$id}" {if $selected}selected{/if}>{$lt.name}</option>
									{/if}
									{/foreach}
								</select>
							</div>
						</div>
																		
					</div>

					<div class="col-md-6 col-sm-12 form-section" dst_location>

						{call name=inv_location direction="dst"}

					</div>
				</div>
			{else}
				<div class="row">
					<div class="col-md-6 col-sm-12 form-section" src_location>
						<div class="form-section-name2" style="padding-top:0;height:0;">Откуда</div>
						<div class="form-group">
							<label class="col-xs-5 control-label">Тип размещения</label>
							<div class="col-xs-7">
								<select name="inv_movement[src_location_type]" class="form-control" {if $inv_movement.id}disabled{/if}>
									<option value="0"></option>
									{foreach $location_type as $id => $lt}
									{$selected= 0}
									{if $inv_movement.src_location_type == $id}{$selected= 1}{/if}
									<option value="{$id}" {if $selected}selected{/if}>{$lt.name}</option>
									{/foreach}
								</select>
							</div>
						</div>

						{call name=inv_location direction="src"}
				
					</div>
					<div class="col-md-6 col-sm-12 form-section" dst_location>
						<div class="form-section-name2" style="padding-top:0;height:0;">Куда</div>

						<div class="form-group">
							<label class="col-xs-5 control-label">Тип размещения</label>
							<div class="col-xs-7">
								<select name="inv_movement[dst_location_type]" class="form-control">
									<option value="0"></option>
									{foreach $location_type as $id => $lt}
									{$selected= 0}
									{if $inv_movement.dst_location_type == $id}{$selected= 1}{/if}
									<option value="{$id}" {if $selected}selected{/if}>{$lt.name}</option>
									{/foreach}
								</select>
							</div>
						</div>

						{call name=inv_location direction="dst"}
				
					</div>
				</div>
			{/if}

			
			
				<div class="row">
					<div class="col-xs-12 form-section">
						<div class="form-section-name2">Документы</div>
						<table class="table table-bordered" name="inv_document_table">
							<thead>
								<tr>
									<td>Тип документа</td>
									<td style="width:15%">Номер</td>
									<td style="width:10%">Дата</td>
									<td style="width:20%">Контрагент/Сотрудник</td>
									<td style="width:25%">Дополнительная информация</td>
									<td style="width:30px"></td>
								</tr>
							</thead>
							<tbody>
								{foreach $inv_document as $d}
								<tr inv_document_id="{$d.id}">
									<td>{$inv_document_type[$d.inv_document_type].name}</td>
									<td>{$d.num}</td>
									<td>{$d.date_document|date_format:$i18n.date_format.date}</td>
									<td>{$d.contractor}</td>
									<td>{$d.info}</td>
									<td>
										<a edit_inv_document><i class="fa fa-pencil"></i></a>
									</td>
								</tr>
								{/foreach}
							</tbody>
						</table>
					</div>
					<div class="col-xs-12 form-section" >
					
						{if $movement_type == 'incoming'}
						<a name="add_inv_document" class="pull-left">
							<i class="fa fa-plus fa-green" style="margin-right:8px;"></i> Добавить документ
						</a>
						{else}
						<div class="form-group">
							<div class="col-xs-4">
								<div class="input-group">
									<input name="wo_number" class="form-control" placeholder="Номер заказ-наряда" inv_document_type_name="{$inv_document_type[1].name}" inv_document_type="1">
									<span class="input-group-addon btn-default" style="cursor: pointer" name="add_inv_document_wo">
										<i class="fa fa-plus fa-green"></i>Добавить
									</span>
								</div>
							</div>
							<div class="col-xs-8">
								<a name="add_inv_document" class="pull-right">
									<i class="fa fa-plus fa-green" style="margin-right:8px;"></i> Добавить документ
								</a>
							</div>
						</div>

						{/if}
					
					
					</div>
				</div>

				<div class="row">
					<div class="col-xs-12 form-section">
						<div class="form-section-name2">Список ТМЦ</div>
						<table class="table table-bordered table-numbered-2" name="inv_movement_item_table">
							<thead>
								<tr>
									<td>Номенклатура</td>
									<td style="width:7%"><nobr>Кол-во</nobr></td>
									<td style="width:30%">Серийный номер</td>
									<td style="width:20%">Дополнительная информация</td>
									<td style="width:30px"></td>
								</tr>
							</thead>
							<tbody>
								{foreach $inv_movement_item as $mi}
								<tr {if $mi.id}inv_movement_item_id="{$mi.id}"{/if}>
									<td>{$mi.inv_item_type.name}</td>
									<td>{$mi.quantity} {$mi.inv_item_type.unit}</td>
									<td>
										{if $mi.inv_item.sn_list != ''}
											{$sn_list="\n"|explode:$mi.inv_item.sn_list}
											{$first=1}
											{foreach $sn_list as $e}{$sn="|"|explode:$e}{if !$first}, {/if}{if $sn_type[$sn[0]].short_name}{$sn_type[$sn[0]].short_name}: {/if}{$sn[1]}{$first= 0}{/foreach}
										{/if}
									</td>
									<td>{$mi.inv_item.info|escape|nl2br}</td>
									<td>
										{if $movement_type == 'incoming'}
										<a edit_movement_item><i class="fa fa-pencil"></i></a>
										{else}
										<a del_movement_item><i class="fa fa-remove"></i></a>
										{/if}
									</td>
								</tr>
								{/foreach}
							</tbody>
						</table>
					</div>
					<div class="col-xs-12 form-section" >
						{if $movement_type == 'incoming'}
						<a name="add_movement_item" class="pull-left">
							<i class="fa fa-plus fa-green" style="margin-right:8px;"></i> Добавить ТМЦ
						</a>
						{else}
						<div class="form-group">
							<div class="col-xs-4">
								<div class="input-group">
									<input name="serial_number" class="form-control" placeholder="Серийный номер ТМЦ" >
									<span class="input-group-addon btn-default" style="cursor: pointer" name="add_movement_item_sn"  >
										<i class="fa fa-plus fa-green"></i>Добавить
									</span>
								</div>
							</div>
							<div class="col-xs-8">
								<a name="add_movement_item_catalog" class="pull-right btn-link disabled">
									<i class="fa fa-plus fa-green" style="margin-right:8px;"></i> Добавить ТМЦ из списка
								</a>
							</div>
						</div>
						<div del_inv_movement_item_confirmation style="display:none" confirm="Вы действительно хотите отменить перемещение выбранных ТМЦ ?">
						</div>
						{/if}
					</div>
				</div>
		
				<div class="row">
					<div class="col-md-12 form-section">
						<div class="form-section-name2">Дополнительная информация</div>

						<div class="form-group">

							<div class="col-md-12 col-xs-12">
								<textarea type="text" name="inv_movement[info]" class="form-control" style="height: 110px;" >{$inv_movement.info|escape}</textarea>
							</div>

						</div>
					</div>
				</div>
		
			</div>

		</form>
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<a style="padding-top:8px;display:inline-block;" name="btn_del_movement" 
							confirm="Вы действительно хотите удалить данное {if $movement_type == 'incoming'}поступление{else}перемещение{/if} ТМЦ ?" 
							class="btn-delete {if !$inv_movement.id}disabled{/if}"><i class="fa fa-remove"></i>Удалить {if $movement_type == 'incoming'}поступление{else}перемещение{/if} ТМЦ</a>
						</div>

						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="
								{if $movement_type == 'incoming'}
									{if !$inv_movement.id}
									Добавить на склад
									{else}
									Изменить
									{/if}
								{else}
									{if !$inv_movement.id}
									OK
									{else}
									Изменить
									{/if}
								{/if}
							" />
							<input name="btn_close" type="button" class="btn btn-close" value="{if !$inv_movement.id}Отмена{else}Закрыть{/if}" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>