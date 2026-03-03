{include file="common/i18n/i18n.tpl"}{*

*}{foreach $report_columns as $c}{if $c.visible == '1'}"{$c.label|escape}";{/if}{/foreach}

{foreach $report_data as $d}{foreach $report_columns as $c}{if $c.visible == '1'}"{$d[$c.name]|escape}";{/if}{/foreach}

{/foreach}
