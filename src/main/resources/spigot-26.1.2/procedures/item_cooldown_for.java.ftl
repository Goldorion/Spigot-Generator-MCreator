<#include "mcitems.ftl">
if(${input$entity} instanceof HumanEntity _humanentity)
	_humanentity.setCooldown(${mappedMCItemToItemStackCode(input$item)}, ${opt.toInt(input$ticks)});