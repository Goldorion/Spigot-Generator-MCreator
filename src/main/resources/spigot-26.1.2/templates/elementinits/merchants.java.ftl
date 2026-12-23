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
package ${package}.init;

public class ${JavaModName}Merchants {

	<#list types.merchants as merchant>
		public static MerchantInventoryViewBuilder<MerchantView> ${merchant.getModElement().getRegistryNameUpper()} = ${merchant.getModElement().getName()}Merchant.createMerchant();
	</#list>

	public static MerchantRecipe newRecipe(ItemStack item1, ItemStack item2, ItemStack result, int maxUses, boolean experienceReward, float priceMultiplier) {
		MerchantRecipe recipe = new MerchantRecipe(result, 0, maxUses, experienceReward, 0, priceMultiplier);
        recipe.addIngredient(item1);
        if (item2 != null)
            recipe.addIngredient(item2);

        return recipe;
	}
}
<#-- @formatter:on -->