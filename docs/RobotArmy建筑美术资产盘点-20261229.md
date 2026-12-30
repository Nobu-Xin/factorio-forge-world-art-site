# Robot Army 2.4.28 建筑美术资产盘点

## 盘点范围

- 来源 `B-prototype/mods/robotarmy_2.4.28.zip`
- 检查内容 `prototypes/building.lua`、`prototypes/entity.lua`、`prototypes/item.lua` 和 `graphics/entity/buildings/*.png`
- 本次只读盘点，没有启动 Factorio，没有改动 Robot Army 压缩包
- 透明边界使用 RGBA alpha 通道计算。P 模式阴影先转换为 RGBA 后计算实际可见边界

## 已绑定到原型的建筑类资产

| 原型 | 类型 | 主图 | 主图尺寸 | 主图可见边界 | 阴影 | 阴影尺寸 | 阴影可见边界 | 原型字段 | 换皮注意 |
|---|---|---|---:|---|---|---:|---|---|---|
| `droid-assembling-machine` | assembling-machine | `hr-droid-assembler.png` | 312×278 | 73,40 到 239,237 | `hr-droid-assembler-shadow.png` | 312×278 | 76,61 到 288,235 | `graphics_set.animation` 双层 | 保留 collision、selection、fluid_boxes、crafting_categories、energy_source 和 `is_deployer` |
| `droid-assembling-machine` 低分辨率 | assembling-machine | `droid-assembler.png` | 156×139 | 36,20 到 120,119 | `droid-assembler-shadow.png` | 156×139 | 38,30 到 144,118 | 同一 graphics_set 的低分辨率资源 | 当前原型使用高分辨率图，低分辨率文件仍需保留作兼容参考 |
| `droid-guard-station` | assembling-machine | `hr-guard-station.png` | 416×456 | 97,28 到 316,369 | `hr-guard-station-shadow.png` | 416×456 | 113,183 到 381,384 | `graphics_set.animation` 双层 | 体积明显大于兵营，必须单独校准锚点、选择框和阴影 |
| `droid-guard-station` 低分辨率 | assembling-machine | `guard-station.png` | 208×228 | 48,14 到 158,185 | `guard-station-shadow.png` | 208×228 | 56,91 到 191,192 | 同一 graphics_set 的低分辨率资源 | 与高分辨率图保持同一构图和锚点 |
| `droid-counter` | constant-combinator | `hr-droid-counter.png` | 128×128 | 16,25 到 112,113 | `hr-droid-counter-shadow.png` | 128×128 | 79,54 到 116,90 | `sprites.layers` 和 `activity_led_sprites` | 需要保留四向 activity LED 和电路连接点，不能只换主图 |
| `droid-counter` 低分辨率 | constant-combinator | `droid-counter.png` | 64×64 | 8,12 到 56,57 | `droid-counter-shadow.png` | 64×64 | 39,27 到 58,45 | 同一 sprites 结构 | 适合先做 64 px 机械教终端原型 |
| `droid-settings` | constant-combinator | `hr-droid-settings.png` | 128×128 | 16,25 到 112,113 | `hr-droid-settings-shadow.png` | 128×128 | 79,54 到 121,90 | `sprites.layers` 和 `activity_led_sprites` | 与 B 指挥面板直接相关，需保留六格输入和电路接口 |
| `droid-settings` 低分辨率 | constant-combinator | `droid-settings.png` | 64×64 | 8,12 到 56,57 | `droid-settings-shadow.png` | 64×64 | 39,27 到 61,45 | 同一 sprites 结构 | 先做指挥终端的黑铁、红警示和灰蓝数据灯版本 |
| `loot-chest` | container | `hr-loot-chest.png` | 66×76 | 0,0 到 65,76 | `hr-loot-chest-shadow.png` | 110×50 | 0,0 到 109,50 | `picture.layers` | 主图和阴影尺寸不同，必须分别校准 shift 和地面投影 |
| `loot-chest` 低分辨率 | container | `loot-chest.png` | 33×38 | 0,0 到 33,38 | `loot-chest-shadow.png` | 55×25 | 0,0 到 55,25 | 同一 picture 结构 | 适合做机械教弹药箱或回收箱，但不要套用兵营尺寸 |

## 资产文件的可用性说明

### 阴影文件

大多数 Robot Army 阴影是 PNG `P` 调色板模式，不是 RGBA。它们包含透明索引，转换为 RGBA 后才能正确计算可见边界。替换时可以继续使用 `P` 模式，也可以输出 RGBA，但必须保留透明区域和 Factorio 阴影层的 `draw_as_shadow = true`。

### 低分辨率文件

当前原型定义使用 `hr-*` 资源并以 `scale = 0.5` 读取。低分辨率文件是原始资源的一部分，适合作为构图和锚点对照，不应在第一轮替换中单独改变尺寸比例。

### 未发现绑定原型的建筑文件

以下文件在 `graphics/entity/buildings` 中存在，但本次检索没有在 Robot Army Lua 原型中找到对应的绑定引用

- `hr-patrol-pole.png`
- `hr-patrol-pole-shadow.png`

它们可以保留为后续调查对象，当前不要把它们当作已生效建筑换皮目标。

## 图标绑定清单

| 原型 | item 图标 | 尺寸 | 透明可见边界 |
|---|---|---:|---|
| `droid-assembling-machine` | `graphics/icons/droid-assembling-machine.png` | 64×64 | 1,0 到 63,60 |
| `droid-guard-station` | `graphics/icons/droid-guard-station.png` | 64×64 | 1,0 到 63,60 |
| `droid-counter` | `graphics/icons/droid-counter.png` | 64×64 | 0,3 到 64,61 |
| `droid-settings` | `graphics/icons/droid-settings.png` | 64×64 | 0,3 到 64,61 |
| `loot-chest` | `graphics/icons/loot-chest.png` | 64×64 | 2,0 到 62,64 |

## 全部建筑换皮的建议顺序

1. `droid-assembling-machine` 机械教兵营，当前已完成第一版和第二版隔离预览
2. `droid-settings` 机械教指挥终端，直接服务 B 面板识别
3. `droid-counter` 机械教军团计数终端，复用同一套终端材质
4. `droid-guard-station` 机械教警戒站，单独处理大尺寸和四向 activity LED
5. `loot-chest` 机械教弹药箱或回收箱，单独校准非同尺寸阴影
6. `hr-patrol-pole` 先确认是否被配置或其他文件动态引用，再决定是否换皮

## 可用性约束

- 不改 Robot Army 压缩包内部文件
- 通过 `data-final-fixes.lua` 修改目标原型的图标和图形字段
- 兵营和警戒站优先覆盖 `graphics_set.animation`
- 计数器和设置终端必须同时处理 `sprites`、阴影、activity LED 和电路连接点
- loot chest 必须同时处理 `picture` 和不同尺寸的阴影
- 所有替换图先保留原尺寸和 `scale`，通过游戏内检查后再调整构图
- B 默认配置不加载预览模组，避免改变当前主线验收结论

## 当前盘点结论

Robot Army 2.4.28 的建筑类视觉资产主要由五个可用原型组成。兵营、警戒站、计数器、设置终端和 loot chest 的图形字段不同，不能用同一段替换代码批量覆盖。第一阶段应沿用机械教红黑黄铜体系，先完成兵营和指挥终端，再处理警戒站与箱体。
