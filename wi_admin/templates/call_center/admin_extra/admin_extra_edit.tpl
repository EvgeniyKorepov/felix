<div name="fm_admin_extra" class="form-horizontal" >

	<div class="form-group">
		<label class="col-xs-1 control-label"></label>
		<div class="col-xs-10">
			<div class="checkbox">
				<label>
					<input name="admin_extra[notify]" type="hidden" value="0" />
					<input name="admin_extra[notify]" 
					type="checkbox" value="1" {if $admin_extra.notify}checked{/if} >Отображать уведомления при телефонных вызовах
				</label>
			</div>
		</div>
	</div>

	<div class="form-group">
		<label class="col-xs-7 control-label">на внутренний номер оператора</label>
		<div class="col-xs-4">
			<input name="admin_extra[phone]" class="form-control" placeholder="любой" value="{$admin_extra.phone}" />
		</div>
	</div>

</div>