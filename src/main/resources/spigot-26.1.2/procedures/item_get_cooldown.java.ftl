<#include "mcitems.ftl">
/*@int*/(${input$entity} instanceof HumanEntity _plrCldRem${cbi} ? _plrCldRem${cbi}.getCooldown(${mappedMCItemToItemStackCode(input$item)}) : 0)