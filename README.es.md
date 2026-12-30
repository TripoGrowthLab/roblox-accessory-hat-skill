# Crea un sombrero de explorador para Roblox con ChatGPT

[English](README.md) · [简体中文](README.zh.md) · [繁體中文](README.zh-Hant.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · **Español** · [Português](README.pt.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [Polski](README.pl.md) · [Bahasa Indonesia](README.id.md) · [ไทย](README.th.md)

Describe un sombrero rígido con ChatGPT y genera la malla con Tripo Studio MCP. En Roblox Studio, alinéalo con HatAttachment y comprueba que el ala quede por encima de la barbilla.

| ✗  ·  0, 0, 0 | ✓  ·  HatAttachment |
|:---:|:---:|
| ![Blender · 0,0,0](docs/center.jpg) | ![Blender · HatAttachment](docs/fit.jpg) |

*Blender 5.2.2 · 4,954 △ · R15 ↔ Luau*

## Ejecutar el ejemplo en local

En una escena de prueba vacía de Studio, añade un rig R15 llamado Rig e inserta Fit.rbxmx en ServerStorage. Importa TrailHat.glb, selecciona solo el MeshPart y ejecuta el primer bloque en la barra de comandos.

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

## Qué comprobar

El cálculo usa la caja envolvente. Revisa la cara y el pelo de perfil. Quita la vista previa con el segundo bloque.

`sideMargin ≈ 0.450` · `lowestPointAboveChin ≈ 0.232` · [JSON](docs/report.json)

[Resultados medidos](docs/results.md) · [Pasos y solución de problemas](docs/workflow.md) · [Instrucciones del agente](SKILL.md)

## Crear tu propio modelo

Tras instalar las dependencias, el ejemplo funciona sin conexión. Para crear un modelo, usa Tripo Studio MCP con un agente compatible. Copia la petición de abajo solo si aún no está conectado.

```text
Install Tripo Studio MCP for me. Install the Skill from https://github.com/Tripo-Developer/Tripo-Studio-MCP and connect to https://msapi.tripo3d.ai/mcp using OAuth. Open the browser for sign-in, then verify the tools are available.
```

Inicia sesión en el navegador y comprueba las herramientas. Confirma los datos de entrada y el coste estimado en créditos antes de usar la nube. No compartas credenciales en el chat.

[Tripo Studio MCP · Guía de conexión](https://studio.tripo3d.ai/mcp?utm_source=github&utm_medium=referral&utm_campaign=geo_2027w01&utm_content=m16_a_readme_v1) · [Ejemplo generado con IA](NOTICE.md) · [JSON](docs/run.json)
