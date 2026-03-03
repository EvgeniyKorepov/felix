<div class="map_page" ctl="map_page" map_id="{$map.id}" >

	<svg>
	  <linearGradient id="lg-device-state-ok" x1="0%" y1="0%" x2="0%" y2="90%">
		<stop offset="0%" stop-color="#f2feec"/>
		<stop offset="100%" stop-color="#9BDD5A"/>
	  </linearGradient>	
	  <linearGradient id="lg-device-state-none" x1="0%" y1="0%" x2="0%" y2="90%">
		<stop offset="0%" stop-color="#fff"/>
		<stop offset="100%" stop-color="#DDDDDD"/>
	  </linearGradient>	
	  <linearGradient id="lg-device-state-warning" x1="0%" y1="0%" x2="0%" y2="90%">
		<stop offset="0%" stop-color="#fff"/>
		<stop offset="100%" stop-color="#FCD038"/>
	  </linearGradient>	
	  <linearGradient id="lg-device-state-error" x1="0%" y1="0%" x2="0%" y2="90%">
		<stop offset="0%" stop-color="#fff1f1"/>
		<stop offset="100%" stop-color="#ff4030"/>
	  </linearGradient>	
	</svg>

	<div name="map_menu" class="form-inline">
		<div class="btn-group btn-group-sm">
			<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" style="line-height:1.3;">
			  <span style="font-size:14px;"><i class="fa fa-plus fa-green"></i></span>&nbsp;<span class="caret"></span>
			</button>
			<ul class="dropdown-menu">
				<li name="add_device"><a>Добавить оборудование</a></li>
				<li name="add_link"><a>Добавить соединение</a></li>
			</ul>
		</div>
		
		<div class="input-group">
			<input name="filter" type="text" class="form-control" placeholder="Поиск" style="padding-left:32px;z-index:0">
			<span class="input-group-addon" name="clear_filter" style="cursor:pointer;border-left:0">
			<i class="fa fa-eraser" style="margin-right:0;"></i>
			</span>						  
			<i class="form-control-feedback fa fa-search" style="left:0;top:8px;"></i>
		</div>		
	</div>
	
</div>