<#include "mcitems.ftl">
/*@int*/(${mappedMCItemToItemStackCode(input$item)}.getItemMeta().hasFood() ? ${mappedMCItemToItemStackCode(input$item)}.getItemMeta().getFood().getSaturation() : 0)