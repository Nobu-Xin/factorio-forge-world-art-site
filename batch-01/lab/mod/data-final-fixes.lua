-- Laboratory preview. Original integration, lights, shadow and research behavior remain intact.
local lab = data.raw.lab["lab"]
local function replace_lab_layers(layers)
  if not layers then return end
  for _, layer in pairs(layers) do
    if layer.filename and string.find(layer.filename, "lab%.png") then
      layer.filename = "__fw-native-preview-lab__/graphics/entity/lab.png"
      layer.width = 194
      layer.height = 174
      layer.frame_count = 33
      layer.line_length = 11
      layer.scale = 0.5
    end
  end
end
if lab then
  if lab.on_animation then replace_lab_layers(lab.on_animation.layers) end
  if lab.off_animation then replace_lab_layers(lab.off_animation.layers) end
end
local item = data.raw.item["lab"]
if item then
  item.icon = "__fw-native-preview-lab__/graphics/icons/lab.png"
  item.icon_size = 64
  item.icons = nil
end