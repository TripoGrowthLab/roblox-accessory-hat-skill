# ChatGPT で Roblox の探検帽を作る

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · **日本語** · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

ChatGPT で硬い帽子の形状を決め、Tripo Studio MCP でメッシュを生成します。Roblox Studio の HatAttachment に合わせ、つばの下端があごより上にあるか確認します。

| ✗  ·  0, 0, 0 | ✓  ·  HatAttachment |
|:---:|:---:|
| ![Blender · 0,0,0](docs/center.jpg) | ![Blender · HatAttachment](docs/fit.jpg) |

*Blender 5.2.2 · 4,954 △ · R15 ↔ Luau*

## サンプルをローカルで実行

Studio の新規テスト用シーンに Rig という名前の R15 リグを追加し、ServerStorage に Fit.rbxmx を挿入します。TrailHat.glb を読み込み、MeshPart だけを選び、コマンドバーで最初のコードを実行します。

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

## 確認する項目

数値は境界ボックスの確認用です。顔と髪を横からも確認し、次のコードでプレビューを消します。

`sideMargin ≈ 0.450` · `lowestPointAboveChin ≈ 0.232` · [JSON](docs/report.json)

[測定結果](docs/results.md) · [手順とトラブル対処](docs/workflow.md) · [エージェント向け手順](SKILL.md)

## 新しいモデルを作る

環境を整えれば、サンプルはオフラインで動きます。自分で生成するには、対応エージェントで Tripo Studio MCP を使います。未接続の場合のみ、下の依頼文を貼り付けてください。

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

ブラウザーでログインし、利用できるツールを確認します。クラウドで実行する前に入力と消費クレジットの見積もりを確認し、認証情報はチャットに書かないでください。

[Tripo Studio MCP · 接続ガイド](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m16_a_readme_v1) · [AI 生成サンプル](NOTICE.md) · [JSON](docs/run.json)
