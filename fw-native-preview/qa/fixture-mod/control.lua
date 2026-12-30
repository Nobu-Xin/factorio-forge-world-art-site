local function place_preview_fixture()
  game.tick_paused = false
  game.speed = 1
  local surface = game.surfaces[1]
  if not surface then return end

  local position = {x = 0, y = 0}
  local entity = surface.find_entity("droid-assembling-machine", position)
  if not entity then
    entity = surface.create_entity{
      name = "droid-assembling-machine",
      position = position,
      force = game.forces.player
    }
  end

  log("[fw-native-preview-fixture] fixture placed and simulation unpaused at tick " .. tostring(game.tick))

  for _, player in pairs(game.connected_players) do
    player.teleport({x = 5, y = 5}, surface)
    player.cheat_mode = true
  end
end

local function queue_preview_screenshots()
  local surface = game.surfaces[1]
  if not surface then return end
  local common = {
    surface = surface,
    position = {x = 0, y = 0},
    resolution = {x = 1600, y = 1000},
    show_gui = false,
    show_entity_info = true,
    hide_clouds = true,
    hide_fog = true,
    force_render = true,
    quality = 100
  }
  for _, spec in ipairs({{zoom = 0.5, name = "0_5"}, {zoom = 1.0, name = "1_0"}, {zoom = 2.0, name = "2_0"}}) do
    local request = {
      surface = common.surface,
      position = common.position,
      resolution = common.resolution,
      show_gui = common.show_gui,
      show_entity_info = common.show_entity_info,
      hide_clouds = common.hide_clouds,
      hide_fog = common.hide_fog,
      force_render = common.force_render,
      quality = common.quality
    }
    request.zoom = spec.zoom
    request.path = "fw-native-preview/gameplay-zoom-" .. spec.name .. ".png"
    local ok, err = pcall(function() game.take_screenshot(request) end)
    if not ok then
      log("[fw-native-preview-fixture] screenshot request failed: " .. tostring(err))
    end
  end
  log("[fw-native-preview-fixture] queued Factorio Lua screenshots at zoom 0.5, 1.0, 2.0")
end

local function prepare_preview()
  place_preview_fixture()
  queue_preview_screenshots()
  log("[fw-native-preview-fixture] Factorio Lua screenshots queued")
end

script.on_init(prepare_preview)
script.on_configuration_changed(prepare_preview)
script.on_event(defines.events.on_tick, function(event)
  if event.tick == 1 or event.tick == 60 then
    place_preview_fixture()
  end
end)
