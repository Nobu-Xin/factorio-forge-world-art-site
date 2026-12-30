-- Forge World native inserter preview. Native shadows, behavior, collision, interfaces and timing remain unchanged.
local inserter = data.raw.inserter["inserter"]
if inserter then
  inserter.hand_base_picture = {
    filename = "__fw-native-preview-inserter__/graphics/entity/inserter-hand-base.png",
    priority = "extra-high",
    width = 32,
    height = 136,
    scale = 0.25
  }
  inserter.hand_closed_picture = {
    filename = "__fw-native-preview-inserter__/graphics/entity/inserter-hand-closed.png",
    priority = "extra-high",
    width = 72,
    height = 164,
    scale = 0.25
  }
  inserter.hand_open_picture = {
    filename = "__fw-native-preview-inserter__/graphics/entity/inserter-hand-open.png",
    priority = "extra-high",
    width = 72,
    height = 164,
    scale = 0.25
  }
  inserter.platform_picture = {
    sheet = {
      filename = "__fw-native-preview-inserter__/graphics/entity/inserter-platform.png",
      priority = "extra-high",
      width = 105,
      height = 79,
      shift = util.by_pixel(1.5, 6.5),
      scale = 0.5
    }
  }
end
local item = data.raw.item["inserter"]
if item then
  item.icon = "__fw-native-preview-inserter__/graphics/icons/inserter.png"
  item.icon_size = 64
  item.icons = nil
end
