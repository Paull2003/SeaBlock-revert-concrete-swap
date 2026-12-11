-- Reverts the tile swap from SeaBlock/data-updates/concrete.lua.
-- Each item places its own floor tile again, and each tile returns its own
-- item again when mined.

local pairs_to_restore = {
  { item = "concrete", tile = "concrete" },
  { item = "refined-concrete", tile = "refined-concrete" },
  { item = "angels-concrete-brick", tile = "angels-tile-concrete-brick" },
  { item = "angels-reinforced-concrete-brick", tile = "angels-tile-reinforced-concrete-brick" },
}

for _, p in pairs(pairs_to_restore) do
  local item = data.raw.item[p.item]
  local tile = data.raw.tile[p.tile]

  if item and item.place_as_tile and tile then
    item.place_as_tile.result = p.tile
  end

  if tile and data.raw.item[p.item] then
    if tile.minable then
      tile.minable.result = p.item
    end
    tile.placeable_by = { item = p.item, count = 1 }
  end
end
