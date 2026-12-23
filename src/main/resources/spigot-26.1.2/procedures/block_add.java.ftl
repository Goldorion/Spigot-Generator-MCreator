<#include "mcelements.ftl">
<#include "mcitems.ftl">
world.getBlockAt(${toBlockPos(input$x,input$y,input$z)}).setType(${mappedBlockToBlockStateCode(input$block)});