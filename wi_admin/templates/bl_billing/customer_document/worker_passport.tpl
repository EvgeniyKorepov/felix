
{extends file="bl_billing/customer_document/passport.tpl"}

{block name="passport_extra_fields_top"}
	<div class="form-group">
		<label class="col-xs-4 control-label">Сотрудник</label>
		<div class="col-xs-8">
			{if $customer_document.customer_contact_readonly}<input name="customer_document[customer_contact_id]" type="hidden" value="{$customer_document.customer_contact_id}">{/if}			
			<select name="customer_document[customer_contact_id]" class="form-control" 
				{*if $customer_document.customer_contact_readonly}disabled{/if*}>
				<option></option>
				{foreach $customer_contact as $cc}
					{if $cc.customer_contact_type == 91} {* Сотрудник *}
					{$worker="\n"|explode:$cc.num}
					<option value="{$cc.id}"
							{if $customer_document.customer_contact_id == $cc.id}selected{/if}
							>{$worker[0]}{if $worker[1]} ( {$worker[1]} ){/if}</option>
					{/if}
				{/foreach}
			</select>
		</div>
	</div>
{/block}
