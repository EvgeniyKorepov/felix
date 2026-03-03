<div>
<form name="fm_billing_scheme" class="form-horizontal" style="max-width:1300px;">
	<input name="billing_scheme[id]" type="hidden" value="{$billing_scheme.id}" />
	<input name="__trim_input" type="hidden" value="1"  />

	<div class="row">
		<div class="col-xs-12">
			<div class="catalog-page-header">
				{if $billing_scheme.id}
					Схема тарификации &laquo;<span name="label_billing_scheme_name">{$billing_scheme.name|escape}</span>&raquo;
					{if $billing_scheme.in_use}<a name="unlock_billing_scheme" warning="Изменение действующей схемы тарификации может привести к некорректной тарификации услуг. Разрешить изменение схемы тарификации ?"><i class="fa fa-lock" style="margin-left: 8px;"></i></a>{/if}
				{else}
					Добавление новой схемы тарификации
				{/if}
			</div>
		</div>

		<div class="col-lg-6 col-md-10 col-sm-12">


			<div class="form-group">
				<label class="col-xs-5 control-label">Тип схемы тарификации</label>
				<div class="col-xs-7">
					<select name="billing_scheme[scheme_type]" class="form-control" {if $billing_scheme.id}disabled{/if} >
						{foreach $billing_scheme_type as $id => $name}
						<option value="{$id}" {if $billing_scheme.scheme_type == $id}selected{/if}>{$name}</option>
						{/foreach}
					</select>
				</div>			
			</div>

			<div class="form-group">
				<label class="col-xs-5 control-label">Название</label>
				<div class="col-xs-7">
					<input name="billing_scheme[name]" type="text" class="form-control" value="{$billing_scheme.name|escape}">
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-5 control-label">Комментарий</label>
				<div class="col-xs-7">
					<input name="billing_scheme[comment]" type="text" class="form-control" value="{$billing_scheme.comment|escape}">
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-5 control-label">Расчетный период</label>
				<div class="col-xs-7">
					<select name="billing_scheme[billing_period_type]" class="form-control" >
						{foreach $billing_period_type as $id => $name}
						<option value="{$id}" {if $billing_scheme.billing_period_type == $id}selected{/if}>{$name}</option>
						{/foreach}
					</select>
				</div>							
			</div>

			{assign var=disabled value=($billing_scheme.billing_period_type == 0)}

			<div class="form-group" {if $disabled}style="display:none"{/if}>
				<label class="col-xs-5 control-label">Длительность</label>
				<div class="col-xs-3">
					<input name="billing_scheme[billing_period_duration]" type="hidden" value="0" >
					<input name="billing_scheme[billing_period_duration]" type="text" class="form-control" 
					value="{$billing_scheme.billing_period_duration}" {if $disabled}disabled{/if}
					validate="non-empty,integer,positive"
					>
				</div>							
				<div class="col-xs-4">
					<input name="billing_scheme[billing_period_unit]" type="hidden" value="0" >
					<select name="billing_scheme[billing_period_unit]" class="form-control" {if $disabled}disabled{/if}>
						{foreach $billing_period_unit as $id => $name}
						<option value="{$id}" {if $billing_scheme.billing_period_unit == $id}selected{/if}>{$name}</option>
						{/foreach}
					</select>
				</div>							
			</div>

			<div class="form-group" {if $disabled}style="display:none"{/if}>
				<label class="col-xs-5 control-label"></label>
				<div class="col-xs-7">
					<input name="billing_scheme[const_billing_period]" type="hidden" value="0" >
					<div class="checkbox">
						<label><input name="billing_scheme[const_billing_period]" type="checkbox" value="1"
						{if $billing_scheme.const_billing_period == 1}checked{/if}
						>Запретить корректировку длительности расчетного периода</label>
					</div>
				</div>							
			</div>

			{assign var=disabled value= $billing_scheme.scheme_type != 1}
			
			<div class="form-group" {if $disabled}style="display:none"{/if}>
				<label class="col-xs-5 control-label">Списания ДС выполняются</label>
				<div class="col-xs-7">
					{if $billing_scheme.charge_tariff == ''}{$billing_scheme.charge_tariff= 1}{/if}
					<select name="billing_scheme[charge_tariff]" scheme_type="1" class="form-control" >
						{foreach $charge_tariff as $id => $name}
						<option value="{$id}" {if $billing_scheme.charge_tariff == $id}selected{/if}>{$name}</option>
						{/foreach}
					</select>
				</div>							
			</div>			
			
			<div class="form-group">
				<label class="col-xs-5 control-label">Период списания ДС</label>
				<div class="col-xs-7">
					<select name="billing_scheme[charge_period_type]" class="form-control" >
						{foreach $charge_period_type as $id => $name}
						<option value="{$id}" {if $billing_scheme.charge_period_type == $id}selected{/if}>{$name}</option>
						{/foreach}
					</select>
				</div>							
			</div>

			{assign var=disabled value=($billing_scheme.charge_period_type == 0)}

			<div class="form-group" {if $disabled}style="display:none"{/if}>
				<label class="col-xs-5 control-label">Длительность</label>
				<div class="col-xs-3">
					<input name="billing_scheme[charge_period_duration]" type="hidden" value="0" >
					<input name="billing_scheme[charge_period_duration]" type="text" class="form-control" 
					value="{$billing_scheme.charge_period_duration}" {if $disabled}disabled{/if}
					validate="non-empty,integer,positive"
					>
				</div>							
				<div class="col-xs-4">
					<input name="billing_scheme[charge_period_unit]" type="hidden" value="0" >
					<select name="billing_scheme[charge_period_unit]" class="form-control" {if $disabled}disabled{/if}>
						{foreach $charge_period_unit as $id => $name}
						<option value="{$id}" {if $billing_scheme.charge_period_unit == $id}selected{/if}>{$name}</option>
						{/foreach}
					</select>
				</div>							
			</div>

			{assign var=disabled value=($billing_scheme.charge_period_type == 0 || $billing_scheme.charge_method == 2)}

			<div class="form-group" {if $disabled}style="display:none"{/if}>
				<label class="col-xs-5 control-label"></label>
				<div class="col-xs-7">
					<div class="checkbox">
						<label>
							<input name="billing_scheme[merge_charges]" type="hidden" value="0" >
							<input name="billing_scheme[merge_charges]" type="checkbox" value="1"
							{if $billing_scheme.merge_charges}checked{/if}
							{if $disabled}disabled{/if}
							>
							Объединять периодические списания в рамках расчетного периода
						</label>
					</div>
				</div>							
			</div>

			<div class="form-group">
				<label class="col-xs-5 control-label">Порядок списания ДС</label>
				<div class="col-xs-7">
					<select name="billing_scheme[charge_method]" class="form-control" >
						{foreach $charge_method as $id => $name}
						<option value="{$id}" {if $billing_scheme.charge_method == $id}selected{/if}>{$name}</option>
						{/foreach}
					</select>
				</div>							
			</div>

			<div class="form-group">
				<label class="col-xs-5 control-label">При недостатке ДС для списания</label>
				<div class="col-xs-7">
					<select name="billing_scheme[shortage_action]" class="form-control" >
						{foreach $shortage_action as $id => $name}
							{if $billing_scheme.scheme_type == 0 && $id == 6}{continue}{/if}
						<option value="{$id}" {if $billing_scheme.shortage_action == $id}selected{/if}>{$name}</option>
						{/foreach}
					</select>
				</div>							
			</div>
			
			{assign var=disabled value=($billing_scheme.shortage_action != 6)}

			<div class="form-group" {if $disabled}style="display:none"{/if}>
				<label class="col-xs-5 control-label">Метод резервирования ДС</label>
				<div class="col-xs-7">
					<select name="billing_scheme[reserve_method]" class="form-control" {if $disabled}disabled{/if}>
						<option value="0" {if $billing_scheme.reserve_method == 0}selected{/if} >Резервировать сумму следующего списания ДС</option>
						<option value="1" {if $billing_scheme.reserve_method == 1}selected{/if} >Резервировать полную сумму за расчетный период</option>
					</select>
				</div>							
			</div>
			

			{assign var=disabled value=($billing_scheme.shortage_action != 3)}

			<div class="form-group" {if $disabled}style="display:none"{/if}>
				{$d=$billing_scheme.block_delay}{if 
				$d%86400 == 0}{$block_delay=$d/86400}{$unit=86400}{else if
				$d%3600 == 0}{$block_delay=$d/3600}{$unit=3600}{else if
				$d%60 == 0}{$block_delay=$d/60}{$unit=60}{else}{$block_delay=$d}{$unit=1}{/if}
				<label class="col-xs-5 control-label">Задержка блокировки</label>
				<div class="col-xs-3">
					<input name="billing_scheme[block_delay]" type="hidden" value="0" >
					<input name="block_delay" type="text" class="form-control" 
					value="{if $disabled}1{else}{$block_delay}{/if}" {if $disabled}disabled{/if}
					validate="non-empty,integer,positive"
					>
				</div>							
				<div class="col-xs-4">
					<select name="block_delay_unit" class="form-control" {if $disabled}disabled{/if}>
						{$block_delay_unit=[
							['День', 86400],
							['Час', 3600],
							['Минута', 60],
							['Секунда', 1]
						]}
						{foreach $block_delay_unit as $u}
						<option value="{$u[1]}" {if $u[1] == $unit}selected{/if} >{$u[0]}</option>
						{/foreach}
					</select>
				</div>							
			</div>

		</div>
		
		<div class="col-lg-6 col-md-10 col-sm-12">

			{assign var=disabled value=((($billing_scheme.scheme_type == 0 && $billing_scheme.billing_period_type == 1) && 
				($billing_scheme.scheme_type == 1 && $billing_scheme.billing_period_type != 2)) || $billing_scheme.charge_period_type != 0)
			}

			<div class="form-group" {if $disabled}style="display:none"{/if}>
				<label name="recalc_params_label" class="col-xs-8 control-label" style="text-align:left;padding-left:30px"><b>Пересчет суммы периодического списания:</b></label>
			</div>

			{assign var=disabled value=($billing_scheme.scheme_type != 1 || $billing_scheme.charge_period_type != 0)}

			<div class="form-group" {if $disabled}style="display:none"{/if}>
				<label class="col-xs-5 control-label">При досрочной смене тарифного плана</label>
				<div class="col-xs-7">
					<select name="billing_scheme[recalc_method][1]" scheme_type="1" class="form-control" >
						<option value="0">Не пересчитывать</option>
						<option value="1" {if $billing_scheme.recalc_method & 1}selected{/if}>Пересчитывать</option>
					</select>
				</div>							
			</div>

			{assign var=disabled value=($billing_scheme.scheme_type != 0 || $billing_scheme.billing_period_type != 0)}
			<div class="form-group" {if $disabled}style="display:none"{/if}>
				<label class="col-xs-5 control-label">При досрочной смене тарифного плана</label>
				<div class="col-xs-7">
					<select name="billing_scheme[recalc_method][3]" scheme_type="0" class="form-control" >
						<option value="0">Не пересчитывать</option>
						<option value="4" {if $billing_scheme.recalc_method & 4}selected{/if}>Пересчитывать</option>
					</select>
				</div>							
			</div>

			{assign var=disabled value=($billing_scheme.scheme_type != 1 || $billing_scheme.billing_period_type != 2 || $billing_scheme.charge_period_type != 0)}

			<div class="form-group" {if $disabled}style="display:none"{/if}>
				<label class="col-xs-5 control-label">При неполном расчетном периоде</label>
				<div class="col-xs-7">
					<select name="billing_scheme[recalc_method][2]" scheme_type="1" class="form-control" >
						<option value="0">Не пересчитывать</option>
						<option value="4" {if $billing_scheme.recalc_method & 4}selected{/if}>Пересчитывать</option>
						<option value="2" {if $billing_scheme.recalc_method & 2}selected{/if}>Пересчитывать только при первом платеже</option>
					</select>
				</div>							
			</div>

			{assign var=disabled value=($billing_scheme.scheme_type != 0 || $billing_scheme.charge_period_type != 0)}

			<div class="form-group" {if $disabled}style="display:none"{/if}>
				<label class="col-xs-5 control-label">При досрочном отключении услуги</label>
				<div class="col-xs-7">
					<select name="billing_scheme[recalc_method][1]" scheme_type="0" class="form-control" >
						<option value="0">Не пересчитывать</option>
						<option value="1" {if $billing_scheme.recalc_method & 1}selected{/if}>Пересчитывать</option>
					</select>
				</div>							
			</div>

			{assign var=disabled value=($billing_scheme.scheme_type != 0 || $billing_scheme.billing_period_type == 1 || $billing_scheme.charge_period_type != 0)}

			<div class="form-group" {if $disabled}style="display:none"{/if}>
				<label class="col-xs-5 control-label">При подключении услуги</label>
				<div class="col-xs-7">
					<select name="billing_scheme[recalc_method][2]" scheme_type="0" class="form-control" >
						<option value="0">Не пересчитывать</option>
						<option value="2" {if $billing_scheme.recalc_method & 2}selected{/if}>Пересчитывать</option>
					</select>
				</div>							
			</div>

			{assign var=disabled value=(!($billing_scheme.recalc_method & 3))}

			<div class="form-group" {if $disabled}style="display:none"{/if}>
				<label class="col-xs-5 control-label">Округлять при пересчете</label>
				<div class="col-xs-7">
					<select name="billing_scheme[recalc_method][5]" class="form-control" >
						<option value="0">до одной секунды</option>
						<option value="128" {if $billing_scheme.recalc_method & 128}selected{/if}>до одного дня</option>
					</select>
				</div>							
			</div>

			{assign var=disabled value=($billing_scheme.charge_period_type == 0)}

			<div class="form-group" {if $disabled}style="display:none"{/if}>
				<label class="col-xs-5 control-label">Списание ДС при неполном периоде списания</label>
				<div class="col-xs-7">
					<select name="billing_scheme[recalc_method][4]" class="form-control" >
						<option value="0">Выполнять как за полный период</option>
						<option value="256" {if $billing_scheme.recalc_method & 256}selected{/if}>Пересчитывать</option>
						<option value="512" {if $billing_scheme.recalc_method & 512}selected{/if}>Не выполнять</option>
					</select>
				</div>							
			</div>
			
			
			<input name="billing_scheme[recalc_method]" type="hidden" value="0">

		</div>
		
		<div class="col-lg-6 col-md-10 col-sm-12" style="padding-left:30px">
			<div class="form-group">
				<label class="col-xs-8 control-label" style="text-align:left;"><b>Описание схемы тарификации:</b></label>
			</div>
		</div>

		<div class="col-lg-6 col-md-10 col-sm-12" style="padding-left:40px">
			<p name="billing_scheme_info_text" style="border-left: 4px solid #e3f6ff;padding-left: 10px;"><span>{$billing_scheme.info|nl2br}</span><a name="billing_scheme_info_edit"><span style="{if $billing_scheme.info}display: none{/if}">Добавить описание</span><i class="fa fa-pencil" style="padding-left: 8px"></i></a></p>
			<textarea name="billing_scheme[info]" rows="10" type="text" class="form-control" style="display:none">{$billing_scheme.info}</textarea>
			<a name="billing_scheme_info_collapse" style="display:none"><i class="fa fa-chevron-circle-up"></i></a>
		</div>			

	</div>



	<hr />
	
	<div class="row">
		<div class="col-lg-6 col-md-10 col-sm-12">
	
			<div class="form-group">
				<div class="col-xs-offset-4 col-xs-8">
					{if $billing_scheme.id}
					<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" {if $billing_scheme.in_use}disabled{/if} />
					{else}
					<input name="btn_save" type="button" class="btn btn-create" value="Добавить" />
					{/if}


					<a name="btn_delete" class="btn-delete {if !$billing_scheme.id || $billing_scheme.in_use}disabled{/if}"
						confirm="Вы действительно хотите удалить данную схему тарификации ?" >
					<i class="fa fa-remove"></i>Удалить 
					</a>
				</div>
			</div>

		</div>
		<div class="col-lg-6 col-md-6 col-sm-12">
			<div class="form-group">
				<div class="pull-right">
					<a name="btn_copy" type="button" 
					copy_suffix=" (Копия)"
					confirm="Вы действительно хотите добавить копию данной схемы тарификации ?"
					class="btn btn-link {if !$billing_scheme.id}disabled{/if}"><i class="fa fa-copy" style="margin-right: 8px"></i>Добавить копию схемы тарификации</a>
				</div>
			</div>			
		</div>

	</div>
			
</form>
</div>