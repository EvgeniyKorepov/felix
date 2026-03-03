<form name="fm_config_edit" class="form-horizontal" style="max-width:1400px" >
	<input name="daemon_name" type="hidden" value="{$daemon_name}">
	<input name="module_name" type="hidden" value="{$module_name}">

    <div module_config_data />

    {if $no_config_required}{$config_mode='form'}{/if}    

	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-page-header pull-left">
					Конфигурация модуля &laquo;<span>{$module_name}</span>&raquo;<a style="margin-left:15px;" target="_blank" href="https://wiki.felix-billing.ru/#/docs/module/{$module_name}"><i class="fa fa-question-circle-o"></i></a>
			</div>

			<div class="btn-group pull-right">
                <a class="btn btn-default" href="#" name="config_mode_select">
                	<i class="fa {if $config_mode == 'form'}fa-th-list{else}fa-code{/if}"></i>
                    
                </a>
                <a class="btn btn-default dropdown-toggle" data-toggle="dropdown" href="#"><span class="caret"></span></a>
                <ul class="dropdown-menu">
                  <li><a href="#" config_mode="form" config_mode_icon="fa fa-th-list"><i class="fa fa-th-list"></i> Форма</a></li>
                  <li><a href="#" config_mode="text" config_mode_icon="fa fa-code"><i class="fa fa-code"></i> JSON</a></li>
                </ul>
			</div><!-- /btn-group -->
                      
		</div>
	</div>

	{* конфигурация в текстовом виде (JSON) *}
	<div name="module_config_text" config_mode="text" class="row" {if $config_mode != 'text'}style="display:none"{/if}>
		<div class="col-sm-12">
			<textarea class="form-control" rows="30">{if $module_config}{$module_config|@json_encode:64 nofilter}{else}{literal}{}{/literal}{/if}</textarea>
		</div>
	</div>

	{* конфигурация в виде редактируемой формы *}
	<div name="module_config_form" config_mode="form" class="row" {if $config_mode != 'form'}style="display:none"{/if}>
		<div class="col-sm-12" style="padding:30px;border-bottom: 1px #ccc solid;border-top: 1px #ccc solid;">        	
			<div name="module_config_form_inner" {if !$no_config_required}style="max-width:900px"{/if} >
            {block name=module_config_form}
            {if $no_config_required}
            <div style="color: #777;text-align: center;padding: 100px;">
            <i class="fa fa-info-circle" style="font-size:18px; position: absolute; margin-left: -30px; color: #ccc"></i>Дополнительное конфигурирование модуля не требуется.
            </div>
			{/if}
            {/block}
            </div>
		</div>
	</div>



	<div style="height:30px;"></div>


	<div class="row">
		<div class="col-sm-12">
			
			<div class="form-group">
				<div class="col-xs-offset-1 col-xs-8">
					<nobr>
						<input name="btn_save" type="button" class="btn btn-save" value="Сохранить" />
						<a name="btn_delete" class="btn-delete"
							confirm="Вы действительно хотите удалить данный модуль из конфигурации ?" >
						<i class="fa fa-remove"></i>Удалить 
						</a>
					</nobr>
				</div>
			</div>
		
		</div>
	</div>
</form>

	