-- Forge World native redesign v7 pixelized frame preview.
-- This mod only replaces visual layers and icons. Native behavior, collisions,
-- shadows, interfaces, direction order, and prototype contracts remain intact.

local function set_icon(item_name, filename)
  local item = data.raw.item and data.raw.item[item_name]
  if item then
    item.icon = "__fw-native-redesign-v7__/graphics/icons/" .. filename
    item.icon_size = 64
    item.icons = nil
  end
end

local furnace = data.raw.furnace and data.raw.furnace["steel-furnace"]
if furnace and furnace.graphics_set and furnace.graphics_set.animation and furnace.graphics_set.animation.layers and furnace.graphics_set.animation.layers[1] then
  local layer = furnace.graphics_set.animation.layers[1]
  layer.filename = "__fw-native-redesign-v7__/graphics/entity/steel-furnace.png"
  layer.width = 171
  layer.height = 174
  layer.scale = 0.5
end
set_icon("steel-furnace", "steel-furnace.png")

local inserter = data.raw.inserter and data.raw.inserter["inserter"]
if inserter then
  inserter.hand_base_picture = {filename="__fw-native-redesign-v7__/graphics/entity/inserter-hand-base.png", priority="extra-high", width=32, height=136, scale=0.25}
  inserter.hand_open_picture = {filename="__fw-native-redesign-v7__/graphics/entity/inserter-hand-open.png", priority="extra-high", width=72, height=164, scale=0.25}
  inserter.hand_closed_picture = {filename="__fw-native-redesign-v7__/graphics/entity/inserter-hand-closed.png", priority="extra-high", width=72, height=164, scale=0.25}
  inserter.platform_picture = {sheet={filename="__fw-native-redesign-v7__/graphics/entity/inserter-platform.png", priority="extra-high", width=105, height=79, shift=util.by_pixel(1.5, 6.5), scale=0.5}}
end
set_icon("inserter", "inserter.png")

local belt = data.raw["transport-belt"] and data.raw["transport-belt"]["transport-belt"]
if belt and belt.belt_animation_set and belt.belt_animation_set.animation_set then
  local anim = belt.belt_animation_set.animation_set
  anim.filename = "__fw-native-redesign-v7__/graphics/entity/transport-belt.png"
  anim.size = 128
  anim.scale = 0.5
  anim.frame_count = 16
  anim.direction_count = 20
  anim.line_length = 16
end
set_icon("transport-belt", "transport-belt.png")

local splitter = data.raw.splitter and data.raw.splitter["splitter"]
if splitter then
  local dirs = {north={"splitter-north.png",160,70}, east={"splitter-east.png",90,84}, south={"splitter-south.png",164,64}, west={"splitter-west.png",90,86}}
  for dir, spec in pairs(dirs) do
    local layer = splitter.structure and splitter.structure[dir]
    if layer then
      layer.filename = "__fw-native-redesign-v7__/graphics/entity/" .. spec[1]
      layer.width = spec[2]; layer.height = spec[3]; layer.frame_count = 32; layer.line_length = 8; layer.scale = 0.5
    end
  end
  local patches = {east={"splitter-east-top_patch.png",90,104}, west={"splitter-west-top_patch.png",90,96}}
  for dir, spec in pairs(patches) do
    local layer = splitter.structure_patch and splitter.structure_patch[dir]
    if layer and layer.filename then
      layer.filename = "__fw-native-redesign-v7__/graphics/entity/" .. spec[1]
      layer.width = spec[2]; layer.height = spec[3]; layer.frame_count = 32; layer.line_length = 8; layer.scale = 0.5
    end
  end
end
set_icon("splitter", "splitter.png")

local underground = data.raw["underground-belt"] and data.raw["underground-belt"]["underground-belt"]
if underground and underground.structure then
  local file = "__fw-native-redesign-v7__/graphics/entity/underground-belt-structure.png"
  for _, dir in ipairs({"direction_in", "direction_out", "direction_in_side_loading", "direction_out_side_loading"}) do
    local layer = underground.structure[dir] and underground.structure[dir].sheet
    if layer then layer.filename=file; layer.width=192; layer.height=192; layer.scale=0.5 end
  end
  local back = underground.structure.back_patch and underground.structure.back_patch.sheet
  if back then back.filename="__fw-native-redesign-v7__/graphics/entity/underground-belt-structure-back-patch.png"; back.width=192; back.height=192; back.scale=0.5 end
  local front = underground.structure.front_patch and underground.structure.front_patch.sheet
  if front then front.filename="__fw-native-redesign-v7__/graphics/entity/underground-belt-structure-front-patch.png"; front.width=192; front.height=192; front.scale=0.5 end
end
set_icon("underground-belt", "underground-belt.png")

local pipe = data.raw["pipe-to-ground"] and data.raw["pipe-to-ground"]["pipe-to-ground"]
if pipe and pipe.pictures then
  local files = {north="pipe-to-ground-up.png", south="pipe-to-ground-down.png", west="pipe-to-ground-left.png", east="pipe-to-ground-right.png"}
  for dir, file in pairs(files) do
    local layer = pipe.pictures[dir]
    if layer then layer.filename="__fw-native-redesign-v7__/graphics/entity/" .. file; layer.width=128; layer.height=128; layer.scale=0.5 end
  end
end
set_icon("pipe-to-ground", "pipe-to-ground.png")
