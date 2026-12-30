-- Electric furnace preview. Original shadow, heater, glow, propellers and behavior remain intact.
local furnace = data.raw.furnace["electric-furnace"]
if furnace and furnace.graphics_set and furnace.graphics_set.animation and furnace.graphics_set.animation.layers then
  for _, layer in pairs(furnace.graphics_set.animation.layers) do
    if layer.filename and string.find(layer.filename, "electric%-furnace%.png") then
      layer.filename = "__fw-native-preview-electric-furnace__/graphics/entity/electric-furnace.png"
      layer.width = 239
      layer.height = 219
      layer.scale = 0.5
    end
  end
end
local item = data.raw.item["electric-furnace"]
if item then
  item.icon = "__fw-native-preview-electric-furnace__/graphics/icons/electric-furnace.png"
  item.icon_size = 64
  item.icons = nil
end