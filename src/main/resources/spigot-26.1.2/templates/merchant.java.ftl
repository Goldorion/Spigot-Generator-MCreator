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
<#include "mcitems.ftl">

package ${package}.merchants;

public class ${name}Merchant {

	public static MerchantInventoryViewBuilder<MerchantView> createMerchant() {
		Merchant merchant = Bukkit.createMerchant();
		List<MerchantRecipe> recipes = new ArrayList<>();
		<#list data.recipes as recipe>
		    recipes.add(${JavaModName}Merchants.newRecipe(${mappedMCItemToItemStackCode(recipe.price1, recipe.countPrice1)},
		            <#if recipe.hasSecondItem()>${mappedMCItemToItemStackCode(recipe.price2, recipe.countPrice2)}<#else>null</#if>,
		            ${mappedMCItemToItemStackCode(recipe.result, recipe.countResult)}, ${recipe.maxUses}, ${recipe.experienceReward},
		            ${recipe.priceMultiplier}f));
		</#list>
		merchant.setRecipes(recipes);

		return MenuType.MERCHANT.builder().merchant(merchant).title("${data.title}");
	}
}
<#-- @formatter:on -->