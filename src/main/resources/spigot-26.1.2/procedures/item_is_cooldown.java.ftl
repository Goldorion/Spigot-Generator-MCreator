<#include "mcitems.ftl">
(${input$entity} instanceof HumanEntity _plrCldRem${cbi} ? _plrCldRem${cbi}.hasCooldown(${mappedMCItemToItemStackCode(input$item)}) : false)