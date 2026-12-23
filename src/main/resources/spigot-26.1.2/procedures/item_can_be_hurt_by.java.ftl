<#include "mcitems.ftl">
(${mappedMCItemToItemStackCode(input$item)}.getItemMeta().hasDamageResistant() &&
    ${mappedMCItemToItemStackCode(input$item)}.getItemMeta().getDamageResistances().contains(${input$damagesource}))