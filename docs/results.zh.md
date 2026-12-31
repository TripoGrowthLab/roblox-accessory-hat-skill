# Roblox 配饰跟着头走，却挡住脸，先查哪一步

[English](results.md) · **简体中文** · [返回项目](../README.zh.md)

**先分清两个问题。** 帽子不跟头走，先查挂点和连接。帽子跟着走却遮住脸，先查宽度和戴入深度。这个帽子的反例即使挂点对齐，下缘仍比下巴低了约 0.327 stud。

| 检查项 | 样例 | 故意放大的反例 |
| --- | ---: | ---: |
| 帽檐宽度，stud | 2.9 | 4.1 |
| 戴入参数 | 0.36 | 0.44 |
| 挂点对齐 | 是 | 是 |
| 最低点相对下巴，stud | +0.232 | −0.327 |
| 包围盒检查 | 通过 | 未通过 |

[几何中心对齐](center.jpg) · [调整后](fit.jpg) · [数值报告](report.json)

## 在 R15 角色上确认连接

1. 用一份干净副本，先运行 `lune run tests/run.luau`。本地样例用 Lune 0.11.2 测试，包含缺失挂点和故意偏移的反例。
2. 有 Roblox Studio 和 Python 3 时，可以另跑下面的本地服务器检查。按系统调整程序路径。它在空场景创建临时测试角色，需要 Studio 允许运行测试、创建 R15 角色和可编辑网格。
3. 检查 `Head.HatAttachment`。本次引擎创建了 `AccessoryRigidConstraint`。只查焊接对象会漏掉这条真实连接。

```sh
python3 tests/studio.py "/Applications/RobloxStudio.app/Contents/MacOS/RobloxStudio" --r15
```

Studio 0.751 的测试先把手柄错开 0.25 stud，预期被拒绝。正式装配后，仅移动和转动根部三次，挂点误差最大约 0.000000954 stud，低于 0.001 stud 的门槛。侧边多出的 0.45 stud 是帽檐比头部宽出的距离，无法表示头发和帽冠之间的空间。

[4,954 面的模型](../examples/TrailHat.glb) 由 Codex 连接 Tripo Studio MCP 导出。ChatGPT 用于描述需求的步骤见[操作说明](workflow.md)。两张预览图是 Blender 中的简化头模。本地生成的 R15 角色未覆盖个人头像、头发穿插、联网同步、商城审核或玩家背包。

[R15 记录](r15.json) · [服务器检查](../tests/r15.luau) · [网格尺寸](geometry.json)
