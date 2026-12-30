-- Stone furnace preview. Original shadow, glow, collision and furnace behavior remain intact.
local furnace = data.raw.furnace["stone-furnace"]
if furnace and furnace.graphics_set and furnace.graphics_set.animation and furnace.graphics_set.animation.layers then
  for _, layer in pairs(furnace.graphics_set.animation.layers) do
    if layer.filename and string.find(layer.filename, "stone%-furnace%.png") then
      layer.filename = "__fw-native-preview-stone-furnace__/graphics/entity/stone-furnace.png"
      layer.width = 151
      layer.height = 146
      layer.scale = 0.5
    end
  end
end
local item = data.raw.item["stone-furnace"]
if item then
  item.icon = "__fw-native-preview-stone-furnace__/graphics/icons/stone-furnace.png"
  item.icon_size = 64
  item.icons = nil
end