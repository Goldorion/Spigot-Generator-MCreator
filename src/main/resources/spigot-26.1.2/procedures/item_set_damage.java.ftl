<#include "mcitems.ftl">
if (${mappedMCItemToItemStackCode(input$item, 1)}.getItemMeta() instanceof Damageable damageable) {
	damageable.setDamage(${opt.toInt(input$amount)});
}