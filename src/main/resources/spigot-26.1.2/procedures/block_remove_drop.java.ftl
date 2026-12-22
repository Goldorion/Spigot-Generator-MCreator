<#include "mcelements.ftl">
world.getBlock(${toBlockPos(input$x,input$y,input$z)}).getBlock().breakNaturally();