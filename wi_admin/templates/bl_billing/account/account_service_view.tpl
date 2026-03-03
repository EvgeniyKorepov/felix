{include file="common/i18n/i18n.tpl"}

{function name=service_table}
<table class="table table-frame">
	<thead>
	<tr>
		<td style="width:60%">Название</td><td>Стоимость услуги</td><td>Расчетный период</td><td></td>
	</tr>
	</thead>


	{foreach $service as $s}

		{if $service_group_id}
			{if $s.service_group_id != $service_group_id}{continue}{/if}
		{else}
			{if $s.service_group && $s.service_group.tariff_service_group}{continue}{/if}
		{/if}

		{$attached= 0}
		{foreach $account_service as $as}
			{if $s.id == $as.service.id}
				{assign var=attached value=$attached+1}
				{if $s.instance_limit == 1}
					{break}
				{/if}
			{/if}
		{/foreach}

		{if !$attached || $s.instance_limit == 0 || $s.instance_limit > $attached}

			{if $s.billing_scheme.billing_period_type}
				{call 	name=print_period_unit 
						unit=$s.billing_scheme.billing_period_unit 
						duration=$s.billing_scheme.billing_period_duration
						assign=billing_period}
			{/if}

			<tr>
				<td>{$s.name}{if $s.comment}<i class="comment">{$s.comment}</i>{/if}
					{if $attached && $s.instance_limit != 0}
					( Доступно дополнительных подключений: {$s.instance_limit - $attached} )
					{/if}
				</td>
				<td>
					{$s.price_periodic|round:2} {$currency[$s.currency].short_name}
					{if $s.price_attach}
						, подключение: {$s.price_attach} {$currency[$s.currency].short_name}
					{/if}
					{if $s.price_detach}
						, отключение: {$s.price_detach} {$currency[$s.currency].short_name}
					{/if}
				</td>
				<td>
					{if $s.billing_scheme.billing_period_type}
						{$s.billing_scheme.billing_period_duration}
						{$billing_period}
					{else}
						период тарифного плана
					{/if}
				</td>
				<td>
					<a name="account_service_attach" service_id="{$s.id}" class="btn-link pull-right">Подключить</a>
				</td>
			</tr>
		{/if}

	{/foreach}

</table>
{/function}


{function name=discount_table}
	{if $group || $discount}
		{foreach $group as $g}
			<div style="font-size: 16px;padding-bottom: 15px;{if $g@index!=0}margin-top: 30px;{/if}">{$g.name|escape}</div>
			{call name=discount_table group=$g.discount_group discount=$g.discount}
		{/foreach}
		
		{if $discount}

		<table class="table table-frame">
			<thead>
			<tr>
				<td style="width:60%">Название</td><td></td>
			</tr>
			</thead>
			{foreach $discount as $d}
				{$attached= 0}
				{foreach $account_discount as $ad}
					{if $d.id == $ad.discount.id}
						{$attached= 1}
						{break}
					{/if}
				{/foreach}

				{if !$attached}
				<tr>
					<td>
						{$d.name}{if $d.comment} <i>{$d.comment|escape}</i>{/if}
					</td>
					<td>
						<a name="account_discount_attach" discount_id="{$d.id}" class="btn-link pull-right">Подключить</a>
					</td>
				</tr>
				{/if}
			{/foreach}
		</table>
		{/if}
	
	{/if}

{/function}


<ul name="tariff_service_tablist" class="nav nav-tabs" style="/*margin: 0 -10px;*/">
	<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_attached]">Подключенные опции и услуги</a></li>
	<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_available_service]">Доступные для подключения услуги</a></li>
	<li><a data-toggle="tab" data-target="#{$win_id} [name=tab_available_discount]">Доступные скидки</a></li>
	<li name="name" class="pull-right"><a class="btn btn-link" name="account_service_history"><i class="fa fa-history"></i>История</a></li>
</ul>

