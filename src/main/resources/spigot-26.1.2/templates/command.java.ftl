<#--
 # This file is part of Spigot-Generator-MCreator.
 # Copyright (C) 2020-2026, Goldorion, opensource contributors
 #
 # Spigot-Generator-MCreator is free software: you can redistribute it and/or modify
 # it under the terms of the GNU Lesser General Public License as published by
 # the Free Software Foundation, either version 3 of the License, or
 # (at your option) any later version.
 # Spigot-Generator-MCreator is distributed in the hope that it will be useful,
 # but WITHOUT ANY WARRANTY; without even the implied warranty of
 # MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 # GNU Lesser General Public License for more details.
 #
 # You should have received a copy of the GNU Lesser General Public License
 # along with Spigot-Generator-MCreator.  If not, see <https://www.gnu.org/licenses/>.
-->
<#-- @formatter:off -->
<#include "procedures.java.ftl">

package ${package}.commands;

import org.bukkit.command.Command;
import org.bukkit.entity.Entity;

public class ${name} implements CommandExecutor {

	@Override
	public boolean onCommand(CommandSender sender, Command cmd, String label, String[] args) {
		if(label.equalsIgnoreCase("${data.commandName}") && sender.hasPermission("${data.permission}") <#if data.requiresOp>&& sender.isOp()</#if>) {
			double x = 0;
			double y = 0;
			double z = 0;

			Entity entity = null;

			World world = null;

			boolean isEntity = false;
			boolean isCommandBlock = false;
			boolean isConsole = false;

			if (sender instanceof Entity) {
				isEntity = true;

				entity = (Entity) sender;
				x = entity.getLocation().getX();
				y = entity.getLocation().getX();
				z = entity.getLocation().getX();
				world = entity.getWorld();
			} else if (sender instanceof BlockCommandSender) {
				isCommandBlock = true;

				x = ((BlockCommandSender) sender).getBlock().getLocation().getX();
				y = ((BlockCommandSender) sender).getBlock().getLocation().getX();
				z = ((BlockCommandSender) sender).getBlock().getLocation().getX();
				world = ((BlockCommandSender) sender).getBlock().getWorld();
			} else {
				isConsole = true;
			}

			HashMap<String, String> cmdparams = new HashMap<>();
			int[] index = {-1};
			Arrays.stream(args).forEach(param -> {
				if (index[0] >= 0)
					cmdparams.put(Integer.toString(index[0]), param);
				index[0]++;
			});

			<#if hasProcedure(data.onCommandExecuted)>
			<@procedureOBJToCode data.onCommandExecuted/>
			</#if>

			return true;
		}
		return false;
	}
}
<#-- @formatter:on -->