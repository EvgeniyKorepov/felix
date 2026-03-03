<div name="discount_basic_discount_params" ctl="discount_basic_discount_params">

	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">
			<div class="catalog-section-header">Параметры скидки</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Значение скидки ({if $discount.discount_class_id == 101}процент{else if $discount.discount_class_id == 102}сумма{/if})</label>
				<div class="col-xs-8">
					<input class="form-control" type="text" name="discount[params][value]"
						value="{$discount.params.value}" validate="non-empty,positive{if $discount.discount_class_id == 101},max:100{/if}" />
				</div>
			</div>
			
		</div>

		<div class="col-lg-6 col-md-8 col-sm-12">
			
			<div class="catalog-section-header">&nbsp;</div>
			{$manual= $discount.discount_period_duration == 0 || $discount.discount_period_unit == 0}
			<div class="form-group">
				<label class="col-xs-4 control-label">Отключение скидки</label>
				<div class="col-xs-8">
					<select name="detach_method" class="form-control">
						<option value="0" {if $manual != 0}selected{/if}>Вручную</option>
						<option value="1" {if $manual == 0}selected{/if}>Автоматически</option>
					</select>
				</div>
			</div>
			
			<div name="discount_auto_detach" class="form-group" {if $manual}style="display:none"{/if}>
				<label class="col-xs-4 control-label">Период действия скидки</label>
				<div class="col-xs-4">
					<input name="discount[discount_period_duration]" type="hidden" value="0" >
					<input name="discount[discount_period_duration]" type="text" class="form-control" 
					value="{$discount.discount_period_duration}"
					validate="non-empty,integer,positive"
					{if $manual}disabled{/if}
					>
				</div>							
				<div class="col-xs-4">
					<input name="discount[discount_period_unit]" type="hidden" value="0" >
					<select name="discount[discount_period_unit]" class="form-control" {if $manual}disabled{/if}>
						{foreach $billing_period_unit as $id => $name}
						{if $id > 0}
						<option value="{$id}" {if $discount.discount_period_unit == $id}selected{/if}>{$name}</option>
						{/if}
						{/foreach}
					</select>
				</div>							
			</div>
			
		</div>
		
		<div class="col-xs-12">
			<div class="form-group">
				<label class="col-lg-2 visible-lg hidden-md control-label">Типы платежей к которым применяется скидка</label>
				<div class="col-lg-10 col-md-8">
					{include file="bl_billing/discount/discount_payment_type_table.tpl"}
					<a {if $discount.id != 0}name="add_discount_payment_type"{/if} class="btn-link {if $discount.id == 0}disabled{/if}">
						<i class="fa fa-plus fa-green"></i>Добавить тип платежа
					</a>

				</div>
			</div>
			
		</div>
	
	</div>
</div>