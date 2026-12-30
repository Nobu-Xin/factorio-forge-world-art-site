# fw-native-preview 0.2.0 验收报告

## 已通过

- 主图尺寸 312×278，RGBA
- 阴影尺寸 312×278，RGBA
- 图标尺寸 64×64，RGBA
- 64、32、16 px 图标检查板已生成
- `data-final-fixes.lua` 只覆盖 `droid-assembling-machine` 的 `graphics_set.animation` 和 item/recipe 图标
- 预览清单和准备脚本统一为 base、robotarmy、fw-native-preview
- 后台无窗口 Factorio 2.1.28 基准成功完成 600 tick，日志确认 `fw-native-preview 0.2.0` 被加载并生成原型校验和
- 原始 `droid-assembling-machine` 的北向输入、南向输出、碰撞框和选择框已由脚本核对，替换脚本没有改动这些接口字段
- 新增 `qa/verify_preview.py`，可自动核对素材尺寸、RGBA、绑定、接口和最新后台运行日志
- B 主配置没有加入预览模组，B-prototype 源码没有出现预览资源引用
- 视觉盲验认为第二版顶部平面、前墙和侧面层级较第一版更接近 Factorio 原生建筑

## 未通过或未完成

后台隔离 benchmark 已通过，使用纯英文运行根目录 `F:\Factorio-2.1.28-NativePreview\preview-runs`。日志确认模组加载、原型校验、读档和 600 tick 更新均完成。

后台隐藏窗口截图脚本已成功让 Factorio 完成贴图加载并放置验收实体，但 Windows `PrintWindow` 导出的两张图片像素全黑，不能作为真实画面证据。为避免继续占用电脑资源，截图启动已暂停。主图在真实地面上的贴地效果、接口可视位置和镜头缩放仍保留为待验收项。

黑屏原因核对

- Factorio 日志显示 Direct3D 11、贴图图集、`Sprites loaded`、`Factorio initialised` 和存档读取全部成功
- 黑屏只出现在桌面窗口 `PrintWindow` 抓取结果，截图文件 1600×1000 的 RGB 通道全部为 0
- 新增 `qa/Run-VisualAcceptance-Lua.ps1`，改用 Factorio 官方运行时 `game.take_screenshot` 接口，在游戏渲染器内部生成 0.5、1.0、2.0 三档截图
- 新脚本默认带安全闸门，未传入 `-AllowLaunch` 时不会启动游戏。当前只完成脚本和静态语法检查，尚未运行新方案
- Lua 方案第一次确认运行时，存档在加载后没有推进验收夹具 tick，三张截图未生成。夹具已加入解除暂停、固定游戏速度和截图请求错误日志，等待下一次确认后再运行
- 第三次运行记录到 Factorio 2.1.28 不提供 `table.deepcopy`，夹具在 `on_init` 构造截图请求时崩溃。已改为显式构造请求表，并加强外部错误检测。修复后尚未再次启动

## 真实截图后的风格结论

Lua 截图的 2.0 档已成功落盘并可读，画面确认 0.2 是正面平面、粗黑边、低体积感的造型，与 Factorio 原生 3/4 机械透视不一致。0.5 档为空文件，1.0 档在脚本提前结束时被截断，不能作为缩放验收证据。后续风格基线转为 `art-prototype/fw-native-preview-v0.3`，先静态确认，不继续验收 0.2。

## 视觉遗留项

- 构图仍偏对称和正面化，下一轮可增加单侧机械模块
- 北向输入、南向输出和出兵门的功能语义还可以更明确
- 阴影需要在游戏地面上验证是否贴地

## 交付边界

后台运行目录位于 `F:\Factorio-2.1.28-NativePreview\preview-runs`。第一版资产保留在 `art-prototype/fw-native-preview-v0.1`。本轮主线 B 文件未修改。

## 启动失败根因核对

退出码 `-1073741502` 对应 `0xC0000142`，即 `STATUS_DLL_INIT_FAILED`。本次检查发现工作区的 `client/Factorio-v2.1.28/bin/x64` 目录包含 `steam_emu.ini` 和第三方 Steam 模拟配置，`factorio.exe` 的 PE 导入表直接依赖旁边的 `steam_api64.dll`。使用该目录执行 `factorio.exe --version` 仍然以相同退出码结束，说明失败发生在 Mod、存档和贴图加载之前。

将可执行文件复制到不带 `steam_api64.dll` 的临时目录后，退出码变为 `0xC0000135`，说明原 DLL 被加载但初始化失败。当前 Mod 资源不是本次启动失败原因。

建议使用合法的 Factorio 2.1.28 Steam 或官方独立版目录重新运行 `Prepare-NativePreview.ps1 -Exe <官方factorio.exe>`。不要替换工作区里的第三方 Steam 模拟 DLL，也不要把它用于最终验收。

## 启动说明复核补充

《!!启动说明.txt》要求 `bin\\x64\\factorio.exe` 的上级目录保持纯英文，并提醒安装运行库。对照测试结果支持这条路径要求

- 原项目中文路径执行 `factorio.exe --version` 返回 `0xC0000142`
- 将同一套 `factorio.exe`、`steam_api64.dll` 和配置复制到系统临时的英文路径后，`--version` 正常返回 Factorio 2.1.28 build 88205

因此当前首要修复项是把完整的 2.1.28 运行目录放到纯英文路径，再把 Mod 预览运行目录也放在纯英文路径。工作区中文路径只用于源码和资产编辑，不作为 Factorio 进程的运行根目录。
