<#include "mcitems.ftl">
(${mappedMCItemToItemStackCode(input$item, 1)}.getAmount() > 0 && !${mappedMCItemToItemStackCode(input$item, 1)}.getType().isAir())