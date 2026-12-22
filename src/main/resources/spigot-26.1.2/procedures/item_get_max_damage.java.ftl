<#include "mcitems.ftl">
/*@int*/(${mappedMCItemToItemStackCode(input$item, 1)}.getItemMeta() instanceof Damageable damageable && damageable.hasMaxDamage() ? damageable.getMaxDamage() : 0)