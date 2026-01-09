<?php
/* Smarty version 3.1.39, created on 2025-02-28 16:54:01
  from '/var/www/html/layouts/v7/modules/Install/InstallPreProcess.tpl' */

/* @var Smarty_Internal_Template $_smarty_tpl */
if ($_smarty_tpl->_decodeProperties($_smarty_tpl, array (
  'version' => '3.1.39',
  'unifunc' => 'content_67c1ea2987a0a3_63400363',
  'has_nocache_code' => false,
  'file_dependency' => 
  array (
    'e5334c878f38cb83f8030f10eeeb00d2b0ef4360' => 
    array (
      0 => '/var/www/html/layouts/v7/modules/Install/InstallPreProcess.tpl',
      1 => 1740520792,
      2 => 'file',
    ),
  ),
  'includes' => 
  array (
  ),
),false)) {
function content_67c1ea2987a0a3_63400363 (Smarty_Internal_Template $_smarty_tpl) {
?>
<input type="hidden" id="module" value="Install" />
<input type="hidden" id="view" value="Index" />
<div class="container-fluid page-container">
	<div class="row">
		<div class="col-sm-6">
			<div class="logo">
				<img src="<?php echo vimage_path('logo.png');?>
"/>
			</div>
		</div>
		<div class="col-sm-6">
			<div class="head pull-right">
				<h3><?php echo vtranslate('LBL_INSTALLATION_WIZARD','Install');?>
</h3>
			</div>
		</div>
	</div>
<?php }
}
