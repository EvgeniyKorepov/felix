<!DOCTYPE html>
<html lang="ru">
{$v=$product_info.version}
{$version="`$v.major`_`$v.minor`_`$v.maintenance`_`$v.revision`"}
{$vhex=$version|bin2hex}
	<head>
		<meta charset="utf-8">
		<meta http-equiv="X-UA-Compatible" content="IE=edge">
		<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
		<meta name="viewport" content="width=device-width, initial-scale=1">
		<meta name="description" content="">
		<meta name="author" content="">
		<meta name="application-name" content="{$product_info.name}"
			  data-vhex="{$vhex}"
			  data-vmajor="{$v.major}"
			  data-vminor="{$v.minor}"
			  data-vmaintenance="{$v.maintenance}"
			  data-vrevision="{$v.revision}"
			  />
		<title name="web_interface_title">{$web_interface.title}</title>
<!-- favicon -->
		<link rel="apple-touch-icon" sizes="180x180" href="/templates/common/css/favicon/apple-touch-icon.png">
		<link rel="icon" type="image/png" sizes="32x32" href="/templates/common/css/favicon/favicon-32x32.png">
		<link rel="icon" type="image/png" sizes="16x16" href="/templates/common/css/favicon/favicon-16x16.png">
		<link rel="manifest" href="/templates/common/css/favicon/site.webmanifest">	  
<!-- css -->
		<link href="/templates/common/lib/jquery-ui/jquery-ui.min.css?{$vhex}" rel="stylesheet">
		<link href="/templates/common/lib/bootstrap/css/bootstrap.css?{$vhex}" rel="stylesheet">
		<link href="/templates/common/lib/font-awesome/css/font-awesome.min.css?{$vhex}" rel="stylesheet">
		<link href="/templates/common/lib/bootstrap-datepicker/bootstrap-datepicker.min.css?{$vhex}" rel="stylesheet">
		<link href="/templates/common/lib/bootstrap-datetimepicker/bootstrap-datetimepicker.min.css?{$vhex}" rel="stylesheet">
		<link href="/templates/common/lib/bootstrap-multiselect/bootstrap-multiselect.css?{$vhex}" rel="stylesheet">
		<link href="/templates/common/lib/jquery.fancytree/ui.fancytree.css?{$vhex}" rel="stylesheet">
		<link href="/templates/common/lib/jquery.splitter/jquery.splitter.css?{$vhex}" rel="stylesheet">
		<link href="/templates/common/lib/codemirror/codemirror.css?{$vhex}" rel="stylesheet">
		<link href="/templates/common/lib/leaflet/leaflet.css?{$vhex}" rel="stylesheet">
		<link href="/templates/common/lib/leaflet.easybutton/easy-button.css?{$vhex}" rel="stylesheet">
		<link href="/templates/common/lib/spectrum/spectrum.min.css?{$vhex}" rel="stylesheet">
		<link href="/templates/common/css/main.css?{$vhex}" rel="stylesheet">
		<link href="/templates/common/css/tablist.css?{$vhex}" rel="stylesheet">

<!-- module css -->
{foreach $css_files as $f}{if $f}
		<link href="{$f}?{$vhex}" rel="stylesheet">
{/if}{/foreach}

<!-- lib -->
		<script src="/templates/common/lib/jquery/jquery.min.js?{$vhex}"></script>
		<script src="/templates/common/lib/jquery-ui/jquery-ui.min.js?{$vhex}"></script>
		<script src="/templates/common/lib/bootstrap/js/bootstrap.min.js?{$vhex}"></script>
		<script src="/templates/common/lib/bootstrap-datepicker/bootstrap-datepicker.min.js?{$vhex}"></script>
		<script src="/templates/common/lib/bootstrap-datepicker/bootstrap-datepicker.ru.min.js?{$vhex}"></script>
		<script src="/templates/common/lib/bootstrap-multiselect/bootstrap-multiselect.js?{$vhex}"></script>
		<script src="/templates/common/lib/jquery.fancytree/jquery.fancytree.min.js?{$vhex}"></script>
		<script src="/templates/common/lib/jquery.splitter/jquery.splitter.js?{$vhex}"></script>
		<script src="/templates/common/lib/jquery.maskedinput/jquery.maskedinput.js?{$vhex}"></script>
        <script src="/templates/common/lib/jquery.serialize-object/jquery.serialize-object.js?{$vhex}"></script>
		<script src="/templates/common/lib/highcharts/highcharts.js?{$vhex}"></script>
		<script src="/templates/common/lib/d3/d3.v4.min.js?{$vhex}"></script>
		<script src="/templates/common/lib/moment/moment-with-locales.min.js?{$vhex}"></script>
		<script src="/templates/common/lib/bootstrap-datetimepicker/bootstrap-datetimepicker.min.js?{$vhex}"></script>
		<script src="/templates/common/lib/codemirror/codemirror.js?{$vhex}"></script>
		<script src="/templates/common/lib/codemirror/xml.js?{$vhex}"></script>
		<script src="/templates/common/lib/codemirror/shell.js?{$vhex}"></script>
        <script src="/templates/common/lib/codemirror/javascript.js?{$vhex}"></script>
        <script src="/templates/common/lib/codemirror/smarty.js?{$vhex}"></script>
		<script src="/templates/common/lib/codemirror/sql.js?{$vhex}"></script>
		<script src="/templates/common/lib/leaflet/leaflet.js?{$vhex}"></script>		
		<script src="/templates/common/lib/leaflet.easybutton/easy-button.js?{$vhex}"></script>
		<script src="/templates/common/lib/spectrum/spectrum.min.js?{$vhex}"></script>	

<!-- main -->
		<script src="/templates/common/msg.js?{$vhex}"></script>
		<script src="/templates/common/api.js?{$vhex}"></script>
		<script src="/templates/common/tablist.js?{$vhex}"></script>
		<script src="/templates/common/wnd.js?{$vhex}"></script>
		<script src="/templates/common/validator.js?{$vhex}"></script>
		<script src="/templates/common/init.js?{$vhex}"></script>

<!-- modules -->
{foreach $js_files as $f}{if $f}
		<script src="{$f}?{$vhex}"></script>
{/if}{/foreach}

	</head>
</html>
