if not mods["dimensional-engineering-transport"] then return end

-- Dimensional Engineering Transport (formerly 5Dim's New Transport)
local C             = require("__loaders-modernized__.constants")
local cfg            = require("__loaders-modernized__.prototypes.settings-cache")
local utils          = require("__loaders-modernized__.scripts.utils")
local startup_settings = settings.startup

data:extend({
  {
    type = "item-subgroup",
    name = "transport-loader-mdrn",
    group = "transport",
    order = "jc"
  }
})

--- Dimensional Engineering uses the vanilla turbo tier as Mk4 when space-age is loaded.
--- It is still its own Mk4 tier, with its own technology, without space-age.
local loader = "mdrn-loader-04"
local underground = "dimensional-engineering-underground-belt-04"
local belt = "dimensional-engineering-transport-belt-04"
local tech_04 = "dimensional-engineering-logistics-4"
if mods["space-age"] then
  loader = "mdrn-turbo-loader"
  underground = "turbo-underground-belt"
  belt = "turbo-transport-belt"
  tech_04 = "turbo-transport-belt"
end

--- New Loaders
---@type table<string, LMLoaderTemplate>
local loaders = {
  ["01"] = {
    name = "mdrn-loader",
    localised_name = {"entity-name.mdrn-loader-01"},
    underground_name = "underground-belt",
    subgroup = "transport-loader-mdrn",
    next_upgrade = "mdrn-fast-loader",
    tint = util.color("ffc502d1"),
    unlocked_by = "logistics",
    recipe_data = {
      ingredients = {
        { type = "item", name = "inserter",           amount = 5 },
        { type = "item", name = "electronic-circuit", amount = 5 },
        { type = "item", name = "iron-gear-wheel",    amount = 5 },
        { type = "item", name = "iron-plate",         amount = 5 },
        { type = "item", name = "transport-belt",     amount = 5 }
      }
    }
  },
  ["02"] = {
    name = "mdrn-fast-loader",
    localised_name = {"entity-name.mdrn-loader-02"},
    underground_name = "fast-underground-belt",
    subgroup = "transport-loader-mdrn",
    next_upgrade = "mdrn-express-loader",
    tint = util.color("f91c0bd1"),
    unlocked_by = "logistics-2",
    recipe_data = {
      ingredients = {
        {type = "item", name = "fast-transport-belt", amount = 5},
        {type = "item", name = "mdrn-loader", amount = 1},
      }
    }
  },
  ["03"] = {
    name = "mdrn-express-loader",
    localised_name = {"entity-name.mdrn-loader-03"},
    underground_name = "express-underground-belt",
    subgroup = "transport-loader-mdrn",
    next_upgrade = loader,
    tint = util.color("06c2f6d1"),
    unlocked_by = "logistics-3",
    recipe_data = {
      ingredients = {
        {type = "item", name = "express-transport-belt", amount = 5},
        {type = "item", name = "mdrn-fast-loader", amount = 1},
      }
    }
  },
  ["04"] = {
    name = loader,
    localised_name = {"entity-name.mdrn-loader-04"},
    underground_name = underground,
    subgroup = "transport-loader-mdrn",
    next_upgrade = "mdrn-loader-05",
    tint = util.color("fe9ef5d1"),
    unlocked_by = tech_04,
    recipe_data = {
      ingredients = {
        {type = "item", name = belt, amount = 5},
        {type = "item", name = "mdrn-express-loader", amount = 1},
      }
    }
  },
  ["05"] = {
    name = "mdrn-loader-05",
    underground_name = "dimensional-engineering-underground-belt-05",
    subgroup = "transport-loader-mdrn",
    next_upgrade = "mdrn-loader-06",
    tint = util.color("33bd2bd1"),
    unlocked_by = "dimensional-engineering-logistics-5",
    recipe_data = {
      ingredients = {
        {type = "item", name = "dimensional-engineering-transport-belt-05", amount = 5},
        {type = "item", name = loader, amount = 1},
      }
    }
  },
  ["06"] = {
    name = "mdrn-loader-06",
    underground_name = "dimensional-engineering-underground-belt-06",
    subgroup = "transport-loader-mdrn",
    next_upgrade = "mdrn-loader-07",
    tint = util.color("906242d1"),
    unlocked_by = "dimensional-engineering-logistics-6",
    recipe_data = {
      ingredients = {
        {type = "item", name = "dimensional-engineering-transport-belt-06", amount = 5},
        {type = "item", name = "mdrn-loader-05", amount = 1},
      }
    }
  },
  ["07"] = {
    name = "mdrn-loader-07",
    underground_name = "dimensional-engineering-underground-belt-07",
    subgroup = "transport-loader-mdrn",
    next_upgrade = "mdrn-loader-08",
    tint = util.color("743e9bd1"),
    unlocked_by = "dimensional-engineering-logistics-7",
    recipe_data = {
      ingredients = {
        {type = "item", name = "dimensional-engineering-transport-belt-07", amount = 5},
        {type = "item", name = "mdrn-loader-06", amount = 1},
      }
    }
  },
  ["08"] = {
    name = "mdrn-loader-08",
    underground_name = "dimensional-engineering-underground-belt-08",
    subgroup = "transport-loader-mdrn",
    next_upgrade = "mdrn-loader-09",
    tint = util.color("dddddcd1"),
    unlocked_by = "dimensional-engineering-logistics-8",
    recipe_data = {
      ingredients = {
        {type = "item", name = "dimensional-engineering-transport-belt-08", amount = 5},
        {type = "item", name = "mdrn-loader-07", amount = 1},
      }
    }
  },
  ["09"] = {
    name = "mdrn-loader-09",
    underground_name = "dimensional-engineering-underground-belt-09",
    subgroup = "transport-loader-mdrn",
    next_upgrade = "mdrn-loader-10",
    tint = util.color("f47f16d1"),
    unlocked_by = "dimensional-engineering-logistics-9",
    recipe_data = {
      ingredients = {
        {type = "item", name = "dimensional-engineering-transport-belt-09", amount = 5},
        {type = "item", name = "mdrn-loader-08", amount = 1},
      }
    }
  },
  ["10"] = {
    name = "mdrn-loader-10",
    underground_name = "dimensional-engineering-underground-belt-10",
    subgroup = "transport-loader-mdrn",
    tint = util.color("6d6dffd1"),
    unlocked_by = "dimensional-engineering-logistics-10",
    recipe_data = {
      ingredients = {
        {type = "item", name = "dimensional-engineering-transport-belt-10", amount = 5},
        {type = "item", name = "mdrn-loader-09", amount = 1},
      }
    }
  },
}

MdrnLoaders.add_loaders(loaders)

-- Hide Dimensional Engineering 1x1 loaders
if startup_settings["mdrn-keep-5d-loaders"].value ~= "all" then
  for tier, loader in pairs(loaders) do
    local name_de = "dimensional-engineering-loader-1x1-" .. tier
    data.raw["loader-1x1"][name_de].hidden_in_factoriopedia = true
    data.raw["loader-1x1"][name_de].minable.result = loader.name
    data.raw["loader-1x1"][name_de].next_upgrade = nil
    data.raw["item"][name_de].hidden = true
    data.raw["recipe"][name_de].hidden = true
    utils.remove_recipe_from_effects(name_de, loader.unlocked_by)
  end
end

--- Hide Dimensional Engineering 1x2 loaders
if startup_settings["mdrn-keep-5d-loaders"].value == "none" then
  for tier, loader in pairs(loaders) do
    local name_de = "dimensional-engineering-loader-" .. tier
    if not string.match(loader.name, "%-" .. tier .. "$") then
      name_de = string.gsub(loader.name, "mdrn%-", "")
    end

    local ldr_entity = data.raw["loader"][name_de]
    if not ldr_entity then
      goto continue
    end

    ldr_entity.hidden_in_factoriopedia = true
    ldr_entity.minable.result = loader.name
    ldr_entity.next_upgrade = nil
    data.raw["recipe"][name_de].hidden = true
    data.raw["item"][name_de].hidden = true
    utils.remove_recipe_from_effects(name_de, loader.unlocked_by)
    ::continue::
  end
end

-- If the chute is enabled, move the item to the appropriate Dimensional Engineering Transport groups
local chute_item = data.raw["item"]["mdrn-chute-loader"]
if chute_item then
  chute_item.subgroup = "transport-misc"
  chute_item.order = "z"
end

-- Make stack loader more Dimensional Engineering like
if cfg.stacking == C.STACKING.STACK_TIER then
  local tint = util.color("000000d1")
  local structure = utils.create_entity_structure(tint)
  local stack_item = data.raw["item"]["mdrn-stack-loader"]
  if stack_item then
    stack_item.subgroup = "transport-misc"
    stack_item.order = "za"
    stack_item.icons = utils.create_icons(tint)
  end

  local stack_recipe = data.raw["recipe"]["mdrn-stack-loader"]
  if stack_recipe then
    stack_recipe.categories = {"crafting-with-fluid", "metallurgy"}
  end

  for _, sfx in ipairs(C.VARIANT_SUFFIXES) do
    local stack_ldr = data.raw["loader-1x1"]["mdrn-stack-loader" .. sfx]
    if stack_ldr then
      stack_ldr.structure = structure
      stack_ldr.icons = utils.create_icons(tint)
      if string.find(sfx, C.SPLIT_SUFFIX, 1, true) then
        stack_ldr.icons[#stack_ldr.icons+1] = {
          icon = C.GRAPHICS.SPLIT_ICON, icon_size = 64, scale = 0.18, shift = { -9, 9 }
        }
      end
      if string.find(sfx, C.WFS_SUFFIX, 1, true) then
        stack_ldr.icons[#stack_ldr.icons+1] = {
          icon = C.GRAPHICS.WFS_ICON, icon_size = 64, scale = 0.18, shift = { 0, 9 }
        }
      end
      if string.find(sfx, C.FILL_SUFFIX, 1, true) then
        stack_ldr.icons[#stack_ldr.icons+1] = {
          icon = C.GRAPHICS.FILL_ICON, icon_size = 64, scale = 0.18, shift = { 11, 9 }
        }
      end
    end
  end
end
