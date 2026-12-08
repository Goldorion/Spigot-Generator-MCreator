main: ${package}.${JavaModName}
name: ${settings.getModName()?replace(" ", "")}
version: ${settings.getVersion()}
authors: [${settings.getAuthor()}]
<#if settings.getDescription()?has_content>
description: ${settings.getDescription()}
</#if>
<#if settings.getWebsiteURL()?has_content>
website: ${settings.getWebsiteURL()}
</#if>
api-version: 26.1

commands:
  <#list types.commands as command>
  ${command.commandName}:
    permission: ${command.getGeneratableElement().commandName}.use
  </#list>
