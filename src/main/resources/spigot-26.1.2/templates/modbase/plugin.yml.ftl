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
  <#list types.bukkitcommands as command>
  ${command.commandName}:
  <#if command.description?has_content>
    description: "${command.description}"
  </#if>
  <#if command.usage?has_content>
    usage: "${command.usage}"
  </#if>
    permission: ${command.permission}
  <#if command.permissionMessage?has_content>
    permission-message: "${command.permissionMessage}"
  </#if>
  </#list>