<div class="tab-content">
	<div class="tab-pane" name="tab_attached">
		<div class="form-horizontal form-inner">
			<div class="row">
				<div class="col-sm-12">
					<table class="table table-frame">
						<thead>
							<tr>
								<td>Название</td><td>Дата подключения</td><td>Тип</td><td>Стоимость</td><td>Период действия</td><td></td>
							</tr>
						</thead>
						{foreach $account_service as $as}
							{$s= $as.service}
	
							{if $s.billing_scheme.billing_period_type}
								{call 	name=print_period_unit 
										unit=$s.billing_scheme.billing_period_unit 
										duration=$s.billing_scheme.billing_period_duration
										assign=billing_period}
							{/if}
	
							<tr>
								<td>
									{$s.name}{if $s.comment}<i class="comment">{$s.comment}</i>{/if}
								</td>
								<td>
									{$as.date_attach|date_format:$i18n.date_format.datetime}
								</td>
								<td>
									Услуга
								</td>
								<td>
									{$s.price_periodic|round:2} {$currency[$s.currency].short_name}
									{if $s.price_attach}
										, подключение: {$s.price_attach} {$currency[$s.currency].short_name}
									{/if}
									{if $s.price_detach}
										, отключение: {$s.price_detach} {$currency[$s.currency].short_name}
									{/if}
								</td>
								<td>
									{if $s.billing_scheme.billing_period_type}
										{$s.billing_scheme.billing_period_duration}
										{$billing_period}
									{else}
										Расчетный период тарифного плана
									{/if}
								</td>
								<td>
									<a
									name="account_service_detach"
									account_service_id="{$as.id}"
									confirm="Вы действительно хотите отключить данную услугу ?"
									class="btn-link pull-right">Отключить</a>
								</td>
							</tr>
	
						{/foreach}

						{foreach $account_discount as $ad}
							{$d= $ad.discount}
							<tr>
								<td>
									{$d.name}{if $d.comment}<i class="comment">{$d.comment}</i>{/if}
								</td>
								<td>
									{$ad.date_attach|date_format:$i18n.date_format.datetime}
								</td>
								<td>
									Скидка
								</td>
								<td>
									-
								</td>
								<td>
									{if $ad.date_detach}
										{$ad.date_attach|date_format:$i18n.date_format.date}
											<sup>{$ad.date_attach|date_format:$i18n.date_format.time}</sup>
										&nbsp;&ndash;&nbsp;
										{$ad.date_detach|date_format:$i18n.date_format.date}
											<sup>{$ad.date_detach|date_format:$i18n.date_format.time}</sup>
									{else}
										с&nbsp;{$ad.date_attach|date_format:$i18n.date_format.date}
											<sup>{$ad.date_attach|date_format:$i18n.date_format.time}</sup>
									{/if}
								</td>
								<td>
									<a
									name="account_discount_detach"
									account_discount_id="{$ad.id}"
									confirm="Вы действительно хотите отключить данную скидку ?"
									class="btn-link pull-right">Отключить</a>
								</td>
							</tr>
	
						{/foreach}
						
						
					</table>
				</div>
			</div>
		</div>
	</div>

	<div class="tab-pane" name="tab_available_service">
		<div class="form-horizontal form-inner">
			<div class="row">
				<div class="col-sm-12">
					{call name=service_table }
					{foreach $service_group	as $sg}
						{$in_group=0}
						{foreach $service as $s}
							{if $s.service_group_id == $sg.id}{$in_group= 1}{/if}
						{/foreach}
						{if $in_group}
						<div style="font-size: 16px;padding-bottom: 15px;margin-top: 30px;">{if $sg.tariff_service_name != ''}{$sg.tariff_service_name}{else}{$sg.name}{/if}</div>
						{call name=service_table service_group_id=$sg.id}
						{/if}
					{/foreach}
				</div>
			</div>
		</div>
	</div>

	<div class="tab-pane" name="tab_available_discount">
		<div class="form-horizontal form-inner">
			<div class="row">
				<div class="col-sm-12">
					{call name=discount_table group=$discount_group discount=$discount}
				</div>
			</div>
		</div>
	</div>


</div>






