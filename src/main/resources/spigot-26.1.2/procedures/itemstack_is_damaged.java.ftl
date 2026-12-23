<#include "mcitems.ftl">
(${mappedMCItemToItemStackCode(input$item, 1)}.getItemMeta() instanceof Damageable damageable && damageable.getDamage() > 0)