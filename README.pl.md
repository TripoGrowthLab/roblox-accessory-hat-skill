# Zrób kapelusz odkrywcy do Roblox z ChatGPT

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · **Polski** · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

Opisz sztywny kapelusz z ChatGPT i wygeneruj siatkę przez Tripo Studio MCP. W Roblox Studio dopasuj ją do HatAttachment i sprawdź, czy rondo pozostaje nad brodą.

| ✗  ·  0, 0, 0 | ✓  ·  HatAttachment |
|:---:|:---:|
| ![Blender · 0,0,0](docs/center.jpg) | ![Blender · HatAttachment](docs/fit.jpg) |

*Blender 5.2.2 · 4,954 △ · R15 ↔ Luau*

## Uruchom przykład lokalnie

W pustej scenie testowej Studio dodaj postać R15 o nazwie Rig i wstaw Fit.rbxmx do ServerStorage. Zaimportuj TrailHat.glb, zaznacz tylko MeshPart i wykonaj pierwszy blok na pasku poleceń.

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

## Co sprawdzić

Pomiar wykorzystuje ramkę ograniczającą. Obejrzyj twarz i włosy z boku. Drugi blok usunie podgląd.

`sideMargin ≈ 0.450` · `lowestPointAboveChin ≈ 0.232` · [JSON](docs/report.json)

[Wyniki pomiarów](docs/results.md) · [Instrukcje i rozwiązywanie problemów](docs/workflow.md) · [Instrukcje dla agenta](SKILL.md)

## Utwórz własny model

Po zainstalowaniu zależności przykład działa bez internetu. Aby utworzyć nowy model, użyj Tripo Studio MCP w zgodnym agencie. Wklej poniższe polecenie tylko wtedy, gdy nie masz jeszcze połączenia.

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

Zaloguj się w przeglądarce i sprawdź listę narzędzi. Przed zadaniem w chmurze potwierdź dane wejściowe i szacowany koszt w kredytach. Nie podawaj danych logowania na czacie.

[Tripo Studio MCP · Konfiguracja](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m16_a_readme_v1) · [Przykład wygenerowany przez AI](NOTICE.md) · [JSON](docs/run.json)
