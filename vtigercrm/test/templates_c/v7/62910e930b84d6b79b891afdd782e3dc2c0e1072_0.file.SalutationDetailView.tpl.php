<?php
/* Smarty version 3.1.39, created on 2025-02-28 18:38:15
  from '/var/www/html/layouts/v7/modules/Vtiger/uitypes/SalutationDetailView.tpl' */

/* @var Smarty_Internal_Template $_smarty_tpl */
if ($_smarty_tpl->_decodeProperties($_smarty_tpl, array (
  'version' => '3.1.39',
  'unifunc' => 'content_67c2029726a359_26999906',
  'has_nocache_code' => false,
  'file_dependency' => 
  array (
    '62910e930b84d6b79b891afdd782e3dc2c0e1072' => 
    array (
      0 => '/var/www/html/layouts/v7/modules/Vtiger/uitypes/SalutationDetailView.tpl',
      1 => 1740520834,
      2 => 'file',
    ),
  ),
  'includes' => 
  array (
  ),
),false)) {
function content_67c2029726a359_26999906 (Smarty_Internal_Template $_smarty_tpl) {
echo $_smarty_tpl->tpl_vars['RECORD']->value->getDisplayValue('salutationtype');?>


<?php echo $_smarty_tpl->tpl_vars['FIELD_MODEL']->value->getDisplayValue($_smarty_tpl->tpl_vars['FIELD_MODEL']->value->get('fieldvalue'),$_smarty_tpl->tpl_vars['RECORD']->value->getId(),$_smarty_tpl->tpl_vars['RECORD']->value);
}
}
