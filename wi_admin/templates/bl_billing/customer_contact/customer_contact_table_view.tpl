{foreach $customer_contact as $c}
<tr>{if $customer_contact_type[$c.customer_contact_type].type == 'worker'}{$w="\r\n"|explode:$c.num}{/if}
	<td width="30%">{if $w}<i class="fa fa-address-book-o" style="margin-right:8px;"></i>{/if}{if $w && $w[1] != ''}{$w[1]}{else}{$customer_contact_type[$c.customer_contact_type].name}{/if}</td>
	<td width="70%">{if $w}{$w[0]}&nbsp;&nbsp;{$w[2]}{else}{$c.num}{/if}{if $c.comment}<i class="comment">{$c.comment}</i>{/if}
					{if $c.notify}<i class="fa fa-bell-o" style="margin-left:8px"></i>{/if}</td>
	<td><a name="edit_customer_contact" customer_contact_id="{$c.id}" class="pull-right"><i class="fa fa-pencil-square-o"></i></a></td>
</tr>
{/foreach}
