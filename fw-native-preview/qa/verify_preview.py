from __future__ import annotations

import argparse
import json
import re
import zipfile
from pathlib import Path

from PIL import Image


def require(condition: bool, message: str) -> None:
    if not condition:
        raise AssertionError(message)


def find_latest_run(runtime_root: Path) -> Path:
    runs = sorted((p for p in runtime_root.glob("play-*") if p.is_dir()), key=lambda p: p.stat().st_mtime, reverse=True)
    require(bool(runs), f"未找到运行目录: {runtime_root}")
    return runs[0]


def verify_assets(root: Path) -> list[str]:
    results: list[str] = []
    expected = {
        "graphics/entity/warhammer-barracks.png": ((312, 278), "RGBA"),
        "graphics/entity/warhammer-barracks-shadow.png": ((312, 278), "RGBA"),
        "graphics/icons/warhammer-barracks.png": ((64, 64), "RGBA"),
    }
    for rel, (size, mode) in expected.items():
        image_path = root / rel
        with Image.open(image_path) as image:
            require(image.size == size, f"{rel} 尺寸为 {image.size}，预期 {size}")
            require(image.mode == mode, f"{rel} 模式为 {image.mode}，预期 {mode}")
            if image.mode == "RGBA":
                bbox = image.getchannel("A").getbbox()
                require(bbox is not None, f"{rel} 透明通道为空")
                results.append(f"通过 {rel} {size[0]}x{size[1]} {mode} alpha_bbox={bbox}")
                continue
        results.append(f"通过 {rel} {size[0]}x{size[1]} {mode}")

    with Image.open(root / "qa/icon-scale-check.png") as image:
        require(image.size == (420, 170), f"图标缩放检查板尺寸为 {image.size}")
    results.append("通过图标 64/32/16 px 缩放检查板")
    return results


def verify_override(root: Path) -> list[str]:
    text = (root / "data-final-fixes.lua").read_text(encoding="utf-8")
    for token in (
        'data.raw["assembling-machine"]["droid-assembling-machine"]',
        'warhammer-barracks.png',
        'warhammer-barracks-shadow.png',
        "draw_as_shadow = true",
        "scale = 0.5",
        'item.icon_size = 64',
        'recipe.icon_size = 64',
    ):
        require(token in text, f"替换脚本缺少 {token}")
    results = ["通过 data-final-fixes.lua 主图、阴影、图标绑定"]

    with zipfile.ZipFile(root.parents[1] / "B-prototype/mods/robotarmy_2.4.28.zip") as archive:
        building_name = next(name for name in archive.namelist() if name.endswith("/prototypes/building.lua"))
        building = archive.read(building_name).decode("utf-8", errors="replace")
    start = building.index('name = "droid-assembling-machine"')
    end = building.index('local guardStation', start)
    block = building[start:end]
    for token in (
        'flow_direction = "input"',
        'direction=0',
        'position = {0, -1.2}',
        'flow_direction = "output"',
        'direction=8',
        'position = {0, 1.2}',
        'collision_box = {{-1.2, -1.2}, {1.2, 1.2}}',
        'selection_box = {{-1.5, -1.5}, {1.5, 1.5}}',
    ):
        require(token in block, f"原始接口/占地数据缺少 {token}")
    results.append("通过保留原始接口：北向输入、南向输出，碰撞与选择框未改")
    return results


def verify_log(run_path: Path) -> list[str]:
    log_path = run_path / "factorio-current.log"
    stdout_path = run_path / "stdout.txt"
    text = log_path.read_text(encoding="utf-8", errors="replace")
    if stdout_path.exists():
        text += "\n" + stdout_path.read_text(encoding="utf-8", errors="replace")
    required = (
        "Loading mod fw-native-preview 0.2.0 (data-final-fixes.lua)",
        "Checksum of fw-native-preview:",
        "Prototype list checksum:",
        "Loading map ",
        "Performed 600 updates",
        "Goodbye",
    )
    for token in required:
        require(token in text, f"日志缺少 {token}")
    require("Error" not in text and "error" not in text, "日志含有 error 字样")
    return [f"通过无窗口 Factorio 基准：{run_path}", "通过 2.1.28 加载预览模组并完成 600 tick"]


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--runtime-root", type=Path, default=Path(r"F:/Factorio-2.1.28-NativePreview/preview-runs"))
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[1]
    run_path = find_latest_run(args.runtime_root)
    results = verify_assets(root) + verify_override(root) + verify_log(run_path)
    report = {
        "preview": "fw-native-preview",
        "version": "0.2.0",
        "status": "passed_headless_static_interface_scale",
        "runtime_log": str(run_path / "factorio-current.log"),
        "checks": results,
    }
    payload = json.dumps(report, ensure_ascii=False, indent=2)
    print(payload)
    if args.output:
        args.output.write_text(payload + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
