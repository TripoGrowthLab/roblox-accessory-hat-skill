# Tạo mũ thám hiểm Roblox với ChatGPT

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · **Tiếng Việt** · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

Dùng ChatGPT mô tả mũ cứng rồi tạo lưới với Tripo Studio MCP. Căn theo HatAttachment trong Roblox Studio và kiểm tra vành mũ có nằm trên cằm không.

| ✗  ·  0, 0, 0 | ✓  ·  HatAttachment |
|:---:|:---:|
| ![Blender · 0,0,0](docs/center.jpg) | ![Blender · HatAttachment](docs/fit.jpg) |

*Blender 5.2.2 · 4,954 △ · R15 ↔ Luau*

## Chạy ví dụ trên máy

Trong cảnh thử trống của Studio, thêm nhân vật R15 tên Rig và chèn Fit.rbxmx vào ServerStorage. Nhập TrailHat.glb, chỉ chọn MeshPart rồi chạy khối đầu trên thanh lệnh.

```luau
local Fit = require(game.ServerStorage.Fit)
local selected = game:GetService("Selection"):Get()
assert(#selected == 1, "Select a single MeshPart")
local limb = workspace.Rig.Head
local item, report = Fit.build(selected[1], limb)
print(report)
assert(report.ok, "Check the fit before previewing")
assert(not workspace:FindFirstChild("FitPreview"))
Fit.preview(item, limb, workspace)
```

```luau
require(game.ServerStorage.Fit).clear(workspace.FitPreview)
```

[Fit.rbxmx](Fit.rbxmx) · [TrailHat.glb](examples/TrailHat.glb) · [Luau](src/Fit.luau)

## Nội dung cần kiểm tra

Phép đo chỉ dùng hộp bao. Kiểm tra mặt và tóc từ bên cạnh. Chạy khối thứ hai để xóa bản xem trước.

`sideMargin ≈ 0.450` · `lowestPointAboveChin ≈ 0.232` · [JSON](docs/report.json)

[Kết quả đo](docs/results.md) · [Quy trình và khắc phục sự cố](docs/workflow.md) · [Chỉ dẫn cho tác nhân](SKILL.md)

## Tạo mô hình của bạn

Sau khi cài các phần phụ thuộc, bạn có thể chạy ví dụ ngoại tuyến. Để tạo mô hình mới, hãy dùng Tripo Studio MCP trong một tác nhân tương thích. Chỉ dán yêu cầu dưới đây nếu chưa kết nối.

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

Đăng nhập qua trình duyệt và kiểm tra các công cụ. Xác nhận dữ liệu đầu vào và số tín dụng ước tính trước khi chạy tác vụ trên đám mây. Không cung cấp thông tin đăng nhập trong cuộc trò chuyện.

[Tripo Studio MCP · Hướng dẫn kết nối](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m16_a_readme_v1) · [Ví dụ do AI tạo](NOTICE.md) · [JSON](docs/run.json)
