# 帝国混合原生建筑交互画廊

打开 index.html 即可查看当前候选和差异化方案。

画廊按本体标识折叠同类型建筑。展开后可以选择查看：

- v0.15 当前主候选，作为第一阶段默认换皮
- v0.11 机械教旧版功能符号版，保留为明显不同的纯机械教风格
- 阿斯塔特专门方案，保留为明显不同的阵营方案

被最终版覆盖且差异不足的中间版本已从画廊移除。原项目目录仍保留开发记录，方便追溯，默认画廊不会显示这些淘汰迭代。

页面支持按建筑种类、本体标识、阵营、设计语言、方案版本和原生中文名搜索与排序。页面下方固定显示 Factorio 2.1.28 的 104 个可放置原型目录，直接查看中文名、英文名、本体标识和制作状态。点击卡片可查看主图、图标、原生作用、尺寸、盲审记录和技术状态。

当前画廊以 104 个 Factorio 2.1.28 原生可放置原型为完整目录，当前有图候选为 26 个视觉方案，剩余原型会以“待原生换皮”状态保留在原生目录中。三种新增组装机派系方案与机械教方案共用同一个原生组装机本体参考图，按方案折叠展示。游戏内集中验收仍待后续单独执行。

阴影 PNG 已纳入画廊目录和交付 ZIP。点击卡片后会在主图与图标下方显示对应阴影预览，旧版阿斯塔特专门方案仍标记为待技术接入，新增三种组装机派系方案沿用原生阴影引用。

原生名称字段同时记录英文原名和中文名。当前 Robot Army 五个原型的中文名来自其本地英文 locale 映射，base 原生原型中文名集中记录在 原生原型中文名映射-20261229.json，画廊目录数据在 native-catalog.json 和 native-catalog.js。








## 第一轮批准资产参考重绘

- 交互页面：[reference-redraw-20270101.html](reference-redraw-20270101.html)
- 版本清单：[reference-redraw-20270101/manifest.json](reference-redraw-20270101/manifest.json)
- 范围：钢炉、电力机械臂、输送带、分流器、地下传送带、地下管道。
- 状态：静态待验收，原始候选保留，按原生占地和阴影基准生成。

## 第二轮阴影与占地对齐 v2

- 交互页面：[reference-redraw-20270101-v2.html](reference-redraw-20270101-v2.html)
- 版本清单：[reference-redraw-20270101-v2/manifest.json](reference-redraw-20270101-v2/manifest.json)
- 重点：候选首帧、原生首帧、锚点叠加、透明像素框、对齐后占地框。
- 结论：六类资产静态占地对齐通过，运行时阴影层顺序和连接状态待 Factorio 验收。

## 第三轮原生角度与风格重置 v3

- 交互页面：[reference-redraw-20270101-v3.html](reference-redraw-20270101-v3.html)
- 版本清单：[reference-redraw-20270101-v3/manifest.json](reference-redraw-20270101-v3/manifest.json)
- 规则：以 Factorio 原生贴图为唯一几何来源，锁定原生角度、轮廓、帧表、阴影和占地，只在原生像素范围内重绘机械教红黑铜材质。
- 结果：六类资产的 alpha IoU 与 bbox IoU 均为 1.0，状态为原生角度锁定、静态待验收。v2 保留为对照页，不作为默认方案。

## 第四轮材质精修 v4

- 交互页面：[reference-redraw-20270101-v4.html](reference-redraw-20270101-v4.html)
- 版本清单：[reference-redraw-20270101-v4/manifest.json](reference-redraw-20270101-v4/manifest.json)
- 优先精修：钢炉、电力机械臂、输送带、地下管道。
- 材质规则：保持原生角度、透明区、帧表、阴影和占地，扩展暖灰金属中间调，降低纯黑压暗和纯黄铜占比，保留火星红与功能性黄铜识别件。
- 状态：静态材质精修完成，Factorio 运行时验收 pending。

## 第五轮结构语言重绘 v5

- 交互页面：[reference-redraw-20270101-v5.html](reference-redraw-20270101-v5.html)
- 版本清单：[reference-redraw-20270101-v5/manifest.json](reference-redraw-20270101-v5/manifest.json)
- 重绘原则：从高评分机械教候选提取管路、法兰、装甲分区、链条、黄铜识别件和磨损高光，再压回 Factorio 原生透明区。
- 几何锁定：原生角度、占地、透明区、帧表和接口保持，v4 只作为对比版本，不覆盖。
- 状态：结构语言重绘完成，Factorio 运行时阴影、连接状态、动画顺序和实际比例仍待验收。

## 第六轮原创造型重绘 v6

- 交互页面：[reference-redraw-20270101-v6.html](reference-redraw-20270101-v6.html)
- 版本清单：[reference-redraw-20270101-v6/manifest.json](reference-redraw-20270101-v6/manifest.json)
- 设计决定：v4 与 v5 的换色方案保留为历史对照，v6 重新设计外壳、结构分件、管路、链条、维修舱和机械识别件。
- 原生约束：Factorio 原生图片只提供角度、占地、功能和帧表约束，不决定新资产造型。
- 交付状态：六类优先资产已生成原创造型概念图，待像素化、帧表拆分、阴影重建、接口校对和 Factorio 实机验收。

## 第七轮原生契约技术精修 v7

- 交互页面：[reference-redraw-20270101-v7.html](reference-redraw-20270101-v7.html)
- 版本清单：[reference-redraw-20270101-v7/manifest.json](reference-redraw-20270101-v7/manifest.json)
- 精修范围：钢炉、电力机械臂、输送带、分流器、地下传送带、地下管道。
- 精修内容：保持 v6 的原创结构，重新锁定原生角度、占地、硬边阴影、接口锚点、帧尺寸、方向层、补丁和动画契约。
- 交付状态：静态技术精修完成，进入像素化和 Mod 接入前检查，Factorio 实机验收仍待执行。
- Mod 包：[fw-native-redesign-v7_0.1.0.zip](mods/fw-native-redesign-v7_0.1.0.zip)
- Mod 状态：六类资产已生成像素化帧 PNG，并写入隔离 `data-final-fixes.lua`。阴影、接口、碰撞、方向和行为字段沿用原生原型，运行时验收 pending。

- v7 Mod 帧浏览页：mods/fw-native-redesign-v7_0.1.0/index.html，可直接检查 25 张展开的 RGBA PNG。
