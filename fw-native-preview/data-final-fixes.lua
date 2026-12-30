local entity = data.raw["assembling-machine"]["droid-assembling-machine"]
local item = data.raw.item["droid-assembling-machine"]
local recipe = data.raw.recipe["droid-assembling-machine"]

if entity then
  entity.graphics_set = entity.graphics_set or {}
  entity.graphics_set.animation = {
    layers = {
      {
        filename = "__fw-native-preview__/graphics/entity/warhammer-barracks.png",
        width = 312,
        height = 278,
        frame_count = 1,
        line_length = 1,
        scale = 0.5
      },
      {
        filename = "__fw-native-preview__/graphics/entity/warhammer-barracks-shadow.png",
        width = 312,
        height = 278,
        frame_count = 1,
        line_length = 1,
        draw_as_shadow = true,
        scale = 0.5
      }
    }
  }
end

local icon = "__fw-native-preview__/graphics/icons/warhammer-barracks.png"
if item then
  item.icon = icon
  item.icon_size = 64
  item.icons = nil
end
if recipe then
  recipe.icon = icon
  recipe.icon_size = 64
  recipe.icons = nil
end
