<#include "mcitems.ftl">
if (${mappedMCItemToItemStackCode(input$item, 1)}.getItemMeta() instanceof Damageable damageable) {
	damageable.setDamage(damageable.getDamage() - ${opt.toInt(input$amount)});
}