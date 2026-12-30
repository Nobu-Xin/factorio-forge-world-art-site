-- Steel furnace preview. Original shadow, glow, working animation and behavior remain intact.
local furnace = data.raw.furnace["steel-furnace"]
if furnace and furnace.graphics_set and furnace.graphics_set.animation and furnace.graphics_set.animation.layers then
  for _, layer in pairs(furnace.graphics_set.animation.layers) do
    if layer.filename and string.find(layer.filename, "steel%-furnace%.png") then
      layer.filename = "__fw-native-preview-steel-furnace__/graphics/entity/steel-furnace.png"
      layer.width = 171
      layer.height = 174
      layer.scale = 0.5
    end
  end
end
local item = data.raw.item["steel-furnace"]
if item then
  item.icon = "__fw-native-preview-steel-furnace__/graphics/icons/steel-furnace.png"
  item.icon_size = 64
  item.icons = nil
end