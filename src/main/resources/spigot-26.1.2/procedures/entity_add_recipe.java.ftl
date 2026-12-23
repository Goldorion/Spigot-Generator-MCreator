<#include "mcelements.ftl">
if(${input$entity} instanceof HumanEntity _human)
	_human.discoverRecipe(${toIdentifier(input$recipe)});