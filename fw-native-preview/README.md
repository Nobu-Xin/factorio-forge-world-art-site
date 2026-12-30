# fw-native-preview

这是第一版机械教兵营原生美术替换预览。它只修改 `droid-assembling-machine` 的实体主图、阴影和物品/配方图标，保留 Robot Army 的碰撞盒、流体接口、生产和部署逻辑。

## 隔离加载

不要把本模组加入 `B-prototype/mods/mod-list.json`。请复制一份运行目录，只加载 `base`、`robotarmy`、`fw-native-preview`，需要验证项目联动时再加入 `forge-muster`、`fw-command`。

## 资产

- `graphics/entity/warhammer-barracks.png` 312×278 主图
- `graphics/entity/warhammer-barracks-shadow.png` 312×278 阴影
- `graphics/icons/warhammer-barracks.png` 64×64 图标

当前是单帧静态版本，先验收 Factorio 原生风格、接口可读性、阴影和缩放。通过后再做四向帧与局部齿轮/炉口动画。

## 预览模组清单

`mod-list.preview.json` 是本模组的最小隔离清单。将 `fw-native-preview` 文件夹复制到一个独立运行目录的 `mods` 文件夹，再放入项目提供的 `robotarmy_2.4.28.zip`，然后将该清单命名为运行目录根部的 `mod-list.json`。不要覆盖 `B-prototype/mods/mod-list.json`。

准备脚本和 mod-list.preview.json 均只加载 base、robotarmy 和 fw-native-preview。

## 后台检查

使用纯英文 Factorio 目录运行无窗口基准，避免中文项目路径触发启动环境问题。真实窗口截图脚本默认暂停，只有明确传入 `-AllowLaunch` 才会启动隔离 Factorio：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\Prepare-NativePreview.ps1 `
  -Exe F:\Factorio-2.1.28\bin\x64\factorio.exe `
  -RuntimeRoot F:\Factorio-2.1.28-NativePreview\preview-runs `
  -Benchmark
```

`qa/Run-VisualAcceptance.ps1` 当前默认拒绝启动，避免后台重复拉起游戏占用资源。

真实游戏截图改用 `qa/Run-VisualAcceptance-Lua.ps1`。它通过 Factorio 2.1.28 的 `game.take_screenshot` 在游戏渲染器内部输出 0.5、1.0、2.0 三档缩放图，绕过桌面窗口抓取造成的黑屏。该脚本同样默认拒绝启动，必须在确认后显式传入 `-AllowLaunch`。

黑屏原因和改进记录见 `qa/黑屏原因与截图改进说明.md`。

完成后运行 `python .\qa\verify_preview.py`，脚本会核对主图、阴影、图标、原始流体接口、缩放检查板和最新 Factorio 日志。
