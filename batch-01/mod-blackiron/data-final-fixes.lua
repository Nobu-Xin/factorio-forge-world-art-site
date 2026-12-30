-- Black-iron alternative. Keep Factorio's original base, shadow and interface contract.
local machine = data.raw["assembling-machine"]["assembling-machine-1"]
if machine and machine.graphics_set and machine.graphics_set.animation and machine.graphics_set.animation.layers then
  for _, layer in pairs(machine.graphics_set.animation.layers) do
    if layer.filename and string.find(layer.filename, "assembling%-machine%-1%-anim") then
      layer.filename = "__fw-native-preview-batch-01-blackiron__/graphics/entity/assembling-machine-1-anim-b.png"
      layer.width = 140
      layer.height = 158
      layer.frame_count = 64
      layer.line_length = 8
      layer.scale = 0.5
    end
  end
end
local item = data.raw.item["assembling-machine-1"]
if item then
  item.icon = "__fw-native-preview-batch-01-blackiron__/graphics/icons/assembling-machine-1-b.png"
  item.icon_size = 64
  item.icons = nil
end