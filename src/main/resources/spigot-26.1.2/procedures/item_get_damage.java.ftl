<#include "mcitems.ftl">
/*@int*/(${mappedMCItemToItemStackCode(input$item, 1)}.getItemMeta() instanceof Damageable damageable ? damageable.getDamage() : 0)